package storage

import (
	"log"
	"sync"
	"time"

	"bootstrap-node/internal/domain"
)

type MemoryStore struct {
	mu      sync.RWMutex
	records map[string]domain.Record
	ttl     time.Duration
}

func NewMemoryStore(ttl time.Duration) *MemoryStore {
	return &MemoryStore{
		records: make(map[string]domain.Record),
		ttl:     ttl,
	}
}

func (s *MemoryStore) Put(record domain.Record) (bool, error) {
	s.mu.Lock()
	defer s.mu.Unlock()

	existing, ok := s.records[record.Key]
	if ok {
		log.Printf("[STORE] existing: key=%s seq=%d, new: seq=%d", record.Key, existing.Sequence, record.Sequence)
		if record.Sequence < existing.Sequence {
			return false, nil
		}
	}

	record.ExpiresAt = time.Now().Add(s.ttl)
	s.records[record.Key] = record
	return true, nil
}

func (s *MemoryStore) Get(key string) (domain.Record, bool) {
	s.mu.RLock()
	defer s.mu.RUnlock()
	rec, ok := s.records[key]
	if !ok || rec.IsExpired() {
		return domain.Record{}, false
	}
	return rec, true
}

func (s *MemoryStore) DeleteExpired() int {
	s.mu.Lock()
	defer s.mu.Unlock()

	deleted := 0
	for k, rec := range s.records {
		if rec.IsExpired() {
			delete(s.records, k)
			deleted++
		}
	}
	return deleted
}