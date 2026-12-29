CREATE VIEW vw_Safe_Pitch_Credentials AS
	SELECT m.matter_title, m.practice_area, m.close_date, p.partner_name, p.office,
	CASE
		WHEN c.confidentiality = TRUE OR m.confidentiality = TRUE THEN 'Confidential Client'
		ELSE c.client_name END AS client_name,
	CASE
		WHEN c.confidentiality = TRUE OR m.confidentiality = TRUE THEN NULL
		ELSE m.deal_value END as deal_value
	FROM matters AS m
	INNER JOIN clients as c
	ON m.client_ID = c.client_ID
	INNER JOIN partners AS p
	ON m.partner_ID = p.partner_ID;
