# Project 03: Lead Scraper

Automated lead generation system that finds, scores, and organizes potential customers.

## 🎯 What This Project Does

The Lead Scraper automation:
- Searches for potential leads across multiple platforms
- Extracts contact information and company details
- Scores leads based on custom criteria
- Organizes leads into a structured database
- Exports to CSV/CRM formats
- Sends alerts for high-value leads

## 📁 Files in This Project

| File | Description |
|------|-------------|
| `lead-scraper.yaml` | Main automation skill |
| `scoring-rules.yaml` | Lead scoring configuration |
| `README.md` | This file |

## 🚀 Quick Start

### 1. Configure Scoring Rules

Edit `scoring-rules.yaml` to match your ideal customer profile:
```yaml
criteria:
  company_size:
    weight: 30
    ideal: "50-500 employees"
  
  industry:
    weight: 25
    match: ["SaaS", "Technology", "Fintech"]
```

### 2. Set Search Parameters

```bash
# Define your search
SEARCH_KEYWORDS="AI startups funding 2024"
SEARCH_LOCATIONS="San Francisco, New York, London"
MIN_SCORE=70  # Only keep leads scoring 70+
```

### 3. Run the Scraper

```bash
# Single search
openclaw skill run lead-scraper.yaml \
  --keywords "SaaS companies" \
  --location "California"

# Or schedule daily
openclaw automation create --file lead-scraper.yaml --schedule "0 9 * * 1-5"
```

## 🔧 Configuration

### Search Sources

Configure where to find leads:
- **LinkedIn**: Company pages, job postings
- **Crunchbase**: Funding announcements
- **AngelList**: Startup directories
- **Google Maps**: Local businesses
- **Industry directories**: Niche-specific sites

### Scoring Criteria

```yaml
# In scoring-rules.yaml
criteria:
  # Company attributes
  funding_stage:
    weight: 25
    scores:
      "Series A": 80
      "Series B": 90
      "Series C+": 70
      "Bootstrapped": 50
  
  # Contact quality
  has_email:
    weight: 20
    score: 100  # Full points if email found
  
  has_phone:
    weight: 10
    score: 50
  
  # Intent signals
  hiring_signal:
    weight: 30
    keywords: ["sales", "business development", "growth"]
    score: 90
  
  recent_news:
    weight: 15
    time_window: "30 days"
    score: 75
```

## 📊 Output Format

### CSV Export
```csv
score,company_name,website,industry,size,contact_name,email,phone,source,last_updated
92,TechCorp Inc,techcorp.com,SaaS,150,John Smith,john@techcorp.com,+1-555-0123,LinkedIn,2025-01-15
78,StartupXYZ,startupxyz.com,Fintech,45,Jane Doe,jane@startupxyz.com,,Crunchbase,2025-01-15
```

### JSON Format
```json
{
  "lead_id": "uuid",
  "score": 92,
  "company": {
    "name": "TechCorp Inc",
    "website": "techcorp.com",
    "industry": "SaaS",
    "size": "150 employees",
    "location": "San Francisco, CA"
  },
  "contact": {
    "name": "John Smith",
    "title": "VP Sales",
    "email": "john@techcorp.com",
    "linkedin": "linkedin.com/in/johnsmith"
  },
  "signals": ["hiring sales team", "recent funding"],
  "source": "LinkedIn",
  "discovered": "2025-01-15T10:30:00Z"
}
```

## 🔔 Alert Rules

Set up notifications for high-value leads:

```yaml
# In lead-scraper.yaml
alerts:
  high_value:
    condition: "score >= 90"
    action: "send_telegram"
    message: "🔥 Hot lead detected: {{company_name}} (Score: {{score}})"
  
  fast_mover:
    condition: "signals contains 'hiring' AND score >= 75"
    action: "send_email"
    to: "sales@yourcompany.com"
```

## 🛡️ Compliance & Ethics

⚠️ **Important Guidelines:**

### Do:
- Only scrape publicly available information
- Respect robots.txt and rate limits
- Provide opt-out mechanisms
- Comply with GDPR/CCPA if applicable
- Keep data secure and encrypted

### Don't:
- Scrape private/protected data
- Buy or use stolen lead lists
- Spam contacts
- Ignore unsubscribe requests
- Share data with third parties

## 🐛 Troubleshooting

**"Rate limited by LinkedIn"**
- Use rotating proxies
- Increase delay between requests
- Consider LinkedIn Sales Navigator API

**"No emails found"**
- Try email finder tools (Hunter.io, Snov.io)
- Check company website contact pages
- Use pattern guessing (firstname@company.com)

**"Low quality leads"**
- Refine search keywords
- Adjust scoring weights
- Add more negative keywords to exclude

## 💡 Advanced Features

### Enrichment
```yaml
enrichment:
  - clearbit  # Company intelligence
  - hunter    # Email verification
  - zerobounce # Email validation
```

### CRM Integration
```yaml
output:
  - csv
  - webhook: "https://api.salesforce.com/leads"
  - hubspot
  - pipedrive
```

### Deduplication
```yaml
deduplication:
  match_fields: ["email", "website", "company_name"]
  fuzzy_match: true
  threshold: 0.85
```

## 📚 Resources

- [Web Scraping Best Practices](https://docs.openclaw.io/scraping)
- [Lead Scoring Guide](https://www.hubspot.com/sales/lead-scoring-guide)
- [GDPR Compliance for Sales](https://gdpr.eu/checklist/)