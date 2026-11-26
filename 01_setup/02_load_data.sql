/* Upload only fictional or explicitly approved documents. */
USE DATABASE HR_POLICIES_DB;
USE SCHEMA DEV;
USE WAREHOUSE CORTEX_DEMO_WH;
CREATE STAGE IF NOT EXISTS HR_POLICIES_DB.DEV.POLICIES_STAGE
  DIRECTORY = (ENABLE = TRUE)
  ENCRYPTION = (TYPE = 'SNOWFLAKE_SSE');
-- Run PUT in a compatible Snowflake client; replace this generic placeholder.
-- PUT 'file:///path/to/demo-policies/*.pdf' @HR_POLICIES_DB.DEV.POLICIES_STAGE AUTO_COMPRESS=FALSE;
-- Alternatively upload fictional PDFs through Snowsight.
ALTER STAGE HR_POLICIES_DB.DEV.POLICIES_STAGE REFRESH;
LIST @HR_POLICIES_DB.DEV.POLICIES_STAGE;
