# Part 1: GNS3 configuration with Docker

The aim for this part is to understand how virtual machines (switches, routes etc.) works on GNS3. After we learn why we are using GNS3 from previous readme file let's start to how to configure it.

Start with the create two docker images. One of them will represent our host machine and other one is for router. This two image prepared accordingly subject needs. Let's check deeply.

### Host

We have free to choose our operating system but as a subject recommendation we will continue to use Alpine. There is only one restriction for system which is it must contain at least busybox or an equvalent solution. As we can see from [Alpine](https://alpinelinux.org/) distribution website it's already containing busybox in it. So our Dockerfile will be like [this](P1/host/Dockerfile).

### Router

It's also free to choose the system in here. We will continue with alpine again. But there is other rules for this image:

- A software that manages packet routing (zebra or quagga).
- The service BGPD active and configured.
- The service OSPFD active and configured.
- An IS-IS routing engine service.
- busybox or an equivalent.

Let's check all of them one by one.

#### Zebra or quagga?
asd








********************************************************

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
