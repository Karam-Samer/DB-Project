-- Run as: USER1 connection

-- ---------------- Policies ----------------
ALTER TABLE Policies ADD CONSTRAINT pk_policies
  PRIMARY KEY (PolicyID);
ALTER TABLE Policies ADD CONSTRAINT chk_policies_premium
  CHECK (Premium > 0);
ALTER TABLE Policies ADD CONSTRAINT chk_policies_isactive
  CHECK (IsActive IN (0,1));

-- ---------------- Clients -----------------
ALTER TABLE Clients ADD CONSTRAINT pk_clients
  PRIMARY KEY (ClientID);
ALTER TABLE Clients ADD CONSTRAINT uq_clients_phone
  UNIQUE (Phone);

-- ---------------- Claims ------------------
ALTER TABLE Claims ADD CONSTRAINT pk_claims
  PRIMARY KEY (ClaimID);
ALTER TABLE Claims ADD CONSTRAINT fk_claims_policy
  FOREIGN KEY (PolicyID) REFERENCES Policies(PolicyID);
ALTER TABLE Claims ADD CONSTRAINT fk_claims_client
  FOREIGN KEY (ClientID) REFERENCES Clients(ClientID);
ALTER TABLE Claims ADD CONSTRAINT chk_claims_amount
  CHECK (Amount > 0);
ALTER TABLE Claims ADD CONSTRAINT chk_claims_status
  CHECK (Status IN ('PENDING','APPROVED','REJECTED'));

-- ---------------- Claims_LOG --------------
ALTER TABLE Claims_LOG ADD CONSTRAINT pk_claims_log
  PRIMARY KEY (LogID);
ALTER TABLE Claims_LOG ADD CONSTRAINT chk_claims_log_action
  CHECK (ActionType IN ('INSERT','UPDATE'));

-- Check: list all constraints
SELECT table_name, constraint_name, constraint_type
FROM USER_CONSTRAINTS
WHERE table_name IN ('POLICIES','CLIENTS','CLAIMS','CLAIMS_LOG')
ORDER BY table_name, constraint_type;
