package storage

import "bootstrap-node/internal/domain"

type RecordStore interface {
	Put(record domain.Record) (bool, err error)
	Get(key string) (domain.Record, bool)
	DeleteExpired() int
}