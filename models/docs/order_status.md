{% docs order_status %}
The status of the order, decoded from the shop status code (`STATUS_CD`).

| status    | code | meaning                                             |
|-----------|------|-----------------------------------------------------|
| placed    | P    | The order has been received but not shipped yet     |
| shipped   | S    | The order has left the warehouse                    |
| delivered | D    | The customer has received the order                 |
| cancelled | X    | The order was cancelled                             |

Only the most recent orders can still be `placed` or `shipped`.
{% enddocs %}