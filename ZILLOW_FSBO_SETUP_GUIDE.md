# Zillow FSBO Property Analyzer - Setup Guide

Complete step-by-step guide to set up your automated FSBO property analysis workflow in n8n.

## Table of Contents
1. [Prerequisites](#prerequisites)
2. [Airtable Setup](#airtable-setup)
3. [API Key Setup](#api-key-setup)
4. [n8n Installation & Import](#n8n-installation--import)
5. [Workflow Configuration](#workflow-configuration)
6. [Testing & Deployment](#testing--deployment)
7. [Troubleshooting](#troubleshooting)

---

## Prerequisites

Before starting, ensure you have:
- [ ] Airtable account (free tier works)
- [ ] n8n instance (cloud or self-hosted)
- [ ] OpenAI API key with credits
- [ ] RapidAPI account with Zillow API access
- [ ] Basic understanding of JSON and APIs

**Estimated Setup Time:** 30-45 minutes

---

## Airtable Setup

### Step 1: Create Your Base

1. Log into [Airtable](https://airtable.com)
2. Click **"Create a base"** → **"Start from scratch"**
3. Name it: `FSBO Property Pipeline`

### Step 2: Configure Table Fields

Create a table named **"Properties"** with these fields:

| Field Name | Field Type | Configuration |
|------------|-----------|---------------|
| Property ID | Single line text | Primary field |
| Address | Long text | Plain text |
| Price | Currency | USD, precision $1 |
| Status | Single select | Options: "Uncontacted", "Contacted", "Follow-up", "Closed" |
| Phone Number | Phone number | US format |
| Communication Template | Long text | Enable rich text formatting |
| Market Analysis | Long text | Plain text |
| Offer Price | Currency | USD, precision $1 |
| Investment Metrics | Long text | Plain text |
| Expected Cash Flow | Currency | USD, precision $1 |
| Expected ROI | Percent | 2 decimal places, % format |
| Follow-up Date | Date | Include time, US format |
| Created | Created time | Auto-generated |
| Last Modified | Last modified time | Auto-generated |

### Step 3: Set Default Values

1. Click on **"Status"** field settings
2. Set default value: `Uncontacted`
3. Reorder options: Uncontacted → Contacted → Follow-up → Closed

### Step 4: Generate Personal Access Token

1. Go to [Airtable Account Settings](https://airtable.com/create/tokens)
2. Click **"Create new token"**
3. Name it: `n8n FSBO Workflow`
4. Add these scopes:
   - `data.records:read`
   - `data.records:write`
   - `schema.bases:read`
5. Add access to your **"FSBO Property Pipeline"** base
6. Click **"Create token"**
7. **IMPORTANT:** Copy the token immediately (you can't see it again!)
8. Save it securely - you'll need it for n8n

### Step 5: Get Your Base and Table IDs

1. Open your Airtable base
2. Copy the URL - it looks like: `https://airtable.com/appXXXXXXXXXXXXXX/tblYYYYYYYYYYYYYY`
3. Extract IDs:
   - **Base ID:** The part starting with `app...` (e.g., `appXc1234567890abc`)
   - **Table ID:** The part starting with `tbl...` (e.g., `tblXy1234567890xyz`)
4. Save these IDs - you'll need them for n8n configuration

---

## API Key Setup

### OpenAI API Key

1. Go to [OpenAI API Keys](https://platform.openai.com/api-keys)
2. Click **"Create new secret key"**
3. Name it: `n8n FSBO Workflow`
4. Copy the key (starts with `sk-...`)
5. Add $5-10 in credits to your account
6. Set usage limits to prevent unexpected charges

**Expected Cost:** ~$0.10-0.20 per property analyzed

### RapidAPI - Zillow API

1. Go to [RapidAPI Zillow API](https://rapidapi.com/apimaker/api/zillow-com1/)
2. Click **"Subscribe to Test"**
3. Choose a plan:
   - **Free Plan:** 100 requests/month (good for testing)
   - **Basic Plan:** $9.99/month for 500 requests (recommended for production)
4. Subscribe and copy your **X-RapidAPI-Key**
5. Test the API:
   - Click **"Test Endpoint"**
   - Try `propertyExtendedSearch` endpoint
   - Verify you get results

**Note:** The Free plan is limited. For serious use, upgrade to Basic or Pro.

---

## n8n Installation & Import

### Option 1: n8n Cloud (Easiest)

1. Go to [n8n.cloud](https://n8n.cloud)
2. Sign up for free (100 executions/month on free tier)
3. Access your n8n instance

### Option 2: Self-Hosted (Docker)

```bash
# Pull and run n8n
docker run -it --rm \
  --name n8n \
  -p 5678:5678 \
  -v ~/.n8n:/home/node/.n8n \
  n8nio/n8n

# Access at http://localhost:5678
```

### Import the Workflow

1. In n8n, click **"Workflows"** in the sidebar
2. Click **"Import from File"** (or **"Import from URL"**)
3. Select the `zillow-fsbo-workflow.json` file
4. The workflow will appear with all nodes configured
5. Review the workflow canvas - you should see all nodes connected

---

## Workflow Configuration

### Step 1: Configure Airtable Credentials

1. In the workflow, click on the **"Save to Airtable"** node
2. Click **"Create New Credential"**
3. Select **"Airtable Personal Access Token"**
4. Fill in:
   - **Name:** `Airtable FSBO`
   - **Access Token:** [Your token from Airtable setup]
5. Click **"Save"**
6. In the node configuration:
   - **Base ID:** [Your base ID from Step 5]
   - **Table ID:** [Your table ID from Step 5]

### Step 2: Configure RapidAPI Credentials

1. Click on the **"Search Zillow FSBO"** node
2. Click **"Create New Credential"**
3. Select **"RapidAPI"**
4. Fill in:
   - **Name:** `RapidAPI Zillow`
   - **API Key:** [Your X-RapidAPI-Key]
5. Click **"Save"**

### Step 3: Configure OpenAI Credentials

1. Click on the **"Generate Communication Template"** node
2. Click **"Create New Credential"**
3. Select **"OpenAI API"**
4. Fill in:
   - **Name:** `OpenAI FSBO`
   - **API Key:** [Your OpenAI API key]
5. Click **"Save"**

### Step 4: Customize Search Parameters

Edit the **"Search Zillow FSBO"** node:

```javascript
// Default parameters (modify as needed):
{
  "location": "Phoenix, AZ",  // Change to your target market
  "status_type": "ForSale",
  "home_type": "Houses",
  "isForSaleByOwner": "true",
  "doz": "14",  // Days on Zillow (price reduction within last 14 days)
  "isPriceReduced": "true",
  "isAuction": "false"
}
```

**Additional filters you can add:**
- `minPrice`: Minimum price (e.g., "100000")
- `maxPrice`: Maximum price (e.g., "500000")
- `beds_min`: Minimum bedrooms (e.g., "3")
- `baths_min`: Minimum bathrooms (e.g., "2")

### Step 5: Adjust Investment Assumptions

Edit the **"Calculate Investment Metrics"** node (lines 14-18):

```javascript
// Current assumptions:
const downPaymentPercent = 0.20;  // 20% down
const closingCostsPercent = 0.03; // 3% closing costs
const interestRate = 0.07;        // 7% interest rate
const loanTermYears = 30;         // 30-year mortgage

// Operating expense assumptions:
const propertyTaxRate = 0.02;     // 2% annual property tax
const insuranceRate = 0.005;      // 0.5% annual insurance
const maintenanceRate = 0.01;     // 1% annual maintenance
const vacancyRate = 0.08;         // 8% vacancy rate
```

**Adjust these based on:**
- Your financing terms (talk to your lender)
- Local property tax rates (check county websites)
- Local insurance rates (get quotes)
- Your risk tolerance for maintenance and vacancy

### Step 6: Configure Schedule

Edit the **"Daily Schedule"** node:

```
Current: 0 9 * * * (9 AM daily)

Other options:
- Every 6 hours: 0 */6 * * *
- Twice daily: 0 9,18 * * * (9 AM and 6 PM)
- Weekdays only: 0 9 * * 1-5 (9 AM Mon-Fri)
```

---

## Testing & Deployment

### Test Run

1. Click **"Execute Workflow"** button in n8n
2. Watch the execution flow through each node
3. Check for errors:
   - Red nodes = errors (click to see details)
   - Green nodes = success
4. Review the output in the **"Save to Airtable"** node
5. Open Airtable to verify data was saved correctly

### Common Test Issues

**Error: "Invalid credentials"**
- Solution: Verify all API keys are correct and have proper permissions

**Error: "No properties found"**
- Solution: Expand search parameters (increase days, expand location, adjust price range)

**Error: "Rate limit exceeded"**
- Solution: Reduce frequency or upgrade API plan

**Error: "Airtable field not found"**
- Solution: Ensure all Airtable field names match exactly (case-sensitive)

### Activate the Workflow

1. Click **"Active"** toggle in top-right corner
2. The workflow will now run on schedule
3. Monitor executions in the **"Executions"** tab

---

## Workflow Overview

### What the Workflow Does

1. **Daily Schedule Trigger** → Runs at 9 AM daily
2. **Search Zillow FSBO** → Finds FSBO properties with price reductions
3. **Filter Valid Properties** → Removes properties without contact info
4. **Split Properties** → Processes each property individually
5. **Get Market Data** → Fetches comprehensive market statistics
6. **Analyze Market** → Calculates market trends and negotiation strategy
7. **Calculate Investment Metrics** → Computes cash flow, ROI, and offer price
8. **Filter Positive Cash Flow** → Only keeps profitable properties
9. **Generate Communication Template** → Creates personalized outreach message
10. **Save to Airtable** → Stores all data for follow-up

### Expected Output

For each profitable FSBO property, you'll get:

**Property Details:**
- Full address
- Bedrooms, bathrooms, square footage
- Current list price
- Contact information

**Market Analysis:**
- Market type (Buyer's/Seller's/Balanced)
- Key metrics (median prices, days to pending, inventory trends)
- Negotiation strategy
- Risk assessment

**Investment Metrics:**
- Initial investment required (down payment + closing costs)
- Monthly cash flow projection
- Annual cash-on-cash ROI
- Break-even timeline
- Suggested offer price

**Communication Template:**
- Personalized subject line
- Professional message tailored to market conditions
- Data-driven offer justification
- Follow-up strategy

---

## Troubleshooting

### Issue: No Properties Appearing in Airtable

**Possible Causes:**
1. No FSBO properties match your criteria
2. API credentials are incorrect
3. Airtable base/table IDs are wrong
4. All properties are negative cash flow

**Solutions:**
1. Expand search parameters (location, price range, days)
2. Verify all API keys in n8n credentials
3. Double-check Airtable IDs in the "Save to Airtable" node
4. Review investment assumptions (may be too conservative)

### Issue: Communication Templates Are Generic

**Possible Causes:**
1. OpenAI model temperature is too low
2. Not enough context being passed
3. API token limit reached

**Solutions:**
1. Adjust temperature in "Generate Communication Template" node (0.7-0.9)
2. Verify market analysis and investment metrics are populating
3. Check OpenAI usage dashboard for quota

### Issue: Market Analysis Shows Incorrect Data

**Possible Causes:**
1. Zillow API returning limited data for location
2. Market data endpoint unavailable
3. Property city/state format issues

**Solutions:**
1. Test the market data API endpoint directly in RapidAPI
2. Verify location formatting matches Zillow's expected format
3. Add error handling to fall back to default assumptions

### Issue: Offers Are Too High/Low

**Possible Causes:**
1. Market score calculation is off
2. Investment assumptions don't match your financing
3. Local market conditions differ from national averages

**Solutions:**
1. Review market analysis node logic
2. Update investment assumptions in calculator node
3. Add location-specific multipliers

### Issue: Workflow Execution Fails Randomly

**Possible Causes:**
1. API rate limits
2. Network timeouts
3. Zillow API changes

**Solutions:**
1. Add retry logic to HTTP nodes (Settings → Retry on Fail)
2. Increase timeout values
3. Check RapidAPI Zillow API documentation for changes

---

## Advanced Customization

### Add Email Automation

Add an **"Send Email"** node after "Save to Airtable":
1. Configure SMTP credentials (Gmail, SendGrid, etc.)
2. Use communication template as email body
3. Add recipient email from property contact info
4. Schedule follow-ups based on status

### Add SMS Notifications

Add a **"Twilio"** node for SMS:
1. Set up Twilio account
2. Configure credentials in n8n
3. Send SMS when high-ROI properties are found
4. Include property address and cash flow

### Multi-Market Analysis

Duplicate the workflow for multiple cities:
1. Clone the workflow
2. Change location parameter
3. Use separate Airtable tables or add "Market" field
4. Run workflows at staggered times to avoid rate limits

### Add CRM Integration

Connect to your CRM:
1. Add **"HubSpot"**, **"Salesforce"**, or **"Pipedrive"** node
2. Create deal/opportunity for each property
3. Sync status between Airtable and CRM
4. Track outreach and follow-ups

---

## Best Practices

### Data Management

- **Weekly:** Review and update property statuses in Airtable
- **Monthly:** Archive contacted/closed properties to separate table
- **Quarterly:** Review and adjust investment assumptions
- **Annually:** Update market parameters and negotiation strategies

### API Usage

- **Monitor quotas:** Check RapidAPI and OpenAI usage regularly
- **Set alerts:** Configure notifications when approaching limits
- **Rate limiting:** Don't run manually more than necessary
- **Caching:** Consider caching market data for locations you query often

### Outreach Strategy

- **Timing:** Contact within 24-48 hours of property appearing
- **Follow-up:** Use the "Follow-up Date" field to track next contact
- **Personalization:** Always review and customize templates before sending
- **Tracking:** Update status immediately after each interaction

### Financial Analysis

- **Conservative assumptions:** Better to underestimate returns
- **Local variations:** Adjust rates based on actual local costs
- **Market changes:** Update interest rates quarterly
- **Validation:** Verify calculations with a mortgage calculator

---

## Support Resources

### Documentation
- [n8n Documentation](https://docs.n8n.io/)
- [Airtable API](https://airtable.com/developers/web/api/introduction)
- [RapidAPI Zillow Docs](https://rapidapi.com/apimaker/api/zillow-com1/)
- [OpenAI API Docs](https://platform.openai.com/docs/)

### Community
- [n8n Community Forum](https://community.n8n.io/)
- [n8n Discord](https://discord.gg/n8n)

### Tutorials
- YouTube Tutorial: [Your tutorial link]
- Blog post: [Your blog link]

---

## Legal & Compliance

**IMPORTANT DISCLAIMERS:**

1. **Data Accuracy:** Zillow data may be outdated or inaccurate. Always verify property details independently.

2. **Investment Advice:** This tool provides analysis only, not financial advice. Consult with licensed professionals before making investment decisions.

3. **Fair Housing:** Ensure all outreach complies with Fair Housing laws. Do not discriminate based on protected characteristics.

4. **Do Not Call Registry:** Check phone numbers against the National Do Not Call Registry before calling.

5. **Data Privacy:** Handle personal information (addresses, phone numbers) in compliance with privacy laws (GDPR, CCPA, etc.).

6. **Terms of Service:** Ensure your use of Zillow data complies with their Terms of Service and RapidAPI's terms.

7. **Real Estate Licensing:** Depending on your jurisdiction, you may need a real estate license for certain activities. Consult with legal counsel.

---

## Changelog

**Version 1.0** (2025-10-21)
- Initial workflow release
- Market analysis engine
- Investment calculator
- AI-powered communication templates
- Airtable integration

---

## Next Steps

After completing setup:

1. ✅ Test workflow with manual execution
2. ✅ Review first batch of properties in Airtable
3. ✅ Customize communication templates
4. ✅ Activate workflow for daily runs
5. ✅ Set up follow-up tracking system
6. ✅ Begin outreach to property owners
7. ✅ Track results and refine parameters

**Good luck with your FSBO property investing!**

For questions or issues, refer to the troubleshooting section or reach out to the n8n community.
