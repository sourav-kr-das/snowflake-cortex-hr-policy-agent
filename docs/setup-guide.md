# Setup guide

## Execution order

1. `01_setup/01_environment_setup.sql`: creates database/schema/warehouse/resource monitor.
2. `01_setup/02_load_data.sql`: creates stage; upload locally generated fictional PDFs via Snowsight or supported client and refresh stage directory.
3. `02_document_processing/01_parsing_and_chunking.sql`: extracts text and creates chunks.
4. `03_cortex_search/01_create_search_service.sql`: builds search service and demonstrates a retrieval-grounded answer.
5. `04_cortex_agent/01_create_hr_policy_agent.sql`: creates and tests agent.
6. `05_cost_monitoring/01_credit_cost_monitoring.sql`: optional monitoring.

## Prerequisites

- A Snowflake account with supported Cortex functions, Cortex Search and Cortex Agents enabled in your region/account.
- Privileges to create resources and use the selected models.
- PDFs made from fictional sample markdown files (or other explicitly authorized public/demo documents).

## Verification

- Confirm stage `LIST` shows only fictional PDFs.
- Confirm `RAW_TEXT` and `DOC_CHUNKS` have rows.
- Confirm Cortex Search returns source names and sample text.
- Confirm agent cites demo sources and declines questions outside the demo knowledge base.

## Operational notes

- `CREATE OR REPLACE` in processing/search/agent scripts overwrites demo objects; do not use against production data.
- Running these commands can incur costs. Monitor both warehouse and Cortex/serverless usage.
- Model and feature availability can vary by account and region; adjust to supported options as needed.
- `PUT` is a client-side command, not a general SQL worksheet upload operation. Use Snowsight as an alternative.
