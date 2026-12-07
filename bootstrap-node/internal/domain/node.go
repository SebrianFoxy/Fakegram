package domain

import "time"

type Node struct {
	PeerID  string    `json:"peerId"`
	Address string    `json:"address,omitempty"` 
	LastSeen time.Time `json:"lastSeen"`
}