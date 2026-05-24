# Build the container (once or after Dockerfile changes)
docker compose build

# Start QML preview (shows window on Mac via XQuartz)
./start.sh qml /widgets/org.persona5.clock/contents/ui/main.qml

# Or: interactive shell inside the container
./start.sh
# Then inside:
qml /widgets/org.persona5.clock/contents/ui/main.qml