%dw 2.0
output application/json
var xml = read(payload, 'application/xml')
var customers = xml.customers.customer default xml.customer default []
var records = if (customers is Array) customers else [customers]
var limit = (attributes.queryParams.limit default p('customer.pagination.defaultLimit')) as Number
var offset = (attributes.queryParams.offset default 0) as Number
var total = (xml.total default sizeOf(records)) as Number
var page = records[(offset to min(offset + limit - 1, sizeOf(records) - 1))] default []
---
{
  data: page map (customer) -> {
    customerId: (customer.customerId default customer.id default '') as String,
    firstName: (customer.firstName default '') as String,
    lastName: (customer.lastName default '') as String,
    email: (customer.email default '') as String,
    (phone: customer.phone as String) if (!isEmpty(customer.phone default '')),
    (dateOfBirth: customer.dateOfBirth as Date) if (!isEmpty(customer.dateOfBirth default '')),
    status: upper((customer.status default 'ACTIVE') as String),
    createdAt: (customer.createdAt as DateTime) as String {format: "uuuu-MM-dd'T'HH:mm:ssXXX"}
  },
  pagination: {
    limit: limit,
    offset: offset,
    total: total,
    hasMore: offset + sizeOf(page) < total
  }
}
