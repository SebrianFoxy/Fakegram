package service

import (
	"encoding/json"
	"fmt"
	"log"

	"bootstrap-node/internal/domain"
)

type RPCHandler struct {
	localPeerID string
	registry    NodeRegistry
	store       RecordStorage

	handlers map[string]func(senderID string, req domain.RPCRequest) domain.RPCResponse
}

func NewRPCHandler(
	localPeerID string,
	registry NodeRegistry,
	store RecordStorage,
) *RPCHandler {
	h := &RPCHandler{
		localPeerID: localPeerID,
		registry:    registry,
		store:       store,
	}

	h.handlers = map[string]func(string, domain.RPCRequest) domain.RPCResponse{
		"PING":       h.handlePing,
		"FIND_NODE":  h.handleFindNode,
		"FIND_VALUE": h.handleFindValue,
		"STORE":      h.handleStore,
	}

	return h
}

func (h *RPCHandler) Handle(senderID string, req domain.RPCRequest) domain.RPCResponse {
	fn, ok := h.handlers[req.Type]
	if !ok {
		return domain.RPCResponse{
			Type:   "ERROR",
			NodeID: h.localPeerID,
			Error:  fmt.Sprintf("unknown rpc: %s", req.Type),
		}
	}
	return fn(senderID, req)
}

func (h *RPCHandler) handlePing(_ string, _ domain.RPCRequest) domain.RPCResponse {
	return domain.RPCResponse{Type: "PONG", NodeID: h.localPeerID}
}

func (h *RPCHandler) handleFindNode(_ string, req domain.RPCRequest) domain.RPCResponse {
	nodes := h.registry.Closest(req.TargetID, 20)
	return domain.RPCResponse{
		Type:   "FOUND_NODES",
		NodeID: h.localPeerID,
		Nodes:  nodes,
	}
}

func (h *RPCHandler) handleFindValue(_ string, req domain.RPCRequest) domain.RPCResponse {
	rec, ok := h.store.Get(req.Key)
	if ok {
		return domain.RPCResponse{
			Type:   "FOUND_VALUE",
			NodeID: h.localPeerID,
			Value:  rec.Value,
		}
	}
	nodes := h.registry.Closest(req.Key, 20)
	return domain.RPCResponse{
		Type:   "FOUND_NODES",
		NodeID: h.localPeerID,
		Nodes:  nodes,
	}
}

func (h *RPCHandler) handleStore(_ string, req domain.RPCRequest) domain.RPCResponse {
	var rec domain.Record
	if err := json.Unmarshal(req.Record, &rec); err != nil {
		log.Printf("[STORE] parse error: %v", err)
		return domain.RPCResponse{
			Type:   "ERROR",
			NodeID: h.localPeerID,
			Error:  err.Error(),
		}
	}

	log.Printf("[STORE] parsed: key=%s seq=%d expiresAt=%v", rec.Key, rec.Sequence, rec.ExpiresAt)

	existing, found := h.store.Get(rec.Key)
	if found {
		log.Printf("[STORE] existing: key=%s seq=%d, new: seq=%d", rec.Key, existing.Sequence, rec.Sequence)
	}

	stored, err := h.store.Put(rec)
	if err != nil {
		log.Printf("[STORE] put error: %v", err)
		return domain.RPCResponse{
			Type:   "ERROR",
			NodeID: h.localPeerID,
			Error:  err.Error(),
		}
	}
	if !stored {
		log.Printf("[STORE] rejected: key=%s seq=%d (existing seq=%d)", rec.Key, rec.Sequence, existing.Sequence)
		return domain.RPCResponse{
			Type:   "ERROR",
			NodeID: h.localPeerID,
			Error:  "sequence too old",
		}
	}

	log.Printf("[STORE] stored: key=%s seq=%d", rec.Key, rec.Sequence)
	return domain.RPCResponse{Type: "STORED", NodeID: h.localPeerID}
}