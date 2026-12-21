# Disaster Recovery Testing

**Control ID:** BR-03  
**Domain:** Backup and Recovery  
**Recommended Frequency:** Per firmwide requirements  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Technology recovery capabilities are validated against established recovery requirements.

Includes relevant recovery scenarios and dependencies. Management may leverage enterprise exercises where they demonstrate technology-specific coverage and results.

Management may leverage existing firmwide processes where they address the applicable control requirements.

Count enterprise exercises where service-specific results demonstrate coverage.

## 2. Control Design

Management should consider the following when establishing or evaluating the applicable arrangements.

| Design Consideration | Recommended Practice |
|---|---|
| Scope | Select relevant recovery scenarios, dependencies and recovery requirements in accordance with firmwide testing expectations. |
| Criteria | Establish expected outcomes against RTO, RPO and other applicable recovery objectives. |
| Roles | Identify responsible recovery teams and participants, including shared-service and enterprise exercise dependencies. |

## 3. Control Execution

1. Execute recovery exercises in accordance with the defined test scope.
2. Record actual recovery steps, timing and outcomes against approved requirements.
3. Identify deficiencies, assess impacts and assign owners and corrective actions.
4. Track remediation and retest or otherwise validate resolution when applicable.

Define the scenario, start and end points and success criteria before testing. Compare elapsed recovery time and the recovered data point with each approved objective.

## 4. Evidence Expectations

### Control Design

- Recovery test plans, scenarios, success criteria and participants.
- Evidence of applicable coverage within an enterprise exercise.

### Control Execution

Retain test scope, timestamps, recovered data point, expected and actual results, omitted steps, owners and retest results. Identify any objectives the exercise could not demonstrate.

- Test execution records, actual results and timing.
- Comparison to recovery objectives.
- Deficiency remediation and follow-up validation.

Management may leverage existing records where they demonstrate the applicable requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Exercise does not cover the technology or dependencies.
- Results omit actual recovery timing.
- Failure to validate against objectives.
- Repeat deficiencies unaddressed.

Management addresses identified gaps through established firmwide processes.

## Related Controls

- [BR-02 — Disaster Recovery Planning](Recovery_and_Continuity_Planning.md)
- [BR-04 — Backup Restoration Testing](Backup_Restoration_Testing.md)
