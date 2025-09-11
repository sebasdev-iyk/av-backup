#!/bin/bash

echo "Testing authentication system..."

# Test 1: Check if all services are running
echo "Test 1: Checking service status"
docker-compose ps

# Test 2: Test login API with different user types
echo "Test 2: Testing login API"

echo "  Testing alumno user..."
curl -s -X POST http://localhost:8082/login -H "Content-Type: application/json" -d '{"username":"alumno1", "password":"password123"}' | grep -q "Juan Alumno" && echo "  ✓ Alumno login successful" || echo "  ✗ Alumno login failed"

echo "  Testing padre user..."
curl -s -X POST http://localhost:8082/login -H "Content-Type: application/json" -d '{"username":"padre1", "password":"password123"}' | grep -q "Maria Padre" && echo "  ✓ Padre login successful" || echo "  ✗ Padre login failed"

echo "  Testing profesor user..."
curl -s -X POST http://localhost:8082/login -H "Content-Type: application/json" -d '{"username":"profesor1", "password":"password123"}' | grep -q "Carlos Profesor" && echo "  ✓ Profesor login successful" || echo "  ✗ Profesor login failed"

echo "  Testing administrativo user..."
curl -s -X POST http://localhost:8082/login -H "Content-Type: application/json" -d '{"username":"admin1", "password":"password123"}' | grep -q "Ana Admin" && echo "  ✓ Administrativo login successful" || echo "  ✗ Administrativo login failed"

echo "Test 3: Testing invalid credentials"
curl -s -X POST http://localhost:8082/login -H "Content-Type: application/json" -d '{"username":"invalid", "password":"invalid"}' | grep -q "Invalid credentials" && echo "  ✓ Invalid credentials correctly rejected" || echo "  ✗ Invalid credentials not handled properly"

echo "All tests completed!"