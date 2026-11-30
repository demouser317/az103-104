# Customer System API

Mule 4 system API scaffold for Anypoint Studio 7.20 and Mule Runtime 4.8.3. It exposes the RAML contract at `customer-sys-api.raml` and retrieves customer records from an external XML HTTP service, transforming them to the contract's JSON models.

## Project layout

- `src/main/mule/global.xml` — HTTP listener/request configurations and environment property loading.
- `src/main/mule/globalerrorhandler.xml` — shared API error mapping.
- `src/main/mule/common.xml` — reusable correlation-ID setup.
- `src/main/mule/customer-sys-api.xml` — collection and customer-by-ID endpoints and backend calls.
- `src/main/resources/dw/` — external DataWeave mappings for XML-to-JSON.
- `src/main/resources/config/{dev,test,prod}.yaml` — environment-specific endpoint settings.
- `src/test/munit/` and `src/test/resources/test-data/` — MUnit suite and XML fixtures.

## Configure and run

Set `customer.backend.host`, `customer.backend.port`, and `customer.backend.protocol` in the selected environment YAML to match the external XML service. The expected backend shapes are `<customer>...</customer>` for an individual result and `<customers total="N"><customer>...</customer></customers>` for a collection. Update the external DataWeave scripts if the actual XML schema, namespaces, or date formats differ. Do not commit credentials; use secure properties or the deployment platform's secret manager if the backend requires authentication.

Run with Java 17 and Maven configured for MuleSoft's Anypoint Exchange repositories:

```bash
mvn clean test -Dmule.env=dev
mvn clean verify -Dmule.env=test
```

The POM sets an 85% MUnit application-coverage gate. Coverage is enforced when the suite runs; it has not been measured in this repository environment. The environment hostnames are examples and must be replaced for deployment.

Endpoints: `GET /customers` and `GET /customers/{customerId}`. The backend receives list pagination and filter query parameters.
