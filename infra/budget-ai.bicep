targetScope = 'resourceGroup'

@description('Email address for the budget alert.')
param contactEmail string

@description('Monthly budget in the subscription currency.')
@minValue(1)
param amount int = 250

@description('First day of the current month in YYYY-MM-DD format.')
param startDate string

resource budget 'Microsoft.Consumption/budgets@2024-08-01' = {
  name: 'budget-ai-monthly'
  properties: {
    category: 'Cost'
    amount: amount
    timeGrain: 'Monthly'
    timePeriod: {
      startDate: startDate
    }
    notifications: {
      actualCost80: {
        enabled: true
        operator: 'GreaterThanOrEqualTo'
        threshold: 80
        thresholdType: 'Actual'
        contactEmails: [contactEmail]
      }
    }
  }
}