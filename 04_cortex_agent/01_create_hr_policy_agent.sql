/* Agent limited to fictional demo documents; no employer policy claims. */
USE DATABASE HR_POLICIES_DB;
USE SCHEMA DEV;
USE WAREHOUSE CORTEX_DEMO_WH;
CREATE OR REPLACE AGENT HR_POLICIES_DB.DEV.HR_POLICY_AGENT
FROM SPECIFICATION $$
models:
  orchestration: auto
instructions:
  orchestration: >
    You are a demonstration HR policy assistant. Always use POLICY_SEARCH.
    Answer only using retrieved fictional sample documents. Do not infer
    missing policy details. If information is absent, say that the available
    sample documents do not cover it. Do not represent the demo as official HR advice.
  response: >
    Be clear and concise. Cite the relevant sample document name in each answer.
    Include conditions, timelines and exceptions only when explicitly supported.
tools:
  - tool_spec:
      type: cortex_search
      name: POLICY_SEARCH
      description: Searches fictional HR policy sample documents.
tool_resources:
  POLICY_SEARCH:
    name: HR_POLICIES_DB.DEV.POLICY_SEARCH
    max_results: 5
$$;
SHOW AGENTS IN SCHEMA HR_POLICIES_DB.DEV;

-- Example supported question (fictional policies only).
WITH RESP AS (
 SELECT TRY_PARSE_JSON(SNOWFLAKE.CORTEX.DATA_AGENT_RUN(
  'HR_POLICIES_DB.DEV.HR_POLICY_AGENT',
  $${"messages":[{"role":"user","content":[{"type":"text","text":"How do I request sample leave?"}]}]}$$,
  TRUE)) AS R
)
SELECT f.value:text::STRING AS ANSWER
FROM RESP, LATERAL FLATTEN(INPUT => R:content) f
WHERE f.value:type = 'text';

-- Out-of-scope test: should not invent a policy.
WITH RESP AS (
 SELECT TRY_PARSE_JSON(SNOWFLAKE.CORTEX.DATA_AGENT_RUN(
  'HR_POLICIES_DB.DEV.HR_POLICY_AGENT',
  $${"messages":[{"role":"user","content":[{"type":"text","text":"What is the remote work policy?"}]}]}$$,
  TRUE)) AS R
)
SELECT f.value:text::STRING AS ANSWER
FROM RESP, LATERAL FLATTEN(INPUT => R:content) f
WHERE f.value:type = 'text';
