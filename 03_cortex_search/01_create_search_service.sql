/* Semantic search over fictional policy chunks. */
USE DATABASE HR_POLICIES_DB;
USE SCHEMA DEV;
USE WAREHOUSE CORTEX_DEMO_WH;
CREATE OR REPLACE CORTEX SEARCH SERVICE HR_POLICIES_DB.DEV.POLICY_SEARCH
  ON CHUNK
  ATTRIBUTES LANGUAGE, RELATIVE_PATH
  WAREHOUSE = CORTEX_DEMO_WH
  TARGET_LAG = '1 hour'
AS SELECT CHUNK, RELATIVE_PATH, FILE_URL, LANGUAGE
   FROM HR_POLICIES_DB.DEV.DOC_CHUNKS;

-- Demo query only: do not commit returned document content.
SELECT SNOWFLAKE.CORTEX.SEARCH_PREVIEW(
  'HR_POLICIES_DB.DEV.POLICY_SEARCH',
  '{"query":"How do I request sample leave?","columns":["chunk","relative_path"],"limit":3}'
) AS SEARCH_RESULTS;

-- Optional standalone RAG example, using the retrieved demo text.
WITH RESULTS AS (
 SELECT PARSE_JSON(SNOWFLAKE.CORTEX.SEARCH_PREVIEW(
  'HR_POLICIES_DB.DEV.POLICY_SEARCH',
  '{"query":"How do I request sample leave?","columns":["chunk","relative_path"],"limit":3}'
 )) AS R
), CONTEXT AS (
 SELECT LISTAGG('[Source: ' || f.value:relative_path::STRING || '] ' || f.value:chunk::STRING, ' | ') AS TXT
 FROM RESULTS, LATERAL FLATTEN(INPUT => R:results) f
)
SELECT SNOWFLAKE.CORTEX.AI_COMPLETE(
 'openai-gpt-5-mini',
 'Answer only using these fictional demo sources. Cite document names. If absent, say so. SOURCES: ' ||
 COALESCE(TXT, 'No results') || '\nQUESTION: How do I request sample leave?'
) AS RAG_ANSWER FROM CONTEXT;
