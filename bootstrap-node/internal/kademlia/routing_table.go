package kademlia

import (
	"sort"
	"sync"

	"bootstrap-node/internal/domain"
)

type RoutingTable struct {
	mu    sync.RWMutex
	nodes map[string]domain.Node
	k     int
}

func NewRoutingTable(k int) *RoutingTable {
	return &RoutingTable{
		nodes: make(map[string]domain.Node),
		k:     k,
	}
}

func (rt *RoutingTable) Add(node domain.Node) {
	rt.mu.Lock()
	defer rt.mu.Unlock()
	rt.nodes[node.PeerID] = node
}

func (rt *RoutingTable) Remove(peerID string) {
	rt.mu.Lock()
	defer rt.mu.Unlock()
	delete(rt.nodes, peerID)
}

func (rt *RoutingTable) Closest(targetID string, count int) []domain.Node {
	rt.mu.RLock()
	defer rt.mu.RUnlock()

	result := make([]domain.Node, 0, len(rt.nodes))
	for _, n := range rt.nodes {
		result = append(result, n)
	}

	sort.Slice(result, func(i, j int) bool {
		return Distance(targetID, result[i].PeerID).Cmp(
			Distance(targetID, result[j].PeerID),
		) < 0
	})

	if len(result) > count {
		result = result[:count]
	}
	return result
}

func (rt *RoutingTable) Count() int {
	rt.mu.RLock()
	defer rt.mu.RUnlock()
	return len(rt.nodes)
}