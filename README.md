# Docker Compose Updater

A simple Bash script to update Docker Compose projects.

## Features

-   Pulls the latest Docker images.
-   Recreates containers using `docker compose up -d`.
-   Checks command exit codes and stops on failure.
-   Offers optional Docker image pruning after successful updates.

## Requirements

-   Linux
-   Bash
-   Docker Engine
-   Docker Compose plugin

## Configuration

Edit `COMPOSE_DIRS` in `update-containers.sh` to specify the Docker
Compose project directories.

## Usage

Make the script executable:

``` bash
chmod +x update-containers.sh
```

Run:

``` bash
./update-containers.sh
```

## Docker Image Cleanup

After successful updates, the script offers the option to prune unused
Docker images.

This uses:

``` bash
docker image prune -f
```
