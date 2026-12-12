#!/bin/bash

set -u

COMPOSE_DIRS=(
    "/home/app/.immich-app"
    "/home/app/.immich-proxy"
)

echo "========================================"
echo "       Docker Container Updates"
echo "========================================"
echo

# Update each Docker Compose project
for DIR in "${COMPOSE_DIRS[@]}"; do

    echo "Updating: $DIR"
    echo "----------------------------------------"

    if ! cd "$DIR"; then
        echo "ERROR: Unable to access $DIR"
        exit 1
    fi

    echo "Pulling latest images..."

    if ! docker compose pull; then
        echo "ERROR: Docker Compose pull failed in $DIR"
        exit 1
    fi

    echo
    echo "Recreating containers..."

    if ! docker compose up -d; then
        echo "ERROR: Docker Compose up failed in $DIR"
        exit 1
    fi

    echo
    echo "SUCCESS: $DIR updated successfully."
    echo
done

# Both projects updated successfully
echo "========================================"
echo "       UPDATES COMPLETED"
echo "========================================"
echo
echo "All Docker Compose projects updated successfully."
echo

# Ask whether to prune unused images
read -r -p "Would you like to prune unused Docker images? (y/n): " ANSWER

case "$ANSWER" in
    [Yy]|[Yy][Ee][Ss])
        echo
        echo "Pruning unused Docker images..."

        if docker image prune -f; then
            echo
            echo "SUCCESS: Docker image pruning completed."
        else
            echo
            echo "ERROR: Docker image pruning failed."
            exit 1
        fi
        ;;
    [Nn]|[Nn][Oo])
        echo
        echo "Docker image pruning skipped."
        ;;
    *)
        echo
        echo "Invalid response. Skipping image pruning."
        ;;
esac

echo
echo "All operations completed."
