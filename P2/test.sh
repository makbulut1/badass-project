docker rm -f local_router_test
docker build -t router_makbulut -f Dockerfile.router .
docker run -dit --privileged --name local_router_test router_makbulut
sleep 8
docker exec local_router_test ps aux


