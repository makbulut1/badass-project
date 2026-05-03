#!/bin/bash

# Renkler
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

DOCKER=/usr/local/bin/docker

function build_image() {
    local folder=$1
    local file=$2
    echo -e "${BLUE}Building image: ${file}...${NC}"
    $DOCKER build -t "${file}" -f "${folder}/${file}" "${folder}/"
}

function test_p1() {
    echo -e "${GREEN}--- P1 TEST STAGE ---${NC}"
    build_image "P1" "_makbulut-1_host"
    build_image "P1" "_makbulut-2"
    
    echo -e "${BLUE}Validating Router (_makbulut-2) processes...${NC}"
    $DOCKER rm -f p1_test_router >/dev/null 2>&1
    $DOCKER run -dit --privileged --name p1_test_router _makbulut-2
    sleep 5
    $DOCKER exec p1_test_router ps
    $DOCKER rm -f p1_test_router
    echo -e "${GREEN}P1 Validation Complete!${NC}"
}

function test_p2() {
    echo -e "${GREEN}--- P2 TEST STAGE (VXLAN) ---${NC}"
    # Imajları Build Et (Görseldeki isimlerle)
    for img in _makbulut-1_host _makbulut-2_host _makbulut-1_g _makbulut-2_g; do
        build_image "P2" "$img"
    done

    echo -e "${BLUE}Validating P2 Gateway (_makbulut-1_g) config...${NC}"
    $DOCKER rm -f p2_test_g1 >/dev/null 2>&1
    $DOCKER run -dit --privileged --name p2_test_g1 _makbulut-1_g
    sleep 3
    echo -e "${BLUE}Interfaces in Gateway 1:${NC}"
    $DOCKER exec p2_test_g1 ip addr show
    $DOCKER rm -f p2_test_g1
    echo -e "${GREEN}P2 Build and Basic Validation Complete!${NC}"
}

# Ana Mantık
case "$1" in
    p1)
        test_p1
        ;;
    p2)
        test_p2
        ;;
    clean)
        echo -e "${RED}Cleaning all test containers...${NC}"
        $DOCKER ps -a | grep _makbulut | awk '{print $1}' | xargs $DOCKER rm -f >/dev/null 2>&1
        ;;
    *)
        echo "Usage: $0 {p1|p2|clean}"
        exit 1
esac
