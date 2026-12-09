-- Tests (change the values to ones that exist in your data)
SELECT get_avg_claim_amount('Medical') AS avg_medical FROM DUAL;
SELECT get_avg_claim_amount('xyz')     AS avg_no_rows FROM DUAL;   
SELECT get_total_claims_amount(1)      AS total_client_1 FROM DUAL;
SELECT get_total_claims_amount(999)    AS total_no_rows  FROM DUAL; 
SELECT get_policy_max_claims()         AS top_policy FROM DUAL;
