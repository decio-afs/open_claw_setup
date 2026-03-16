# OpenClaw Blueprint - Code Repository

Welcome to the official code repository for **"OpenClaw Blueprint: Build Autonomous AI Agents That Actually Work"**

## 📚 About This Repository

This repository contains all the code examples, templates, and project files from the book. Each chapter has its own directory with relevant files.

## 🗂️ Repository Structure

```
code-repo/
├── chapter-01/                  # Introduction and concepts
├── chapter-03/                  # Setup and configuration templates
├── chapter-04/                  # Core automation skills
├── chapter-05/                  # 5 Complete projects
├── chapter-06/                  # Advanced patterns
└── chapter-07/                  # Deployment guides
```

## 🚀 Quick Start

1. **Clone this repository**
   ```bash
   git clone https://github.com/decio-afs/open_claw_setup.git
   cd open_claw_setup
   ```

2. **Install OpenClaw Gateway**
   ```bash
   npm install -g openclaw
   openclaw gateway start
   ```

3. **Set up your environment**
   ```bash
   cp chapter-03/.env.example .env
   # Edit .env with your API keys
   ```

4. **Copy skills to your OpenClaw workspace**
   ```bash
   cp -r chapter-04/skills/* ~/.openclaw/skills/
   ```

5. **Run a skill**
   ```bash
   openclaw skills list
   ```

## 🔑 Required API Keys

Before running examples, you'll need:

- **OpenAI API Key** - For AI model access
- **OpenWeather API Key** - For weather examples (free tier available)
- **Telegram Bot Token** - For notification examples (create via @BotFather)
- **TikTok/Douyin credentials** - For social media monitoring

## 📖 Chapter Guide

| Chapter | Contents | Difficulty |
|---------|----------|------------|
| Ch 01 | Introduction concepts | ⭐ Beginner |
| Ch 03 | Setup templates | ⭐ Beginner |
| Ch 04 | Core skills | ⭐⭐ Intermediate |
| Ch 05 | Complete projects | ⭐⭐⭐ Advanced |
| Ch 06 | Advanced patterns | ⭐⭐⭐⭐ Expert |
| Ch 07 | Deployment | ⭐⭐⭐ Advanced |

## 🛠️ Projects Included

1. **TikTok Monitor** - Track trends and competitors
2. **AI Digest** - Daily news summary bot
3. **Lead Scraper** - Automated lead generation
4. **Research Team** - Multi-agent research system
5. **Client Dashboard** - Automated reporting

## 🐛 Troubleshooting

### Common Issues

**Skill not found:**
```bash
# Make sure you're in the correct directory
pwd
# Should show: .../openclaw-blueprint-code
```

**API key errors:**
- Check that your `.env` file exists and has correct values
- Verify API keys are valid and have sufficient quota

**Permission denied:**
```bash
chmod +x chapter-07/scripts/*.sh
```

## 🤝 Contributing

Found an issue? Please open an issue or submit a PR!

## 📄 License

MIT License - See [LICENSE](LICENSE) file for details.

## 📮 Support

- Book website: https://openclaw.blueprint
- Documentation: https://docs.openclaw.io
- Community Discord: https://discord.gg/openclaw

---

**Happy Building! 🤖**
