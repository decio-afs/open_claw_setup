# AI Daily Digest Automation

Curates and delivers personalized daily news digests.

## Features

- Aggregates news from multiple sources
- AI-powered summarization
- Categorized content (Tech, Business, Science)
- Scheduled delivery via Telegram

## Files

- `digest.js` - Main automation script
- `sources.json` - News source configuration
- `categories.json` - Category keywords

## Setup

1. Configure sources in `sources.json`
2. Set Telegram credentials in environment
3. Schedule via cron: `0 8 * * * /path/to/digest.js`