
# Event Based Billing Segment Exception

## Structure

`EventBasedBillingSegmentException`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `errors` | [`EventBasedBillingSegmentErrorDetails`](../../doc/models/event-based-billing-segment-error-details.md) | Required | - |

## Example

```ruby
begin
  # make the API call
rescue EventBasedBillingSegmentException => e
  puts "Caught EventBasedBillingSegmentException: #{e.message}"
end
```

