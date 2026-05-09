#!/bin/bash

# Renkler
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

# Docker yolunu otomatik bul (Mac ve Linux uyumlu)
DOCKER=$(which docker)
if [ -z "$DOCKER" ]; then
    echo -e "${RED}Error: docker command not found!${NC}"
    exit 1
fi

# Dosya adını geçerli Docker tag'ine çevir (baştaki _ kaldırılır)
# Dosya adını görseldeki GNS3 stiline çevir (Örn: _makbulut-1_host -> host_makbulut-1)
function to_tag() {
    local file=$1
    if [[ "$file" == *"_host" ]]; then
        # _makbulut-1_host -> host_makbulut-1
        echo "$file" | sed 's/_\(.*\)_host/host_\1/'
    elif [[ "$file" == *"_g" ]]; then
        # _makbulut-1_g -> routeur_makbulut-1
        echo "$file" | sed 's/_\(.*\)_g/routeur_\1/'
    elif [[ "$file" == *"_s" ]]; then
        # _makbulut-1_s -> switch_makbulut
        echo "$file" | sed 's/_\(.*\)_s/switch_\1/'
    else
        # Yedek plan: sadece baştaki _ kaldırılır
        echo "$file" | sed 's/^_//'
    fi
}

function build_image() {
    local folder=$1
    local file=$2
    local tag=$(to_tag "$file")
    echo -e "${BLUE}Building image: ${tag} (from ${file})...${NC}"
    $DOCKER build -t "${tag}" -f "${folder}/${file}" "${folder}/"
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✓ ${tag} built successfully${NC}"
    else
        echo -e "${RED}✗ ${tag} build FAILED${NC}"
        return 1
    fi
}

function test_p1() {
    echo -e "${GREEN}========== P1 TEST STAGE ==========${NC}"

    build_image "P1" "_makbulut-1_host"
    build_image "P1" "_makbulut-2"

    echo ""
    echo -e "${BLUE}[TEST] Validating Router (makbulut-2) processes...${NC}"
    $DOCKER rm -f p1_test_router >/dev/null 2>&1
    $DOCKER run -dit --privileged --name p1_test_router makbulut-2
    sleep 5
    echo -e "${BLUE}--- ps output ---${NC}"
    $DOCKER exec p1_test_router ps
    echo -e "${BLUE}-----------------${NC}"
    $DOCKER rm -f p1_test_router >/dev/null 2>&1

    echo ""
    echo -e "${BLUE}[TEST] Validating Host (makbulut-1_host)...${NC}"
    $DOCKER rm -f p1_test_host >/dev/null 2>&1
    $DOCKER run -dit --privileged --name p1_test_host makbulut-1_host
    sleep 3
    echo -e "${BLUE}--- ps output ---${NC}"
    $DOCKER exec p1_test_host ps
    echo -e "${BLUE}-----------------${NC}"
    $DOCKER rm -f p1_test_host >/dev/null 2>&1

    echo -e "${GREEN}========== P1 COMPLETE ==========${NC}"
}

function test_p2() {
    echo -e "${GREEN}========== P2 TEST STAGE (VXLAN) ==========${NC}"

    for img in _makbulut-1_host _makbulut-2_host _makbulut-1_g _makbulut-2_g _makbulut-1_s _makbulut-2_s; do
        build_image "P2" "$img"
    done

    echo ""
    echo -e "${BLUE}[TEST] Validating Gateway 1 (routeur_makbulut-1)...${NC}"
    $DOCKER rm -f p2_test_g1 >/dev/null 2>&1
    $DOCKER run -dit --privileged --name p2_test_g1 routeur_makbulut-1
    sleep 5
    echo -e "${BLUE}--- ip addr ---${NC}"
    $DOCKER exec p2_test_g1 ip addr
    echo -e "${BLUE}--- ps output ---${NC}"
    $DOCKER exec p2_test_g1 ps
    echo -e "${BLUE}---------------${NC}"
    $DOCKER rm -f p2_test_g1 >/dev/null 2>&1

    echo -e "${GREEN}========== P2 COMPLETE ==========${NC}"
}

function test_p3() {
    echo -e "${GREEN}========== P3 TEST STAGE (BGP-EVPN) ==========${NC}"

    # P3 İmaj listesi (Görseldeki tam liste)
    local p3_images=(
        "_makbulut-1" "_makbulut-1_host"
        "_makbulut-2" "_makbulut-2_host"
        "_makbulut-3" "_makbulut-3_host"
        "_makbulut-4"
    )

    for img in "${p3_images[@]}"; do
        build_image "P3" "$img"
    done

    echo ""
    echo -e "${BLUE}[TEST] Validating Router 1 (routeur_makbulut-1)...${NC}"
    # Not: P3'te router_makbulut-1 olarak tag'lenecek
    local test_container="p3_test_r1"
    $DOCKER rm -f $test_container >/dev/null 2>&1
    $DOCKER run -dit --privileged --name $test_container routeur_makbulut-1
    sleep 5
    echo -e "${BLUE}--- FRR Status ---${NC}"
    $DOCKER exec $test_container vtysh -c "show version"
    echo -e "${BLUE}--- IP Routes ---${NC}"
    $DOCKER exec $test_container ip route
    echo -e "${BLUE}-----------------${NC}"
    $DOCKER rm -f $test_container >/dev/null 2>&1

    echo -e "${GREEN}========== P3 COMPLETE ==========${NC}"
}

# Ana Mantık
case "$1" in
    p1)
        test_p1
        ;;
    p2)
        test_p2
        ;;
    p3)
        test_p3
        ;;
    clean)
        echo -e "${RED}Cleaning all test containers...${NC}"
        $DOCKER rm -f $($DOCKER ps -aq --filter "name=p1_test" --filter "name=p2_test" --filter "name=p3_test") >/dev/null 2>&1
        echo -e "${GREEN}Done.${NC}"
        ;;
    *)
        echo "Usage: $0 {p1|p2|p3|clean}"
        exit 1
esac
