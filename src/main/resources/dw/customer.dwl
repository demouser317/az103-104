%dw 2.0
output application/json
var xml = read(payload, 'application/xml')
var customer = xml.customer default xml
---
{
  customerId: (customer.customerId default customer.id default '') as String,
  firstName: (customer.firstName default '') as String,
  lastName: (customer.lastName default '') as String,
  email: (customer.email default '') as String,
  (phone: customer.phone as String) if (!isEmpty(customer.phone default '')),
  (dateOfBirth: customer.dateOfBirth as Date) if (!isEmpty(customer.dateOfBirth default '')),
  status: upper((customer.status default 'ACTIVE') as String),
  createdAt: (customer.createdAt as DateTime) as String {format: "uuuu-MM-dd'T'HH:mm:ssXXX"}
}
