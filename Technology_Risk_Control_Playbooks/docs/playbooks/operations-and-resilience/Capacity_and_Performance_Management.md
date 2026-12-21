# Capacity Management

**Control ID:** OP-04  
**Domain:** Technology Operations  
**Recommended Frequency:** Quarterly  
**Oversight:** Technology Risk

## 1. Purpose and Applicability

Management assesses current and projected resource demand against available capacity and operational constraints. Management identifies anticipated shortfalls and plans, implements and tracks corrective actions before service delivery is affected.

Complete the assessment quarterly and reassess when anticipated demand changes materially. Examples include a major migration, a new workload or a revised seasonal forecast. Use existing enterprise planning records where they cover the service and its dependencies.

## 2. Control Design

| Design Consideration | Practice |
|---|---|
| Resources and Ownership | Identify resources that could limit service delivery. Assign responsibility for demand estimates and capacity decisions across application, platform and infrastructure teams. |
| Demand | Use historical utilization, peak periods, growth trends and planned implementations. Document assumptions and select a forecast period that covers the time needed to implement additional capacity. |
| Usable Capacity | Consider compute, memory, storage, network throughput, database connections, concurrency limits, service quotas and licensing restrictions as applicable. Account for other workloads using shared resources. |
| Scaling | Assess scaling triggers, maximum settings, available infrastructure, quotas and the time required to scale. Verify that capacity can become available when needed. |
| Thresholds | Set action thresholds that allow time for approvals, procurement, provisioning, testing and deployment. Define who receives escalations if the projected shortfall could occur first. |

## 3. Control Execution

1. Confirm that utilization reports cover the relevant resources and periods. Review trends and peaks that averages could obscure.
2. Estimate demand through the forecast period. Confirm material assumptions with the teams responsible for planned changes and shared resources.
3. Compare expected peak demand with usable capacity. Identify the limiting resource, remaining capacity and when demand is likely to exceed it.
4. Document the assessment date, reviewer and conclusion. If no action is needed, record the basis for that decision.
5. For each projected shortfall, assign an owner and target date. Compare the expected completion date with the projected shortfall date. If the team cannot reasonably finish in time, escalate to accountable management when the risk becomes apparent. Document the expected impact, interim measures and management decision.
6. Track progress and reassess if delivery dates or forecasts change. After implementation, compare the revised capacity with forecast demand and address any remaining shortfall.

### Kubernetes Example

A cluster can scale to 30 nodes, but the shared infrastructure quota currently allows only 22. A migration in four weeks will require 26 nodes. If the quota increase takes six weeks, the platform owner escalates the projected four-node shortfall and coordinates interim measures with the workload owner. After the increase, the team verifies that the cluster can use the additional capacity.

## 4. Evidence Expectations

### Control Design

Keep the resource inventory, assigned responsibilities, utilization sources, planning assumptions, action thresholds and escalation arrangements. Identify shared dependencies and applicable scaling limits.

### Control Execution

- **Demand and coverage.** Retain dated utilization reports showing relevant peaks, forecast inputs, assumptions and planned demand changes.
- **Assessment and decision.** Keep the forecast comparison with available capacity, applicable quotas and lead times. Record who reviewed it, when and why management concluded that action was or was not necessary.
- **Response.** For projected shortfalls, retain the expected constraint date, actions, owners, target dates, escalations and interim decisions.
- **Validation.** Retain implementation records and updated capacity or test results showing whether the action addressed the projected demand.

Use existing planning reports, tickets and management review records where they demonstrate these requirements. Retain evidence in accordance with firmwide retention requirements.

## 5. Common Implementation Gaps

- Average utilization obscures peak demand.
- Forecasts omit planned migrations or competing demand for shared resources.
- The team assumes configured scaling limits are available despite lower quotas.
- Planned work finishes after the projected shortfall and management receives no warning.
- The team closes an action without checking whether usable capacity increased sufficiently.

## Related Controls

- [OP-03 — Service Health and Availability Monitoring](Platform_Health_and_Availability_Monitoring.md)
- [OP-05 — Service Level and Error Budget Management](Service_Level_and_Error_Budget_Management.md)
- [OP-06 — Incident Management](Incident_Management.md)
- [OP-07 — Problem Management](Problem_Management.md)
- [OP-08 — Technology Version and Support Management](../change-and-configuration/Technology_Lifecycle_Management.md)
