CREATE TABLE clients (
	client_ID  SERIAL PRIMARY KEY,
	client_name TEXT NOT NULL,
	industry TEXT NOT NULL,
	confidentiality BOOLEAN DEFAULT FALSE NOT NULL
);

CREATE TABLE partners (
	partner_ID SERIAL PRIMARY KEY,
	partner_name TEXT NOT NULL,
	practice_area TEXT NOT NULL,
	office TEXT NOT NULL
);

CREATE TABLE matters (
	matters_ID SERIAL PRIMARY KEY,
	client_ID INTEGER NOT NULL REFERENCES clients(client_ID),
	partner_ID INTEGER NOT NULL REFERENCES partners(partner_ID),
	matter_title TEXT NOT NULL,
	practice_area TEXT NOT NULL,
	deal_value NUMERIC (15, 2),
	close_date DATE,
	confidentiality BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE pitches (
	pitch_id SERIAL PRIMARY KEY,
	client_ID INTEGER NOT NULL REFERENCES clients(client_ID),
	partner_ID INTEGER NOT NULL REFERENCES partners(partner_ID),
	pitch_date DATE,
	fee_quotation NUMERIC (15, 2),
	outcome TEXT NOT NULL DEFAULT 'Pending',
	confidentiality BOOLEAN NOT NULL DEFAULT FALSE
);
