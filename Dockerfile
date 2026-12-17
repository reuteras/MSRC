# syntax=docker/dockerfile:1

# Build stage: use the 730MB sdk image to build
FROM mcr.microsoft.com/dotnet/sdk:10.0@sha256:e180aaae898a345ae78ff75c972c67f5ab4ea94c20587f57f0ac11aa8a04b08a AS builder

LABEL maintainer="MSRC Project"

# PowerShell 7.6 (LTS, runs on .NET 10)
RUN dotnet tool install -g PowerShell --version 7.6.9

# Final stage: discard all builder data, copy only required files to smaller 180MB base image
FROM mcr.microsoft.com/dotnet/runtime:10.0@sha256:67c5b1b88624e3deb58d0595cb3549007b2ca219c53e5a35b48ae703aa207480

LABEL maintainer="MSRC Project"

COPY --from=builder /root/.dotnet/tools/ /bin

# Run powershell
CMD ["pwsh"]
