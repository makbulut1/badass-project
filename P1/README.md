# Part 1: GNS3 & Docker Basic Setup

## Progress
- [x] Dockerfile.host created (Alpine based)
- [x] Dockerfile.router created (FRR based)
- [ ] Build Docker images
- [ ] Import images to GNS3
- [ ] Create GNS3 topology (`router_makbulut`, `host_makbulut`)
- [ ] Verify connectivity and services

## Build Instructions
To build the images locally:

```bash
# Build Host Image
docker build -t host_makbulut -f Dockerfile.host .

# Build Router Image
docker build -t router_makbulut -f Dockerfile.router .
```

## Critical Notes
- **IP Addresses**: Do not configure default IPs in Dockerfiles.
- **Naming**: Use `makbulut` suffix for all devices in GNS3.
- **Verification**: Check services with `ps` on the router.
