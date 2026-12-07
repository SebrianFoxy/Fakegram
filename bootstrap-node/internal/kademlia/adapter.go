package kademlia

import "bootstrap-node/internal/domain"

type NodeRegistryAdapter struct {
	table *RoutingTable
}

// Touch implements service.NodeRegistry.
func (a *NodeRegistryAdapter) Touch(peerID string) {
	panic("unimplemented")
}

func NewNodeRegistryAdapter(table *RoutingTable) *NodeRegistryAdapter {
	return &NodeRegistryAdapter{table: table}
}

func (a *NodeRegistryAdapter) Add(node domain.Node) { a.table.Add(node) }
func (a *NodeRegistryAdapter) Remove(peerID string) { a.table.Remove(peerID) }
func (a *NodeRegistryAdapter) Closest(target string, n int) []domain.Node {
	return a.table.Closest(target, n)
}
