package kademlia

import (
	"crypto/sha1"
	"encoding/hex"
	"math/big"
	"strings"
)

const IDLength = 40

func KeyFromString(s string) string {
	h := sha1.Sum([]byte(s))
	return hex.EncodeToString(h[:])
}

func Distance(a, b string) *big.Int {
	a = normalize(a)
	b = normalize(b)
	ai, _ := new(big.Int).SetString(a, 16)
	bi, _ := new(big.Int).SetString(b, 16)
	return new(big.Int).Xor(ai, bi)
}

func normalize(s string) string {
	s = strings.ToLower(s)
	if len(s) < IDLength {
		return strings.Repeat("0", IDLength-len(s)) + s
	}
	return s
}