SELECT 
	practice_area,
	COUNT(*) AS total_deal,
	SUM(deal_value) AS total_disclosed_deal_value
FROM vw_Safe_Pitch_Credentials
GROUP BY practice_area;

SELECT
	outcome,
	COUNT(*) AS number_of_pitches,
	SUM(fee_quotation) AS total_quoted_fees
FROM pitches
GROUP BY outcome;

