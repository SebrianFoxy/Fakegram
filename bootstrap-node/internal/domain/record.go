package domain

import "time"

type Record struct {
	Key       string    `json:"key"`
	Value     string    `json:"value"`
	Publisher string    `json:"publisherId"`
	Sequence  int       `json:"sequence"`
	ExpiresAt time.Time `json:"expiresAt"`
}

func (r Record) IsExpired() bool {
	return time.Now().After(r.ExpiresAt)
}