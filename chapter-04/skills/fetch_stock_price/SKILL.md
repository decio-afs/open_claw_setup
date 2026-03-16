---
name: fetch_stock_price
description: Retrieves current stock price for a given ticker symbol using web search
---

# Fetch Stock Price Skill

This skill searches for and extracts current stock price information.

## Usage

Call this skill with a ticker symbol:

```
Fetch stock price for AAPL
Get current price of TSLA
```

## How It Works

1. Uses `web_search` to find current price data
2. Extracts structured information from search results
3. Returns formatted price data

## Parameters

- `ticker` (string): Stock ticker symbol (e.g., AAPL, MSFT, TSLA)

## Example Handler

```javascript
async function handler(ctx, args) {
  const { ticker } = args;
  
  // Search for stock price
  const searchResult = await ctx.tools.web_search({
    query: `${ticker} stock price today`
  });
  
  // Extract price information using LLM
  const extraction = await ctx.tools.web_search({
    query: `${ticker} current stock price market cap`
  });
  
  // Parse and return structured data
  return {
    ticker: ticker.toUpperCase(),
    price: extraction, // Parsed from search
    timestamp: new Date().toISOString()
  };
}
```