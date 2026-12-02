
# Site

## Structure

`Site`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `id` | `Integer` | Optional | - |
| `name` | `String` | Optional | - |
| `subdomain` | `String` | Optional | - |
| `currency` | `String` | Optional | - |
| `seller_id` | `Integer` | Optional | - |
| `non_primary_currencies` | `Array[String]` | Optional | - |
| `relationship_invoicing_enabled` | `TrueClass \| FalseClass` | Optional | - |
| `schedule_subscription_cancellation_enabled` | `TrueClass \| FalseClass` | Optional | - |
| `customer_hierarchy_enabled` | `TrueClass \| FalseClass` | Optional | - |
| `whopays_enabled` | `TrueClass \| FalseClass` | Optional | - |
| `whopays_default_payer` | `String` | Optional | - |
| `allocation_settings` | [`AllocationSettings`](../../doc/models/allocation-settings.md) | Optional | - |
| `default_payment_collection_method` | `String` | Optional | - |
| `organization_address` | [`OrganizationAddress`](../../doc/models/organization-address.md) | Optional | - |
| `tax_configuration` | [`TaxConfiguration`](../../doc/models/tax-configuration.md) | Optional | - |
| `net_terms` | [`NetTerms`](../../doc/models/net-terms.md) | Optional | - |
| `multi_frequency_enabled` | `TrueClass \| FalseClass` | Optional | Whether the site has the multi-frequency billing feature enabled. Only present when relationship invoicing is active. |
| `auto_renewals_enabled` | `TrueClass \| FalseClass` | Optional | Whether the auto-renewals feature is enabled for this site. |
| `list_pricing_enabled` | `TrueClass \| FalseClass` | Optional | Indicates whether the site has list vs sales pricing enabled. |
| `planless_subscriptions_enabled` | `TrueClass \| FalseClass` | Optional | Indicates whether the site allows subscriptions without a plan. |
| `portal_enabled` | `TrueClass \| FalseClass` | Optional | Whether the Billing Portal is enabled for this site. |
| `test` | `TrueClass \| FalseClass` | Optional | - |
| `entitlements_enabled` | `TrueClass \| FalseClass` | Optional | Whether Entitlements is enabled for this site. |
| `wallets_enabled` | `TrueClass \| FalseClass` | Optional | Whether Wallets is enabled for this site. |
| `accepted_payment_types` | `Array[String]` | Optional | Payment types accepted by this site, such as `credit_card` or `bank_account`. The array is empty if no supported payment type is available. |

## Example

```ruby
site = Site.new(
  id: 64,
  name: 'name4',
  subdomain: 'subdomain0',
  currency: 'currency4',
  seller_id: 228
)
```

