-- Run as: USER1

CREATE OR REPLACE VIEW V_Claims_DETAILS AS
SELECT c.ClaimID,
       cl.Name      AS ClientName,
       p.Type       AS PolicyType,
       p.Category,
       c.ClaimDate,
       c.Amount,
       c.Status
  FROM Claims   c
  JOIN Clients  cl ON cl.ClientID = c.ClientID
  JOIN Policies p  ON p.PolicyID  = c.PolicyID;

CREATE OR REPLACE VIEW V_Claims_SUMMARY AS
SELECT p.Category,
       COUNT(c.ClaimID)         AS NumberOfClaims,
       NVL(SUM(c.Amount), 0)    AS TotalAmount
  FROM Policies p
  LEFT JOIN Claims c ON c.PolicyID = p.PolicyID
 GROUP BY p.Category;

GRANT SELECT ON V_Claims_DETAILS TO USER2;
GRANT SELECT ON V_Claims_SUMMARY TO USER2;
