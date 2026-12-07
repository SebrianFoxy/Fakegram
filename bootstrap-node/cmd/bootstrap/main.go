package main

import (
	"log"
	"os"
	"os/signal"
	"syscall"
	"time"

	"bootstrap-node/internal/kademlia"
	"bootstrap-node/internal/service"
	"bootstrap-node/internal/storage"
	"bootstrap-node/internal/transport"
)

func main() {
	const localPeerID = "0000000000000000000000000000000000000001"
	const udpAddr = ":33445"

	table := kademlia.NewRoutingTable(20)
	nodeRegistry := kademlia.NewNodeRegistryAdapter(table)
	store := storage.NewMemoryStore(24 * time.Hour)
	handler := service.NewRPCHandler(localPeerID, nodeRegistry, store)
	clients := transport.NewClientRegistry()

	udpServer := transport.NewUDPServer(handler, clients, nodeRegistry)

	go func() {
		ticker := time.NewTicker(5 * time.Minute)
		for range ticker.C {
			deleted := store.DeleteExpired()
			if deleted > 0 {
				log.Printf("cleaned %d expired records", deleted)
			}
		}
	}()

	sig := make(chan os.Signal, 1)
	signal.Notify(sig, syscall.SIGINT, syscall.SIGTERM)
	go func() {
		<-sig
		log.Println("shutting down...")
		udpServer.Stop()
		os.Exit(0)
	}()

	log.Println("Bootstrap node starting...")
	if err := udpServer.Listen(udpAddr); err != nil {
		log.Fatal(err)
	}
}