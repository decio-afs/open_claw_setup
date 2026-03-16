# Project 01: TikTok Monitor

Monitor TikTok accounts, track trending content, and get alerts for new posts.

## 🎯 What This Project Does

This automation monitors specified TikTok accounts and:
- Detects new video uploads
- Extracts engagement metrics (views, likes, shares)
- Identifies trending hashtags and sounds
- Sends notifications when targets post new content
- Generates weekly competitor analysis reports

## 📁 Files in This Project

| File | Description |
|------|-------------|
| `tiktok-monitor.yaml` | Main automation skill |
| `requirements.txt` | Python dependencies (if using scraper) |
| `README.md` | This file |

## 🚀 Quick Start

### 1. Install Dependencies

```bash
pip install -r requirements.txt
```

### 2. Configure Environment Variables

Add to your `.env` file:
```
TIKTOK_MONITOR_INTERVAL=3600
TIKTOK_ACCOUNTS_TO_MONITOR=@account1,@account2,@viral_user
TELEGRAM_BOT_TOKEN=your_token
TELEGRAM_CHAT_ID=your_chat_id
```

### 3. Run the Monitor

```bash
# One-time run
openclaw skill run tiktok-monitor.yaml --accounts "@target1,@target2"

# Or schedule with cron
openclaw automation create --file tiktok-monitor.yaml --schedule "0 */6 * * *"
```

## 🔧 Configuration Options

### Monitor Settings

```yaml
# In tiktok-monitor.yaml
parameters:
  accounts: "comma,separated,usernames"
  check_interval: 3600  # seconds between checks
  notify_on: ["new_video", "viral_content", "engagement_spike"]
```

### Notification Channels

- **Telegram**: Instant mobile notifications
- **Email**: Daily digest summaries
- **Discord**: Team channel alerts
- **Webhook**: Integration with Slack, Teams, etc.

## 📊 Output Examples

### New Video Alert
```
🎬 New Video from @target_user!

Title: "Amazing life hack you need to try!"
Posted: 5 minutes ago
Views: 12.5K (trending ↑)
Likes: 3.2K
Shares: 890

🔗 https://tiktok.com/@target_user/video/123456
```

### Weekly Report
```
📈 Weekly TikTok Report (Jan 1-7)

Most Active Account: @competitor1 (8 videos)
Highest Engagement: @viral_user (avg 100K views)
Trending Hashtag: #LifeHacks (seen in 12 videos)
Top Performing Sound: "Original Sound - username"
```

## 🛡️ Ethical Considerations

⚠️ **Important**: Only monitor:
- Your own accounts
- Public competitor accounts (ethical competitive analysis)
- Accounts that explicitly allow monitoring

**Never**:
- Scrape private accounts
- Violate TikTok's Terms of Service
- Use data for harassment or stalking
- Resell scraped data

## 🔍 How It Works

1. **Browser Automation**: Uses headless Chrome to visit profile pages
2. **Content Extraction**: Parses video metadata from page HTML
3. **Change Detection**: Compares with previous snapshot to find new content
4. **Data Storage**: Saves metrics to local SQLite database
5. **Alert System**: Triggers notifications based on rules

## 🐛 Troubleshooting

**"Page not loading" errors:**
- TikTok may be blocking your IP. Use residential proxies.
- Check browser version compatibility.
- Enable `headless: false` temporarily to debug.

**Missing data:**
- TikTok changes their HTML structure frequently.
- Update selectors in the skill file.
- Check the browser snapshot for debugging.

**Rate limiting:**
- Increase check interval (recommend minimum 1 hour).
- Rotate between multiple accounts/proxies.
- Use official TikTok API if available.

## 📚 Next Steps

- Integrate with sentiment analysis to gauge audience reactions
- Build a dashboard to visualize trends over time
- Add automatic screenshot capture of viral content
- Set up auto-archiving of deleted videos

## 📖 Resources

- [TikTok Official API](https://developers.tiktok.com/)
- [OpenClaw Browser Docs](https://docs.openclaw.io/browser)
- [Chapter 6: Advanced Patterns](../chapter-06/)