package transport

import (
	"net"
	"sync"
	"time"
)

type ClientInfo struct {
	PeerID   string
	UDPAddr  *net.UDPAddr
	LastSeen time.Time
}

type ClientRegistry struct {
	mu      sync.RWMutex
	clients map[string]*ClientInfo
}

func NewClientRegistry() *ClientRegistry {
	return &ClientRegistry{clients: make(map[string]*ClientInfo)}
}

func (r *ClientRegistry) Add(peerID string, addr *net.UDPAddr) {
	r.mu.Lock()
	defer r.mu.Unlock()
	r.clients[peerID] = &ClientInfo{PeerID: peerID, UDPAddr: addr, LastSeen: time.Now()}
}

func (r *ClientRegistry) Remove(peerID string) {
	r.mu.Lock()
	defer r.mu.Unlock()
	delete(r.clients, peerID)
}

func (r *ClientRegistry) Get(peerID string) (*ClientInfo, bool) {
	r.mu.RLock()
	defer r.mu.RUnlock()
	c, ok := r.clients[peerID]
	return c, ok
}

func (r *ClientRegistry) Touch(peerID string) {
	r.mu.Lock()
	defer r.mu.Unlock()
	if c, ok := r.clients[peerID]; ok {
		c.LastSeen = time.Now()
	}
}