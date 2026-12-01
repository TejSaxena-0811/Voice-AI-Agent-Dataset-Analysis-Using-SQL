-- 1. Total Calls and Average Cost per AI Model
SELECT 
    llm_model,
    COUNT(*) AS total_calls,
    ROUND(AVG(cost_usd), 4) AS avg_cost,
    ROUND(SUM(cost_usd), 2) AS total_spend
FROM voice_ai_call_logs
GROUP BY llm_model
ORDER BY total_calls DESC;



-- 2. Call Volume and Average Latency by Industry
SELECT 
    industry,
    COUNT(*) AS total_calls,
    ROUND(AVG(avg_latency_ms), 0) AS avg_latency_ms,
    ROUND(AVG(call_duration_sec), 0) AS avg_duration_sec
FROM voice_ai_call_logs
GROUP BY industry
ORDER BY avg_latency_ms DESC;



-- 3. Breakdown of Call Outcomes
SELECT 
    end_reason,
    COUNT(*) AS call_count,
    ROUND(AVG(sentiment_score), 2) AS avg_sentiment
FROM voice_ai_call_logs
GROUP BY end_reason
ORDER BY call_count DESC;



-- 4. Top 5 Most Common Customer Intents
SELECT 
    intent,
    COUNT(*) AS total_calls,
    ROUND(AVG(call_duration_sec), 1) AS avg_duration_sec
FROM voice_ai_call_logs
GROUP BY intent
ORDER BY total_calls DESC
LIMIT 5;



-- 5. Fast vs. Slow Calls
SELECT 
    CASE 
        WHEN avg_latency_ms <= 1200 THEN 'Fast (<= 1200ms)'
        ELSE 'Slow (> 1200ms)'
    END AS speed_category,
    COUNT(*) AS total_calls,
    ROUND(AVG(sentiment_score), 2) AS avg_sentiment
FROM voice_ai_call_logs
GROUP BY speed_category;



-- 6. Frequent Callers
SELECT 
    user_id,
    COUNT(*) AS call_count,
    ROUND(SUM(cost_usd), 2) AS total_cost
FROM voice_ai_call_logs
GROUP BY user_id
HAVING COUNT(*) >= 8
ORDER BY call_count DESC;



-- 7. Calls Where Sentiment Score Is Missing
SELECT 
    end_reason,
    COUNT(*) AS missing_sentiment_calls,
    ROUND(AVG(call_duration_sec), 1) AS avg_duration_sec
FROM voice_ai_call_logs
WHERE sentiment_score IS NULL
GROUP BY end_reason;



-- 8. Monthly Call Volume and Spend
SELECT 
    MONTHNAME(call_timestamp) AS month_name,
    COUNT(*) AS total_calls,
    ROUND(SUM(cost_usd), 2) AS monthly_spend
FROM voice_ai_call_logs
GROUP BY MONTH(call_timestamp), MONTHNAME(call_timestamp)
ORDER BY MONTH(call_timestamp);



-- 9. Calls More Expensive Than Average
SELECT 
    call_id,
    industry,
    llm_model,
    call_duration_sec,
    cost_usd
FROM voice_ai_call_logs
WHERE cost_usd > (SELECT AVG(cost_usd) FROM voice_ai_call_logs)
ORDER BY cost_usd DESC
LIMIT 15;



-- 10. Ranking Industries by Total Spend
SELECT 
    industry,
    COUNT(*) AS total_calls,
    ROUND(SUM(cost_usd), 2) AS total_spend,
    RANK() OVER (ORDER BY SUM(cost_usd) DESC) AS spend_rank
FROM voice_ai_call_logs
GROUP BY industry;
