-- Run as: USER1 connection

-- ---------------- Policies ----------------
INSERT INTO Policies (PolicyID, Type, Category, Premium, IsActive)
VALUES (policies_seq.NEXTVAL, 'Health',  'Medical',  500, 1);
INSERT INTO Policies (PolicyID, Type, Category, Premium, IsActive)
VALUES (policies_seq.NEXTVAL, 'Vehicle', 'Motor',    800, 1);
INSERT INTO Policies (PolicyID, Type, Category, Premium, IsActive)
VALUES (policies_seq.NEXTVAL, 'Home',    'Property', 650, 1);
INSERT INTO Policies (PolicyID, Type, Category, Premium, IsActive)
VALUES (policies_seq.NEXTVAL, 'Life',    'Life',     900, 1);
INSERT INTO Policies (PolicyID, Type, Category, Premium, IsActive)
VALUES (policies_seq.NEXTVAL, 'Travel',  'Medical',  200, 0);

-- ---------------- Clients -----------------
INSERT INTO Clients (ClientID, Name, Phone)
VALUES (clients_seq.NEXTVAL, 'Ahmed Ali',    '0100000001');
INSERT INTO Clients (ClientID, Name, Phone)
VALUES (clients_seq.NEXTVAL, 'Sara Hassan',  '0100000002');
INSERT INTO Clients (ClientID, Name, Phone)
VALUES (clients_seq.NEXTVAL, 'Omar Khaled',  '0100000003');
INSERT INTO Clients (ClientID, Name, Phone)
VALUES (clients_seq.NEXTVAL, 'Mona Samir',   '0100000004');
INSERT INTO Clients (ClientID, Name, Phone)
VALUES (clients_seq.NEXTVAL, 'Youssef Adel', '0100000005');
-- Client 6 has no claims
INSERT INTO Clients (ClientID, Name, Phone)
VALUES (clients_seq.NEXTVAL, 'Nour Fathy',   '0100000006');

-- ---------------- Claims ------------------
INSERT INTO Claims (ClaimID, PolicyID, ClientID, ClaimDate, Amount, Status)
VALUES (claims_seq.NEXTVAL, 1, 1, SYSDATE, 1500,  'PENDING');
INSERT INTO Claims (ClaimID, PolicyID, ClientID, ClaimDate, Amount, Status)
VALUES (claims_seq.NEXTVAL, 2, 2, SYSDATE, 4200,  'APPROVED');
INSERT INTO Claims (ClaimID, PolicyID, ClientID, ClaimDate, Amount, Status)
VALUES (claims_seq.NEXTVAL, 3, 3, SYSDATE, 3000,  'REJECTED');
INSERT INTO Claims (ClaimID, PolicyID, ClientID, ClaimDate, Amount, Status)
VALUES (claims_seq.NEXTVAL, 1, 4, SYSDATE, 800,   'PENDING');
INSERT INTO Claims (ClaimID, PolicyID, ClientID, ClaimDate, Amount, Status)
VALUES (claims_seq.NEXTVAL, 4, 5, SYSDATE, 10000, 'APPROVED');
-- Client 1 has a second claim
INSERT INTO Claims (ClaimID, PolicyID, ClientID, ClaimDate, Amount, Status)
VALUES (claims_seq.NEXTVAL, 2, 1, SYSDATE, 2300,  'APPROVED');

COMMIT;
