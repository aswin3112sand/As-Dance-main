#!/bin/bash
cd frontend
npm run build:backend
cd ../backend
pkill -f "mvnw spring-boot:run"
sleep 2
./mvnw spring-boot:run
