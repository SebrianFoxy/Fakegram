package transport

import (
	"encoding/json"
	"log"
	"net"

	"bootstrap-node/internal/domain"
	"bootstrap-node/internal/service"
)

type UDPServer struct {
	handler  *service.RPCHandler
	clients  *ClientRegistry
	nodeReg  service.NodeRegistry
	conn     *net.UDPConn
}

func NewUDPServer(handler *service.RPCHandler, clients *ClientRegistry, nodeReg service.NodeRegistry) *UDPServer {
	return &UDPServer{
		handler: handler, 
		clients: clients, 
		nodeReg: nodeReg}
}

func (s *UDPServer) Listen(addr string) error {
	udpAddr, err := net.ResolveUDPAddr("udp", addr)
	if err != nil {
		return err
	}
	s.conn, err = net.ListenUDP("udp", udpAddr)
	if err != nil {
		return err
	}
	log.Printf("UDP server listening on %s", addr)

	buf := make([]byte, 65536)
	for {
		n, remoteAddr, err := s.conn.ReadFromUDP(buf)
		if err != nil {
			log.Printf("udp read error: %v", err)
			continue
		}
		packetData := make([]byte, n)
		copy(packetData, buf[:n])
		go s.handlePacket(packetData, remoteAddr)
	}
}

func (s *UDPServer) handlePacket(data []byte, addr *net.UDPAddr) {
	var p domain.Packet
	if err := json.Unmarshal(data, &p); err != nil {
		log.Printf("packet parse error from %s: %v", addr, err)
		return
	}

	switch p.Type {
	case "hello":
		s.handleHello(p.PeerID, addr, p.UDPPort)
	case "relay":
		s.handleRelay(p.To, p.From, p.Payload)
	case "request":
		s.handleDHTRpc(p, addr)
	default:
		log.Printf("unknown packet type: %s", p.Type)
	}
}

func (s *UDPServer) handleHello(peerID string, addr *net.UDPAddr, udpPort int) {
	if peerID == "" {
		return
	}
	clientAddr := addr
	if udpPort > 0 {
		clientAddr = &net.UDPAddr{IP: addr.IP, Port: udpPort}
	}
	s.clients.Add(peerID, addr)
	s.nodeReg.Add(domain.Node{PeerID: peerID, Address: clientAddr.String()})
	log.Printf("client registered: %s -> %s", peerID, clientAddr)
}

func (s *UDPServer) handleRelay(to, from string, payload json.RawMessage) {
	if to == "" || from == "" || payload == nil {
		return
	}
	client, ok := s.clients.Get(to)
	if !ok {
		log.Printf("relay: %s not found (from %s)", to, from)
		return
	}
	out, _ := json.Marshal(map[string]interface{}{
		"type": "relay", "from": from, "payload": payload,
	})
	if _, err := s.conn.WriteToUDP(out, client.UDPAddr); err != nil {
		log.Printf("relay write error to %s: %v", to, err)
	} else {
		log.Printf("relayed: %s -> %s", from, to)
	}
}

func (s *UDPServer) handleDHTRpc(p domain.Packet, addr *net.UDPAddr) {
	if p.Sender != "" {
		s.nodeReg.Add(domain.Node{PeerID: p.Sender, Address: addr.String()})
	}
	var rpc domain.RPCRequest
	if err := json.Unmarshal(p.RPC, &rpc); err != nil {
		log.Printf("rpc parse error: %v", err)
		return
	}
	resp := s.handler.Handle(p.Sender, rpc)
	respBytes, _ := json.Marshal(resp)
	out, _ := json.Marshal(map[string]interface{}{
		"type": "response", "id": p.ID, "response": json.RawMessage(respBytes),
	})
	s.conn.WriteToUDP(out, addr)
}

func (s *UDPServer) Stop() {
	if s.conn != nil {
		s.conn.Close()
	}
}