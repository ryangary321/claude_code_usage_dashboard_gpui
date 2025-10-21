# Zillow FSBO Property Analyzer - n8n Workflow

Automated workflow to find, analyze, and generate personalized outreach for For Sale By Owner (FSBO) properties on Zillow with recent price reductions.

---

## Overview

This comprehensive n8n automation workflow helps real estate investors identify motivated sellers by:

- **Finding** FSBO properties with recent price reductions on Zillow
- **Analyzing** local market conditions to determine negotiation strategy
- **Calculating** detailed investment metrics (cash flow, ROI, break-even)
- **Generating** personalized AI-powered communication templates
- **Organizing** all data in Airtable for easy follow-up and tracking

---

## Key Features

### 1. Intelligent Property Search
- Targets FSBO listings with price reductions (motivated sellers)
- Filters for properties with contact information
- Customizable search parameters (location, price range, bedrooms, etc.)
- Runs automatically on schedule (default: daily at 9 AM)

### 2. Comprehensive Market Analysis
- Real-time market data for each property location
- Market type classification (Buyer's/Seller's/Balanced Market)
- Trend analysis (inventory, pricing, days to pending)
- Strategic negotiation recommendations based on market conditions
- Risk assessment and timing guidance

### 3. Detailed Investment Calculations
- Purchase and financing breakdown (down payment, closing costs, loan)
- Monthly expense projections (mortgage, taxes, insurance, maintenance, vacancy)
- Cash flow analysis (monthly and annual)
- Cash-on-cash ROI calculation
- Break-even timeline
- **Automatic filtering:** Only shows positive cash flow properties

### 4. AI-Powered Outreach
- Personalized communication templates using OpenAI GPT-4
- Market-aware messaging (aggressive in buyer's markets, value-focused in seller's)
- Data-driven offer justification
- Professional subject lines and follow-up strategies

### 5. Automated Data Management
- All data saved to Airtable for easy tracking
- Status management (Uncontacted → Contacted → Follow-up → Closed)
- Automatic follow-up date scheduling
- Full property and analysis history

---

## What You'll Get

For each profitable FSBO property, the workflow provides:

**Property Information:**
- Full address with city, state, zip
- Bedrooms, bathrooms, square footage
- Current list price and price reduction amount
- Owner contact information (phone)

**Market Intelligence:**
```
Market Analysis for Phoenix, AZ:

MARKET TYPE: Buyer's Market (Score: -4.2/10)
CYCLE POSITION: Early Buyer's Market

KEY INDICATORS:
• Median List: $425,000 | Sale: $410,000
• Sale-to-List Ratio: 96.5%
• Days to Pending: 45 days
• Inventory Trend: ↑ 3.2
• 35% selling above list, 52% below

NEGOTIATION POSITION:
Your Power: High
Negotiate aggressively. Start with 10-15% below asking...
```

**Investment Analysis:**
```
INVESTMENT ANALYSIS

Property: 3bed/2bath, 1,800 sqft
List Price: $350,000
Suggested Offer: $315,000 (10% below)

INITIAL INVESTMENT:
Down Payment (20%): $70,000
Closing Costs (3%): $10,500
Total Required: $80,500

MONTHLY ANALYSIS:
Estimated Rent: $2,100
Mortgage (P&I): $1,663
Property Tax: $583
Insurance: $146
Maintenance: $292
Vacancy Reserve: $168
Total Expenses: $2,852

CASH FLOW: $248/month
Annual: $2,976
Cash-on-Cash ROI: 3.70%
Break-even: 27.0 months
```

**Personalized Communication:**
```
Subject Line: Cash Offer for Your Property at 123 Main St

Dear Property Owner,

I noticed your beautiful 3-bedroom home at 123 Main Street...
[Personalized message based on property and market data]
[Strategic cash offer with data-driven justification]
[Clear call to action]

Best regards,
[Your name]
```

---

## Quick Start

### Prerequisites
- Airtable account (free tier works)
- n8n instance (cloud or self-hosted)
- OpenAI API key (~$5-10 for testing)
- RapidAPI Zillow access (free tier for testing)

### Setup Steps

1. **Import Workflow**
   ```
   - Download zillow-fsbo-workflow.json
   - Import into n8n (Workflows → Import from File)
   ```

2. **Configure Credentials**
   - See CREDENTIALS_TEMPLATE.md for organization
   - Add Airtable Personal Access Token
   - Add RapidAPI Zillow key
   - Add OpenAI API key

3. **Set Up Airtable**
   - Create base with required fields (see setup guide)
   - Get Base ID and Table ID
   - Configure in n8n workflow

4. **Customize Parameters**
   - Set your target location(s)
   - Adjust investment assumptions
   - Configure search filters

5. **Test & Deploy**
   - Execute workflow manually
   - Verify data in Airtable
   - Activate for scheduled runs

**Detailed instructions:** See `ZILLOW_FSBO_SETUP_GUIDE.md`

---

## Files Included

| File | Description |
|------|-------------|
| `zillow-fsbo-workflow.json` | Main n8n workflow file (import this) |
| `ZILLOW_FSBO_SETUP_GUIDE.md` | Complete step-by-step setup instructions |
| `CREDENTIALS_TEMPLATE.md` | Template for organizing API credentials |
| `ZILLOW_FSBO_README.md` | This file - overview and quick start |

---

## Workflow Architecture

```
┌─────────────────┐
│ Daily Schedule  │ (9 AM daily)
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ Search Zillow   │ (Find FSBO with price reductions)
│     FSBO        │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ Filter Valid    │ (Only properties with contact info)
│   Properties    │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ Split & Process │ (Loop through each property)
│   Properties    │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Get Market     │ (Fetch location market data)
│     Data        │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ Analyze Market  │ (Calculate trends & strategy)
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│   Calculate     │ (Cash flow, ROI, offer price)
│  Investment     │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│    Filter       │ (Only positive cash flow)
│ Positive Cash   │
│      Flow       │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│   Generate      │ (AI-powered personalized message)
│ Communication   │
│    Template     │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Save to        │ (Store all data for tracking)
│   Airtable      │
└─────────────────┘
```

---

## Cost Breakdown

### One-Time Setup
- **Airtable:** Free (Free tier sufficient)
- **n8n:** Free (Cloud free tier: 100 executions/month) or $20/month
- **Setup Time:** 30-45 minutes

### Monthly Operating Costs

**Minimal Usage (Testing):**
- RapidAPI Zillow: $0 (Free tier - 100 requests/month)
- OpenAI API: ~$2-5 (10-25 properties)
- n8n Cloud: $0 (Free tier)
- **Total: ~$2-5/month**

**Production Usage:**
- RapidAPI Zillow: $9.99 (Basic - 500 requests/month)
- OpenAI API: ~$10-20 (50-100 properties)
- n8n Cloud: $20 (Starter - 5000 executions/month)
- **Total: ~$40-50/month**

**ROI:** If you close just ONE deal, this pays for itself many times over.

---

## Use Cases

### Real Estate Investors
- Find motivated sellers (price reductions = motivation)
- Data-driven offer strategies
- Automated deal pipeline
- Focus time on negotiations, not research

### Real Estate Agents
- Identify potential listings (FSBO properties)
- Market analysis for client consultations
- Competitive market analysis (CMA) automation
- Lead generation

### Wholesalers
- Find assignable contracts
- Calculate assignment fees
- Quick market analysis
- High-volume outreach automation

---

## Customization Options

### Search Parameters
- Multiple cities/states
- Price range filters
- Property type (single-family, condo, etc.)
- Minimum bedrooms/bathrooms
- Days since price reduction

### Investment Assumptions
- Down payment percentage
- Interest rates
- Loan terms
- Operating expense ratios
- Local tax rates
- Vacancy assumptions

### Market Analysis
- Custom market score weighting
- Regional market indicators
- Seasonal adjustments
- Custom negotiation strategies

### Outreach Strategy
- Email automation
- SMS notifications
- CRM integration
- Multi-channel follow-up

---

## Best Practices

### For Best Results:
1. ✅ Run workflow daily to catch new listings first
2. ✅ Respond within 24-48 hours of property appearing
3. ✅ Customize templates before sending (don't use generic AI output)
4. ✅ Track all interactions in Airtable status field
5. ✅ Follow up 3-5 times before marking as "not interested"
6. ✅ Update investment assumptions quarterly
7. ✅ Monitor API usage to avoid overages

### Common Mistakes to Avoid:
1. ❌ Sending generic templates without personalization
2. ❌ Using outdated market assumptions
3. ❌ Ignoring negative cash flow properties (workflow filters these)
4. ❌ Not following up (most deals close after 3+ contacts)
5. ❌ Offering too low in seller's markets
6. ❌ Not verifying Zillow data independently

---

## Legal & Compliance

**IMPORTANT:**

This tool is for research and analysis only. Always:
- ✅ Comply with Fair Housing laws
- ✅ Check Do Not Call Registry before calling
- ✅ Verify data independently (Zillow may be inaccurate)
- ✅ Consult licensed professionals before investing
- ✅ Follow all local real estate regulations
- ✅ Respect privacy and data protection laws
- ✅ Check if you need a real estate license in your area

**This workflow provides analysis, not financial or legal advice.**

---

## Support & Resources

### Documentation
- **Setup Guide:** `ZILLOW_FSBO_SETUP_GUIDE.md` (detailed instructions)
- **Credentials:** `CREDENTIALS_TEMPLATE.md` (organize API keys)
- **Tutorial Video:** https://youtu.be/IqVw9CIL254?si=MKE5UY4rD0TOMLPg

### Community
- [n8n Community Forum](https://community.n8n.io/)
- [n8n Discord](https://discord.gg/n8n)

### API Documentation
- [Zillow RapidAPI](https://rapidapi.com/apimaker/api/zillow-com1/)
- [OpenAI API](https://platform.openai.com/docs/)
- [Airtable API](https://airtable.com/developers/web/api/introduction)
- [n8n Docs](https://docs.n8n.io/)

---

## Troubleshooting

### No Properties Found
- Expand location search area
- Increase days since price reduction
- Check if FSBO listings exist in your market
- Lower minimum price threshold

### API Errors
- Verify all credentials are correct
- Check API quotas and limits
- Test endpoints directly in RapidAPI
- Review n8n execution logs

### Poor Communication Templates
- Increase OpenAI temperature (0.7-0.9)
- Add more context to prompt
- Verify market analysis is populating
- Check OpenAI usage/credits

### Data Not Saving to Airtable
- Verify Base ID and Table ID
- Check field names match exactly (case-sensitive)
- Confirm Airtable token has write permissions
- Test with manual execution

**Full troubleshooting guide:** See `ZILLOW_FSBO_SETUP_GUIDE.md`

---

## Roadmap

**Future Enhancements:**
- [ ] Multi-market comparison dashboard
- [ ] Historical price tracking
- [ ] Automated email/SMS sending
- [ ] CRM integrations (HubSpot, Salesforce)
- [ ] Property image analysis
- [ ] Comparative property analysis
- [ ] Direct offer letter generation
- [ ] Contract template automation

---

## Version History

**v1.0** (2025-10-21)
- Initial release
- Core FSBO search functionality
- Market analysis engine
- Investment calculator
- AI communication templates
- Airtable integration

---

## License

This workflow is provided as-is for educational and commercial use. You are free to:
- Use for personal or commercial purposes
- Modify and customize for your needs
- Share with others (attribution appreciated)

**No warranty provided. Use at your own risk.**

---

## Contributing

Found a bug or have an improvement? Contributions welcome:
- Report issues
- Suggest features
- Share customizations
- Improve documentation

---

## Acknowledgments

Built with:
- [n8n](https://n8n.io/) - Workflow automation platform
- [Zillow API](https://www.zillow.com/) via [RapidAPI](https://rapidapi.com/)
- [OpenAI GPT-4](https://openai.com/) - AI communication generation
- [Airtable](https://airtable.com/) - Data organization

---

## Get Started Now

1. Download `zillow-fsbo-workflow.json`
2. Read `ZILLOW_FSBO_SETUP_GUIDE.md`
3. Set up credentials using `CREDENTIALS_TEMPLATE.md`
4. Import workflow into n8n
5. Test with your first market
6. Start finding motivated sellers!

**Questions?** Review the setup guide or reach out to the n8n community.

**Good luck with your FSBO investing!** 🏡💰
