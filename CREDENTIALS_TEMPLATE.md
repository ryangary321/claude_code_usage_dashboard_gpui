# API Credentials Template

Use this template to organize your API credentials before configuring the n8n workflow.

---

## Airtable Configuration

### Personal Access Token
```
Token Name: n8n FSBO Workflow
Access Token: [paste your token here - starts with pat...]
```

### Base and Table IDs
```
Base ID: [starts with app... - found in URL]
Table ID: [starts with tbl... - found in URL]
Base URL: https://airtable.com/[your-base-id]/[your-table-id]
```

**Scopes Required:**
- ✅ data.records:read
- ✅ data.records:write
- ✅ schema.bases:read

---

## RapidAPI - Zillow

### API Key
```
API Name: Zillow.com API
X-RapidAPI-Key: [paste your key here]
X-RapidAPI-Host: zillow-com1.p.rapidapi.com
```

### Plan Details
```
Current Plan: [Free/Basic/Pro/Ultra]
Monthly Requests: [100/500/10000/unlimited]
Cost: $[amount]/month
```

### Endpoints Used
- ✅ propertyExtendedSearch
- ✅ regionStats

---

## OpenAI API

### API Key
```
Organization: [your org name]
API Key: [starts with sk-...]
```

### Usage Settings
```
Model: gpt-4-turbo-preview
Max Tokens per Request: 1500
Temperature: 0.7
Estimated Cost per Property: $0.10-0.20
Monthly Budget Alert: $[amount]
```

### Account Settings
```
Usage Limits: $[amount]/month
Low Balance Alert: $[amount]
Current Balance: $[amount]
```

---

## n8n Instance

### Cloud (if using n8n.cloud)
```
Instance URL: https://[your-subdomain].app.n8n.cloud
Account Email: [your email]
Plan: [Free/Starter/Pro]
Monthly Executions: [100/5000/unlimited]
```

### Self-Hosted (if using Docker)
```
Local URL: http://localhost:5678
Docker Container: n8n
Data Volume: ~/.n8n
Version: [n8n version]
```

---

## Workflow Configuration

### Target Market Settings
```
Primary Location: [City, State]
Secondary Locations: [list additional cities]
```

### Search Parameters
```
Min Price: $[amount]
Max Price: $[amount]
Min Bedrooms: [number]
Min Bathrooms: [number]
Max Days Since Price Reduction: [14 days default]
```

### Investment Assumptions
```
Down Payment: [20% default]
Interest Rate: [7% default]
Loan Term: [30 years default]
Property Tax Rate: [2% annual default]
Insurance Rate: [0.5% annual default]
Maintenance Reserve: [1% annual default]
Vacancy Rate: [8% default]
```

### Offer Strategy
```
Buyer's Market Discount: [15% default]
Balanced Market Discount: [10% default]
Seller's Market Discount: [5% default]
```

---

## Testing Checklist

Before activating the workflow, verify:

- [ ] All API keys are valid and active
- [ ] Airtable base and table IDs are correct
- [ ] Airtable fields match exactly (case-sensitive)
- [ ] RapidAPI subscription has available requests
- [ ] OpenAI account has sufficient credits
- [ ] Test execution completes successfully
- [ ] Sample property appears in Airtable
- [ ] Communication template is generated
- [ ] Market analysis is populated
- [ ] Investment metrics are calculated
- [ ] Cash flow is positive for test property

---

## Security Best Practices

### Credential Management
- ✅ Never commit credentials to version control
- ✅ Use environment variables for sensitive data
- ✅ Rotate API keys quarterly
- ✅ Set up usage alerts for all APIs
- ✅ Use separate keys for production vs. testing

### Access Control
- ✅ Limit Airtable token scope to minimum required
- ✅ Don't share API keys via email or chat
- ✅ Use 2FA on all accounts
- ✅ Review API usage logs regularly
- ✅ Revoke unused tokens immediately

### Data Privacy
- ✅ Handle personal data (phone numbers, addresses) securely
- ✅ Comply with Do Not Call regulations
- ✅ Follow Fair Housing laws
- ✅ Respect property owner privacy
- ✅ Store data in compliance with local regulations

---

## Troubleshooting Quick Reference

### If workflow fails:
1. Check execution logs in n8n
2. Verify all credentials are valid
3. Test each API endpoint individually
4. Review error messages carefully
5. Check API quotas and limits

### If no properties found:
1. Expand search parameters
2. Try different locations
3. Increase days since price reduction
4. Check if FSBO listings exist in target market
5. Test Zillow API directly in RapidAPI

### If communication templates are poor:
1. Increase OpenAI temperature (0.7-0.9)
2. Verify market analysis data is populating
3. Check OpenAI API usage/quotas
4. Review prompt in "Generate Communication Template" node
5. Adjust max tokens if responses are cut off

---

## Contact Information

**Workflow Creator:** [Your name/business]
**Support Email:** [Your email]
**Tutorial Video:** [YouTube link]
**GitHub Repository:** [If applicable]

---

## Notes

[Add any custom notes, modifications, or reminders here]

---

**Last Updated:** 2025-10-21
**Workflow Version:** 1.0
