package domain

import "encoding/json"

type Packet struct {
	Type    string          `json:"type"`
	ID      string          `json:"id,omitempty"`
	PeerID  string          `json:"peerId,omitempty"`
	UDPPort int             `json:"udpPort,omitempty"`
	Sender  string          `json:"sender,omitempty"`
	To      string          `json:"to,omitempty"`
	From    string          `json:"from,omitempty"`
	Payload json.RawMessage `json:"payload,omitempty"`
	RPC     json.RawMessage `json:"rpc,omitempty"`
}