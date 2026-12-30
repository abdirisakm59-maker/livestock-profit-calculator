# Product Audit — based on the supplied HTML source

## Features observed

- Three-step flow: livestock purchase, operating expenses, and sales.
- Animal categories: camel, cattle, goats, sheep, poultry, and other.
- Purchase and sale prices can be entered per animal or as a total.
- Operating expense fields: feed, veterinary, transport, labor, and other.
- Currency choices: USD, SOS, KES, ETB.
- Results include net profit/loss, revenue, total costs, profit margin, ROI, profit per animal sold, break-even price per sold animal, and remaining animals.
- Copy-report and reset actions.

## Calculation logic observed

- Purchase investment = quantity × unit purchase price, or entered total purchase amount.
- Revenue = quantity sold × unit sale price, or entered total sales amount.
- Operating expenses = sum of feed, veterinary, transport, labor, and other expenses.
- Current total cost = full purchase investment + all operating expenses.
- Current net profit = revenue − current total cost.
- Margin = net profit ÷ revenue.
- ROI = net profit ÷ current total cost.
- Break-even figure = current total cost ÷ quantity sold.

## Risks / limitations

1. **Unsold inventory accounting:** the full purchase cost is charged against current sales even when some animals remain unsold. The app also displays the number remaining but does not assign a value/cost to that inventory.
2. **Break-even label:** the current formula returns a price per animal sold, not the number of animals required to break even.
3. **Currency:** changing the currency selection does not perform exchange-rate conversion.
4. **No transaction persistence:** the supplied HTML does not store transaction history in Supabase or another backend.
5. **No authentication:** no account or role system is present in the supplied file.
6. **No demonstrated backend integration:** no Supabase client/API calls are present in the supplied HTML.
7. **PWA scope:** this starter adds a basic manifest and service worker, but device installation and offline behavior still need testing on real Android devices and hosting.
8. **Validation:** business rules need testing for zero sales, partial sales, total-price mode, decimal quantities, empty values, and unusually large values.

## Illustrative arithmetic check

The source defaults imply:
- 100 animals × USD 150 = USD 15,000 purchase investment.
- Operating expenses = USD 1,000.
- 100 animals × USD 180 = USD 18,000 sales revenue.
- Current formula reports USD 2,000 net profit.

This confirms arithmetic under the current formula only. It is not validation of the accounting model or a real customer outcome.

## Next product decision

Before adding dashboards or AI features, validate the accounting model with livestock traders. Agree on how to treat unsold stock, mortality, weight/quality changes, fees, credit sales, transport, and shared costs.
