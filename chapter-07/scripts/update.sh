#!/bin/bash
# OpenClaw Update Script
# Safely updates OpenClaw Gateway and skills

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log() {
    echo -e "${GREEN}[$(date +'%Y-%m-%d %H:%M:%S')]${NC} $1"
}

warn() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

# Check if running as root
if [ "$EUID" -eq 0 ]; then
    error "Do not run this script as root"
    exit 1
fi

OPENCLAW_HOME="${OPENCLAW_HOME:-$HOME/.openclaw}"
BACKUP_DIR="$OPENCLAW_HOME/backups/$(date +%Y%m%d_%H%M%S)"

log "OpenClaw Update Script"
log "======================"
info "OpenClaw Home: $OPENCLAW_HOME"
info "Backup Directory: $BACKUP_DIR"

# Create backup
echo ""
log "Step 1: Creating backup..."
mkdir -p "$BACKUP_DIR"
cp -r "$OPENCLAW_HOME/config" "$BACKUP_DIR/" 2>/dev/null || warn "No config directory"
cp -r "$OPENCLAW_HOME/skills" "$BACKUP_DIR/" 2>/dev/null || warn "No skills directory"
cp -r "$OPENCLAW_HOME/data" "$BACKUP_DIR/" 2>/dev/null || warn "No data directory"
log "Backup created at $BACKUP_DIR"

# Check for updates
echo ""
log "Step 2: Checking for updates..."

# Get current version
CURRENT_VERSION=$(openclaw --version 2>/dev/null || echo "unknown")
info "Current version: $CURRENT_VERSION"

# Check latest version (example using npm)
LATEST_VERSION=$(npm view openclaw version 2>/dev/null || echo "unknown")
info "Latest version: $LATEST_VERSION"

if [ "$CURRENT_VERSION" = "$LATEST_VERSION" ]; then
    log "Already up to date!"
    exit 0
fi

# Stop OpenClaw
echo ""
log "Step 3: Stopping OpenClaw..."
if systemctl is-active --quiet openclaw 2>/dev/null; then
    sudo systemctl stop openclaw
    log "OpenClaw stopped"
else
    warn "OpenClaw service not running or not using systemd"
fi

# Update OpenClaw
echo ""
log "Step 4: Updating OpenClaw..."
npm install -g openclaw@latest

# Verify installation
NEW_VERSION=$(openclaw --version)
log "Updated to version: $NEW_VERSION"

# Update skills
echo ""
log "Step 5: Updating skills..."
openclaw skills update --all || warn "Some skills failed to update"

# Validate configuration
echo ""
log "Step 6: Validating configuration..."
openclaw config validate || error "Configuration validation failed"

# Start OpenClaw
echo ""
log "Step 7: Starting OpenClaw..."
if systemctl is-active --quiet openclaw 2>/dev/null || systemctl list-unit-files | grep -q openclaw; then
    sudo systemctl start openclaw
    sleep 2
    if systemctl is-active --quiet openclaw; then
        log "OpenClaw started successfully"
    else
        error "Failed to start OpenClaw"
        exit 1
    fi
else
    warn "Skipping service start (no systemd service found)"
fi

# Health check
echo ""
log "Step 8: Running health check..."
openclaw doctor || warn "Health check reported issues"

echo ""
log "======================"
log "Update completed successfully!"
info "Previous version: $CURRENT_VERSION"
info "New version: $NEW_VERSION"
info "Backup location: $BACKUP_DIR"
echo ""
echo "If you encounter issues, restore with:"
echo "  cp -r $BACKUP_DIR/* $OPENCLAW_HOME/"