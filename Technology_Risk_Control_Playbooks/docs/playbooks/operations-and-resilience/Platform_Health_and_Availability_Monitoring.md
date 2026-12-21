# Service Health and Availability Monitoring

**Control ID:** OP-03  
**Domain:** Technology Operations  
**Recommended Frequency:** Continuous  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management continuously monitors production service availability and performance against established requirements. Management investigates disruptions and material degradation, initiates recovery and escalates issues according to business impact.

This control covers production services and the dependencies required to deliver them. A service may respond to health checks while users experience errors or unacceptable delays. Select checks that reflect the functions users rely on.

## 2. Control Design

| Design Consideration | Practice |
|---|---|
| Coverage | Compare the production service inventory and critical dependencies with active monitoring. Identify gaps in enterprise, infrastructure, application and vendor coverage. |
| Shared Responsibilities | Document which team monitors each service and who responds when a shared dependency fails. Platform teams monitor managed services. Application owners monitor hosted application functions unless they delegate that responsibility. |
| Service Indicators | Select measures such as availability, response time, error rates and successful completion of representative service requests. Define thresholds and duration criteria based on service requirements and criticality. |
| Alert Routing | Identify responders, backup contacts and escalation criteria. Define when failed recovery attempts or recurring disruptions require investigation. |
| Monitoring Reliability | Detect missing monitoring data, disabled checks and delivery failures. Validate that checks detect relevant outages and degradation and that alerts reach responders. |
| Recovery | Define how staff or automation confirm restoration of affected service functions. |

For example, Kubernetes nodes and containers may be healthy while the hosted application cannot reach its database. The platform team can use cluster health records while the application owner checks whether a representative request succeeds within the expected time.

## 3. Control Execution

1. Monitor service availability, performance and dependencies against established thresholds. Investigate gaps in monitoring data before concluding that a service remained available.
2. Assess the affected functions, duration and business impact. Route issues to the responsible team and escalate under firmwide incident criteria.
3. Review automated recovery results. Investigate failed recovery attempts and recurring disruptions. Existing monitoring records may support resolution of a transient alert when service recovers and incident criteria are not met.
4. Confirm that affected service functions have recovered using service checks or other reliable evidence. Record outstanding impacts and track corrective actions.

## 4. Evidence Expectations

### Control Design

Retain the service inventory and dependency mapping, assigned monitoring responsibilities, active checks, thresholds, alert routes and recovery criteria. Identify what any enterprise or vendor service covers.

### Control Execution

- **Coverage.** Keep the comparison of production services to active checks and the disposition of uncovered services or missing data.
- **Detection.** Retain examples from actual events or controlled validation showing that checks detected outages and performance degradation and routed alerts to the intended responders.
- **Monitoring history.** Keep dated availability and performance records, alerts and relevant monitoring failures for the review period.
- **Response and restoration.** Retain the investigation, impact assessment, recovery actions and results showing when the affected function returned to acceptable performance. Reference related incident records where escalation criteria were met.

Use existing enterprise, vendor and application records where they demonstrate these requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Component checks pass while a critical service function is unavailable.
- Monitoring detects outages but misses sustained performance degradation.
- Platform and application teams each assume the other monitors a shared dependency.
- Missing monitoring data appears as uninterrupted availability.
- An alert clears after an automated restart without confirmation of service recovery.

## Related Controls

- [OP-02 — Job and Workflow Monitoring](Automated_Job_and_Workload_Monitoring.md) covers individual processing runs.
- [OP-04 — Capacity Management](Capacity_and_Performance_Management.md) addresses anticipated resource constraints.
- [OP-05 — Service Level and Error Budget Management](Service_Level_and_Error_Budget_Management.md) evaluates cumulative reliability against objectives.
- [OP-06 — Incident Management](Incident_Management.md) governs incident response.
- [OP-07 — Problem Management](Problem_Management.md) addresses underlying causes of significant or recurring disruptions.
