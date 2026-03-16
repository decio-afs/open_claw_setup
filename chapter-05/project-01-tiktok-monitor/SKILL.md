---
name: tiktok_monitor
description: Monitor TikTok accounts for new content and viral trends
---

# TikTok Monitor

Monitors specified TikTok accounts for new posts and engagement spikes.

## Usage

```
Monitor TikTok account @username for new posts
Check @creator for viral videos
```

## Features

- Tracks new video uploads
- Detects viral content (high engagement)
- Stores state to avoid duplicate notifications
- Sends alerts via Telegram

## Setup

1. Set environment variables:
   - `TELEGRAM_BOT_TOKEN`
   - `TELEGRAM_CHAT_ID`

2. Run the monitor script or schedule via cron

## How It Works

Uses browser automation to:
1. Visit TikTok profile page
2. Extract video metadata (views, likes, upload time)
3. Compare with stored state
4. Send notifications for new/viral content

## Script

See `scripts/tiktok-monitor.js` for the implementation.