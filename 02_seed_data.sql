INSERT INTO clients (client_name, industry, confidentiality)
VALUES 
	('SNB', 'Banking', TRUE),
	('Happy Trails', 'Logistics', FALSE),
	('Gun Runners', 'Manufacturing', FALSE);

INSERT INTO partners (partner_name, practice_area, office)
VALUES
	('KC', 'M&A', 'Hong Kong'),
	('Abe', 'Litigation', 'London');

INSERT INTO matters (client_ID, partner_ID, matter_title, practice_area, deal_value, close_date, confidentiality)
VALUES
	(1, 1, 'Banking 101', 'M&A', 1000000, '2026-12-29', FALSE),
	(2, 1, 'Logistic 101', 'M&A', 1000000, '2026-12-29', FALSE),
	(3, 2, 'Manufacturing 101', 'Litigation', 500000, '2026-12-30', TRUE);

INSERT INTO pitches (client_ID, partner_ID, pitch_date, fee_quotation, outcome, confidentiality)
VALUES
	(1, 1, '2026-11-16', 100000, 'Won', TRUE),
	(2, 1, '2026-11-17', 100000, 'Pending', FALSE),
	(3, 2, '2026-11-17', 250000, 'Lost', TRUE);
