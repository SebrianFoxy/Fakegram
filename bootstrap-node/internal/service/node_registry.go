package service

import "bootstrap-node/internal/domain"

type NodeRegistry interface {
	Add(node domain.Node)
	Remove(peerID string)
	Touch(peerID string)
	Closest(targetID string, count int) []domain.Node
}

type RecordStorage interface {
	Put(record domain.Record) (bool, error)
	Get(key string) (domain.Record, bool)
	DeleteExpired() int
}