# Snowflake Cortex HR Policy Agent

A portfolio-ready, **document-grounded HR policy assistant** using Snowflake Cortex document parsing, Cortex Search, and Cortex Agents. This repository contains SQL workflows, instructions, and **fictional example policy content**. It does not include any employer policy documents, actual policy answers, credentials, or personal file paths.

## Architecture

Explore the project workflow below. **Click any component** to open its implementation or setup documentation.

```mermaid
flowchart TB
    subgraph INPUT["01 · DOCUMENT INGESTION"]
      direction LR
      PDF["📄 Fictional HR Policy PDFs"] --> STAGE["☁️ Snowflake Internal Stage"]
    end
    subgraph PROCESS["02 · DOCUMENT PROCESSING"]
      direction LR
      PARSE["🔍 AI_PARSE_DOCUMENT"] --> RAW[("RAW_TEXT")]
      RAW --> SPLIT["✂️ Markdown Header Chunking"] --> CHUNKS[("DOC_CHUNKS")]
    end
    subgraph RETRIEVE["03 · KNOWLEDGE RETRIEVAL"]
      SEARCH["🔎 Cortex Search Service"]
    end
    subgraph ANSWER["04 · GROUNDED Q&A"]
      direction LR
      QUESTION["💬 User Question"] --> AGENT["🤖 Cortex Agent"]
      AGENT --> RESPONSE["✅ Source-grounded Answer"]
    end
    STAGE --> PARSE
    CHUNKS --> SEARCH
    AGENT -->|retrieve relevant policy chunks| SEARCH
    SEARCH -->|return relevant chunks| AGENT
    classDef ingest fill:#e0f2fe,stroke:#0284c7,color:#0c4a6e,stroke-width:1.5px;
    classDef process fill:#ede9fe,stroke:#7c3aed,color:#4c1d95,stroke-width:1.5px;
    classDef retrieve fill:#dcfce7,stroke:#16a34a,color:#14532d,stroke-width:1.5px;
    classDef answer fill:#fef3c7,stroke:#d97706,color:#78350f,stroke-width:1.5px;
    class PDF,STAGE ingest;
    class PARSE,RAW,SPLIT,CHUNKS process;
    class SEARCH retrieve;
    class QUESTION,AGENT,RESPONSE answer;
    click PDF "sample_data/README.md" "View fictional sample policy instructions"
    click STAGE "01_setup/02_load_data.sql" "Open stage and loading SQL"
    click PARSE "02_document_processing/01_parsing_and_chunking.sql" "Open parsing SQL"
    click RAW "02_document_processing/01_parsing_and_chunking.sql" "Open raw text SQL"
    click SPLIT "02_document_processing/01_parsing_and_chunking.sql" "Open chunking SQL"
    click CHUNKS "02_document_processing/01_parsing_and_chunking.sql" "Open chunk table SQL"
    click SEARCH "03_cortex_search/01_create_search_service.sql" "Open Cortex Search SQL"
    click AGENT "04_cortex_agent/01_create_hr_policy_agent.sql" "Open agent SQL"
    click RESPONSE "docs/setup-guide.md" "Open setup and validation guide"
```

**How to read it:** PDFs are uploaded to a stage, parsed and chunked, indexed by Cortex Search, and retrieved by the agent when answering questions. The diagram uses clickable Mermaid nodes where supported by the Markdown renderer.

## Repository map

| Folder | Purpose |
|---|---|
| `01_setup/` | Database, schema, warehouse, monitor, stage and upload example |
| `02_document_processing/` | Parse PDFs and split text into searchable chunks |
| `03_cortex_search/` | Search service and RAG experiments |
| `04_cortex_agent/` | Agent specification and tests |
| `05_cost_monitoring/` | Illustrative cost-monitoring SQL |
| `sample_data/` | Fictional sample policy markdown; convert to PDF locally |
| `docs/` | Setup, privacy and architecture documentation |
| `cleanup/` | Optional teardown |

## Quick start

1. Use a Snowflake account with appropriate permissions and Cortex availability. Review SQL before running, especially `ACCOUNTADMIN` and object replacement statements.
2. Execute `01_setup/01_environment_setup.sql`.
3. Convert the **fictional** sample markdown policies under `sample_data/` into PDF files, or prepare your own authorized non-sensitive PDFs. Do not upload confidential employer documents for this public demo.
4. Execute `01_setup/02_load_data.sql`, replacing the placeholder local file path with your own path in a supported Snowflake client, or upload through Snowsight. Confirm stage directory listing.
5. Execute `02_document_processing/01_parsing_and_chunking.sql`.
6. Execute `03_cortex_search/01_create_search_service.sql`.
7. Execute `04_cortex_agent/01_create_hr_policy_agent.sql` and try the test questions.
8. Optionally inspect `05_cost_monitoring/01_credit_cost_monitoring.sql` and run `cleanup/cleanup.sql` only if you want to delete the demo resources.

See [setup guide](docs/setup-guide.md) and [privacy checklist](docs/privacy-checklist.md).

## Example questions

- What does the sample leave policy say about requesting time off?
- How does the fictional travel policy describe reimbursement?
- Is remote work covered by the available demo documents?

The agent should answer from the loaded PDFs, cite source document names, and decline to invent missing policies. The example markdown is intentionally fictional, not HR advice.

## Cost and permissions

Compute, Cortex functions, search refreshes, and agent operations may incur charges. The included monitoring SQL uses a **placeholder USD-per-credit estimate**, not an actual account rate. A warehouse resource monitor does not necessarily cap all Cortex or serverless costs. Use a least-privilege role for real deployments; the setup uses an administrator role only as a demonstration convenience.

## Privacy and publication

- No original HR policy PDFs, parsed output, search results, screenshots containing policy text, personal paths, credentials, account identifiers, or internal URLs are included.
- The `.gitignore` excludes PDFs, exports, and common secrets by default.
- Review every future commit and Git history before publishing. A `.gitignore` cannot remove secrets already committed.
- This is a **demo**, not an official HR system or authoritative policy source.

## Acknowledgements

Inspired by [deept-agl/Teams_chat_agent_HR_cortex_search](https://github.com/deept-agl/Teams_chat_agent_HR_cortex_search), including its Snowflake Cortex HR assistant use case and general processing workflow. This repository adapts and reorganizes the implementation for a Snowflake-only demo. If reusing substantial original code, verify and comply with the upstream repository's license and attribution requirements before public release. No upstream license is asserted here.

## License

**No license granted by this repository at present.** Before adding an open-source license, verify that you have the right to publish and license all included code, including any adapted material from the acknowledged reference.
