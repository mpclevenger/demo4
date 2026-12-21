# Secrets and Credential Protection

**Control ID:** SEC-03  
**Domain:** Controls Referred to Other Functions  
**Recommended Frequency:** Per Cybersecurity requirements  
**Oversight:** Cybersecurity

## 1. Purpose and Applicability

Applicable credential protection requirements are identified and referred to Cybersecurity.

Cybersecurity owns credential protection assessment. Identity ownership, business purpose and authorization remain within Access Management.

Cybersecurity owns credential protection assessment. AM-07 addresses rotation.

## 2. Control Design

Technology Risk considers the following when coordinating the referral.

| Design Consideration | Recommended Practice |
|---|---|
| Coordination | Identify applicable secrets and credential protection dependencies, including shared enterprise services. |
| Boundary | Cybersecurity determines credential protection requirements; identity purpose, ownership and permission authorization remain within AM-01, AM-02 and AM-08. |

## 3. Control Execution

The following activities support referral and coordination; they do not constitute a Technology Risk assessment of security controls.

1. Identify relevant credential protection dependencies during technology review.
2. Refer security-specific requirements to Cybersecurity and document oversight route.
3. Track technology dependencies or handoff actions where relevant.

Identify applicable credential types, vault services and responsible teams. Share identifiers only and exclude credential values from referral records.

## 4. Referral Documentation

- Identity and service ownership information needed for referral.
- Referral record and Cybersecurity disposition.
- Evidence requirements determined by Cybersecurity.

Cybersecurity determines evidence requirements and retention for its assessment.

Retain the handoff reference, scope, recipient, disposition and follow-up ownership. Reference Cybersecurity findings without duplicating assessment work.

## 5. Common Implementation Gaps

- Credential protection independently assessed by Technology Risk.
- Identity ownership incorrectly deferred to Cybersecurity.
- Referral treated as an assessed deficiency.

Refer identified security matters to Cybersecurity; document and track any technology dependencies.

## Related Controls

- [AM-05 — Password Management Review](../access/Password_Management_Review.md)
- [AM-08 — Non-Human Identity Review](../access/Non_Human_Identity_Management.md)
- [GOV-01 — Technology Ownership and Accountability](../governance/Platform_Ownership_and_Shared_Responsibility.md)

- [AM-07 — Non-Human Identity Credential Rotation](../access/Non_Human_Identity_Credential_Rotation.md)
