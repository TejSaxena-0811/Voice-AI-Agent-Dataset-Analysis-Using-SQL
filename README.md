# Voice AI Call Logs SQL Analysis

## Overview
This project analyzes conversation and performance logs from a Voice AI platform using MySQL. The dataset contains 2,400 call records across 7 industries and 4 large language models over a 90-day period, focusing on response latency, call outcomes, customer sentiment, and operational spend.

## Dataset Schema
The analysis runs on a single table named `voice_ai_call_logs` (`voice_ai_call_logs.csv`) with 2,400 rows and 11 columns:

| Column | Data Type | Description |
| :--- | :--- | :--- |
| `call_id` | VARCHAR(12) | Unique identifier for each voice call |
| `call_timestamp` | DATETIME | Start date and time of the call |
| `industry` | VARCHAR(30) | Business sector of the client |
| `llm_model` | VARCHAR(30) | Underlying AI language model powering the agent |
| `user_id` | VARCHAR(12) | Unique identifier for the caller |
| `intent` | VARCHAR(40) | Primary reason for the call detected by the agent |
| `call_duration_sec` | INT | Total call length in seconds |
| `avg_latency_ms` | INT | Average voice-to-voice response delay in milliseconds |
| `end_reason` | VARCHAR(30) | Final outcome (`Completed`, `User_Hangup`, `Transferred_To_Human`, `System_Error`) |
| `sentiment_score` | DECIMAL(4,2) | Post-call customer sentiment score from -1.00 to 1.00 (`NULL` on ultra-short drops) |
| `cost_usd` | DECIMAL(8,4) | Total compute and voice synthesis cost in USD |

## Key Analysis Areas
1. Model Performance and Spend: Compare call volume, average cost, and total spend across `gpt-4o`, `gpt-4o-mini`, `claude-3-5-haiku`, and `gemini-2.0-flash`.
2. Latency Impact: Evaluate how response delays over 1,200ms affect customer sentiment scores.
3. Call Outcomes and Missing Data: Audit completion rates, human escalations, and `NULL` sentiment records caused by short dropped calls.
4. User and Intent Trends: Identify top customer intents, frequent repeat callers, and monthly call volume growth.
5. Industry Spend Ranking: Rank industry verticals by total AI inference cost using SQL window functions.

## How to Run
1. Create the `voice_ai_call_logs` table in MySQL using the schema above.
2. Import `voice_ai_call_logs.csv` via MySQL Workbench Table Data Import Wizard or `LOAD DATA INFILE`.
3. Execute the queries in the `.sql` script sequentially to generate the analytical outputs.
