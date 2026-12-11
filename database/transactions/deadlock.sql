-- Run as: USER1 (Session A)
UPDATE Claims
   SET Amount = 4300
 WHERE ClaimID = 2;

-- Run as: USER2 (Session B)
UPDATE USER1.Policies
   SET Premium = 850
 WHERE PolicyID = 2;

-- Run as: USER1 (Session A)
UPDATE Policies
   SET Premium = 900
 WHERE PolicyID = 2;

-- Run as: USER2 (Session B)
UPDATE USER1.Claims
   SET Amount = 4400
 WHERE ClaimID = 2;

-- Run as: USER1 (Session A)
ROLLBACK;

-- Run as: USER2 (Session B)
ROLLBACK;

-- Run as: USER1
SELECT ClaimID, Amount FROM Claims WHERE ClaimID = 2;
SELECT PolicyID, Premium FROM Policies WHERE PolicyID = 2;
