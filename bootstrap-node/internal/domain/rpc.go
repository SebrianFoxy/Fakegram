package domain

import "encoding/json"

type RPCRequest struct {
	Type     string          `json:"type"`
	TargetID string          `json:"targetId,omitempty"`
	Key      string          `json:"key,omitempty"`
	Record   json.RawMessage `json:"record,omitempty"`
}

type RPCResponse struct {
	Type   string  `json:"type"`
	NodeID string  `json:"nodeId"`
	Nodes  []Node  `json:"nodes,omitempty"`
	Value  string  `json:"value,omitempty"`
	Error  string  `json:"error,omitempty"`
}