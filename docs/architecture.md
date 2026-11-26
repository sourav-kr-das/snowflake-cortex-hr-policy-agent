# Architecture and data flow

```mermaid
flowchart TD
  A[Fictional PDF documents] --> B[Snowflake internal stage]
  B --> C[AI_PARSE_DOCUMENT]
  C --> D[RAW_TEXT]
  D --> E[SPLIT_TEXT_MARKDOWN_HEADER]
  E --> F[DOC_CHUNKS]
  F --> G[Cortex Search]
  G --> H[Cortex Agent]
  H --> I[Grounded response with document citation]
```

The agent uses the search service to retrieve chunks from the staged sample PDFs. This repository has no Teams, Entra ID or OAuth implementation.
