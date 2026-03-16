# Project 05: Client Dashboard

Automated client reporting dashboard that generates beautiful HTML reports from various data sources.

## 🎯 What This Project Does

The Client Dashboard project:
- Generates professional HTML reports for clients
- Aggregates data from multiple sources (analytics, databases, APIs)
- Creates visualizations (charts, graphs, tables)
- Sends automated scheduled reports
- Supports custom branding and white-labeling
- Exports to multiple formats (HTML, PDF, email)

## 📁 Files in This Project

| File | Description |
|-------------|-------------|
| `dashboard-generator.yaml` | Main automation skill for report generation |
| `report-template.html` | HTML template for client reports |
| `README.md` | This file |

## 🚀 Quick Start

### 1. Configure Report Template

Edit `report-template.html` to match your brand:
```html
<!-- Update these sections -->
<div class="brand-header">
  <img src="your-logo.png" alt="Your Company">
  <h1>Client Performance Report</h1>
</div>
```

### 2. Set Data Sources

```bash
# Configure data connections
export ANALYTICS_API_KEY="..."
export DATABASE_URL="..."
export CRM_API_TOKEN="..."
```

### 3. Generate Report

```bash
# Single report
openclaw skill run dashboard-generator.yaml \
  --client "Acme Corp" \
  --period "2024-Q4"

# Scheduled reports
openclaw automation create \
  --file dashboard-generator.yaml \
  --schedule "0 9 1 * *"  # Monthly on 1st at 9 AM
```

## 🔧 Configuration

### Report Types

Configure different report templates:

```yaml
# In dashboard-generator.yaml
report_types:
  executive_summary:
    sections:
      - kpis
      - highlights
      - recommendations
    style: "minimal"
  
  detailed_analytics:
    sections:
      - kpis
      - traffic_analysis
      - conversion_funnel
      - channel_performance
      - geographic_data
    style: "comprehensive"
  
  campaign_report:
    sections:
      - campaign_overview
      - performance_metrics
      - creative_analysis
      - budget_utilization
    style: "marketing"
```

### Data Sources

```yaml
sources:
  google_analytics:
    property_id: "GA_PROPERTY_ID"
    metrics: [sessions, users, conversions, revenue]
  
  database:
    connection: "{{env.DATABASE_URL}}"
    queries:
      sales: "SELECT * FROM sales WHERE date >= {{start_date}}"
      customers: "SELECT * FROM customers WHERE created >= {{start_date}}"
  
  api:
    crm: "https://api.crm.com/v1/deals"
    support: "https://api.zendesk.com/v1/tickets"
```

## 📊 Report Sections

### Available Sections

| Section | Description | Data Required |
|---------|-------------|---------------|
| KPI Cards | Key metrics at a glance | metrics array |
| Line Chart | Trends over time | time series data |
| Bar Chart | Comparisons | categorical data |
| Pie Chart | Distribution | percentage data |
| Data Table | Detailed breakdowns | tabular data |
| Geographic Map | Location data | geo coordinates |
| Funnel | Conversion steps | funnel stages |
| Text Summary | Executive commentary | text content |

### Section Configuration

```yaml
sections:
  - type: kpi_cards
    title: "Key Performance Indicators"
    metrics:
      - name: "Total Revenue"
        key: revenue
        format: currency
        comparison: previous_period
      - name: "Conversion Rate"
        key: conversion_rate
        format: percentage
  
  - type: line_chart
    title: "Traffic Trend"
    data_source: analytics.sessions
    x_axis: date
    y_axis: sessions
  
  - type: data_table
    title: "Top Performing Campaigns"
    data_source: campaigns.top_10
    columns: [name, impressions, clicks, ctr, cost]
```

## 🎨 Customization

### Brand Colors

```css
/* In report-template.html */
:root {
  --primary-color: #2563eb;
  --secondary-color: #1e40af;
  --success-color: #10b981;
  --warning-color: #f59e0b;
  --danger-color: #ef4444;
  --text-color: #1f2937;
  --bg-color: #ffffff;
}
```

### Custom CSS

```yaml
# In dashboard-generator.yaml
custom_styling:
  css_file: "./styles/client-custom.css"
  fonts:
    - "Inter"
    - "Roboto"
  logo: "./assets/client-logo.png"
  watermark: false
```

### Dynamic Content

```html
<!-- Template variables -->
<h1>{{report_title}}</h1>
<p>Generated for: {{client_name}}</p>
<p>Period: {{date_range.start}} to {{date_range.end}}</p>

<!-- Conditional sections -->
{{#if show_recommendations}}
<div class="recommendations">
  <h2>Recommendations</h2>
  {{#each recommendations}}
  <div class="rec-item">
    <strong>{{priority}}:</strong> {{text}}
  </div>
  {{/each}}
</div>
{{/if}}
```

## 📧 Distribution

### Email Configuration

```yaml
email:
  smtp:
    host: "smtp.gmail.com"
    port: 587
    user: "{{env.EMAIL_USER}}"
    pass: "{{env.EMAIL_PASS}}"
  
  template:
    subject: "{{client_name}} - Monthly Performance Report"
    body: "Please find attached your performance report..."
    attachments:
      - html_report
      - pdf_export
  
  recipients:
    - "{{client_email}}"
    - "{{account_manager_email}}"
```

### Web Hosting

```yaml
hosting:
  s3:
    bucket: "client-reports"
    path: "{{client_id}}/{{year}}/{{month}}"
    public: false
    expires: "30 days"
  
  cloudfront:
    enabled: true
    domain: "reports.yourcompany.com"
```

## 🐛 Troubleshooting

**"Chart not rendering"**
- Check data format matches chart type
- Verify numeric values are not strings
- Ensure date formats are consistent

**"Template variables not replaced"**
- Check variable names match exactly
- Verify data source is returning values
- Use `{{debug data}}` to inspect available variables

**"PDF export fails"**
- Install Chrome/Chromium for headless printing
- Check font files are accessible
- Reduce image sizes if timeout occurs

## 💡 Advanced Features

### Interactive Elements

```javascript
// Add to template for interactive charts
<script>
  // Toggle data series
  function toggleSeries(seriesName) {
    chart.toggleSeries(seriesName);
  }
  
  // Drill-down functionality
  function drillDown(category) {
    loadDetailedData(category);
  }
</script>
```

### Real-time Data

```yaml
real_time_widgets:
  - type: live_counter
    source: "analytics.current_users"
    refresh: 30  # seconds
  
  - type: notification_feed
    source: "webhook.events"
    max_items: 10
```

### Multi-language Support

```yaml
localization:
  default: "en"
  available: ["en", "es", "fr", "de"]
  translations:
    revenue: { en: "Revenue", es: "Ingresos" }
    conversion: { en: "Conversion", es: "Conversión" }
```

## 📚 Resources

- [Chart.js Documentation](https://www.chartjs.org/docs/)
- [HTML Report Best Practices](https://docs.openclaw.io/reports)
- [Email Deliverability Guide](https://docs.openclaw.io/email)
