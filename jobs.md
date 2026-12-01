# Job Monitoring

## Purpose

This guide covers monitoring scheduled and automated jobs so that failures, delays, and incomplete runs are detected, resolved within a timeframe appropriate to the risk, and supported by retained evidence.

It covers:

- [Job inventory](#job-inventory)
- [Risk assessing jobs](#risk-assessing-jobs)
- [Onboarding a job](#onboarding-a-job)
- [Alerting and failure tickets](#alerting-and-failure-tickets)
- [Changes to jobs](#changes-to-jobs)
- [Access to jobs and alerts](#access-to-jobs-and-alerts)
- [Periodic review of failures](#periodic-review-of-failures)

## Scope

This guide applies to any job that a system or report relies on, regardless of the platform or scheduler that runs it.

!!! info "What counts as a job"
    A job is any process that runs automatically, on a schedule or in response to a trigger, without being started manually each time. Examples include batch processes, data loads and transfers, interfaces between systems, and scheduled scripts or reports.

## Evidence requirements

Evidence of job and alert configuration referred to in this guide should be an export from the source system, supported by a screenshot showing the source system and the date and time of capture.

## Job inventory

An inventory of all jobs in scope should be maintained, recording the ownership, priority, and alerting details of each job.

### What to record

| Field | Description |
| --- | --- |
| Job name | The name or identifier of the job as it appears in the scheduler |
| Description | What the job does |
| Platform | The scheduler or platform that runs the job |
| Supported system | The system, report, or process that relies on the job |
| Owner | The team or role responsible for the job |
| Priority | The priority assigned through the [risk assessment](#risk-assessing-jobs) |
| Expected resolution time | The time within which a failure is expected to be resolved |
| Alert conditions | The conditions that raise an alert (see [Alerting and failure tickets](#alerting-and-failure-tickets)) |
| Ticket category | The service ticket category used for failures of this job |

### Keeping the inventory current

The inventory should be reviewed in full at least annually, and individual entries should be updated as changes occur, including when:

- A job is added or decommissioned
- The owner or supported system changes
- The priority or expected resolution time changes
- Alerting or the ticket category changes

### Evidence to retain

**At setup**

The job configuration at onboarding should be retained, showing the source system and the date and time of capture. The configuration should include, where applicable:

- Schedule or trigger
- Steps or commands the job runs
- Account the job runs as
- Failure and retry handling
- Alert or notification settings
- Whether the job is enabled

**At annual review**

Evidence that the review was performed should be retained, including:

- The current job configuration, covering the same components as at setup, compared to the configuration last retained
- Confirmation that each difference traces to an approved change
- A comparison of the inventory to the job list from the scheduler, to confirm the inventory is complete. The scheduler's list may include jobs for other systems; the evidence should show how the jobs in scope were identified
- Confirmation that alerting is enabled and routed to the correct ticket category
- Confirmation that access to modify jobs and alerts remains appropriate
- The name of the reviewer and the date of the review

## Risk assessing jobs

Each job should be risk assessed to determine its priority and the time within which a failure is expected to be resolved. The outcome should be recorded in the [job inventory](#job-inventory).

### Factors to consider

- The importance of the system, report, or process that relies on the job
- The consequence if the job does not complete, completes late, or produces incomplete data
- Whether other jobs, systems, or reports rely on its output
- Whether the job supports a deadline, such as period-end processing
- Whether the job can be rerun, or its output produced another way
- How many consecutive runs can fail before there is an impact

### Priority

A three-level scale is recommended. An existing prioritization scheme may be used instead, provided it is applied consistently.

| Priority | Description |
| --- | --- |
| High | Failure requires immediate resolution |
| Medium | A single failure is acceptable if the next scheduled run succeeds |
| Low | Failure can persist across multiple scheduled runs |

### Expected resolution time

An expected resolution time should be set for each priority level or for each job, taking into account:

- How long the supported system can operate without the output of the job
- The time of the next scheduled run, and whether a failure would carry over into it
- Deadlines the job supports

### Evidence to retain

The risk assessment should be retained, showing:

- The factors considered
- The priority assigned
- The expected resolution time and its basis
- Who performed the assessment, and the date

### Reassessment

The risk assessment should be revisited during the annual inventory review, and when a change to the job or the supported system could affect its priority.

## Onboarding a job

Before a job is relied on, it should be risk assessed, added to the [job inventory](#job-inventory), and its monitoring confirmed to work. New jobs should follow the firmwide change management process.

### Evidence to retain

Configuration evidence should be an export from the source system, supported by a screenshot showing the source system and the date and time of capture.

- The job configuration, as described under [Job inventory](#job-inventory)
- The [risk assessment](#risk-assessing-jobs)
- The alert configuration, showing the conditions that raise an alert and the ticket category alerts are routed to, in line with the priority of the job
- Confirmation that job logging is enabled, where applicable
- Test results, showing:
    - A successful run of the job
    - Where feasible, a failed run that raised an alert and created a ticket in the correct category
- The approved change record for the job going live

## Alerting and failure tickets

### Alert conditions

The following alert conditions should be considered for each job. Those that apply should be recorded in the [job inventory](#job-inventory):

- The job failed
- The job did not start, or missed its scheduled run
- The job ran longer than expected
- The job completed with errors or incomplete output

### Failure tickets

It is recommended that alerts create a service ticket automatically. A dedicated ticket category should be used and recorded in the [job inventory](#job-inventory).

Where automatic ticket creation is not available, a ticket should be raised manually when an alert is received.

### Information to retain in the ticket

- Job name
- Date and time of the failure
- Alert condition that was triggered
- Error details
- Priority of the job
- Root cause and resolution, including any reruns and related tickets

### Confirming alerts work

Alerting should be confirmed to be enabled and routed correctly:

- When the job is onboarded
- After a change that affects the job or its alerting
- During the annual inventory review

## Changes to jobs

Changes to jobs should follow the firmwide change management process. A change includes any modification to:

- The schedule or trigger
- The steps or commands the job runs
- The account the job runs as
- Failure and retry handling
- Alert or notification settings
- Whether the job is enabled, including pausing or disabling it

### After a change

- The [job inventory](#job-inventory) should be updated
- The [risk assessment](#risk-assessing-jobs) should be revisited where the change could affect the priority of the job
- Alerting should be confirmed to be enabled and routed correctly

**Evidence to retain**

- The approved change record
- The updated job configuration
- The alert configuration after the change, showing that alerting is enabled
  and routed to the correct ticket category

### Decommissioning a job

A job that is no longer required should be decommissioned rather than left enabled. The change should follow the firmwide change management process. Its alerting should be removed and the [job inventory](#job-inventory) updated.

**Evidence to retain**

- The approved change record
- Confirmation that the job has been disabled or removed from the scheduler
- Confirmation that alerting for the job has been removed

## Access to jobs and alerts

Access to create, modify, disable, or delete jobs and their alerting should be limited to those who require it. It should be confirmed that this access is covered by an existing user access review for the scheduler. If not, one should be designed.

### Service accounts

The account a job runs as must be vaulted, with its credential retrievable only through a checkout with an approved reason. The Service Account - SOX service ticket must be completed for the account, evidencing that it was vaulted. 

It is recommended that the account also meet the following best practices:

- It is used for a single, documented purpose, and its activity is consistent
  with that purpose
- It has an identified owner
- It is not used for interactive login
- It is granted only the access the job requires
- Its credential is rotated periodically and after each retrieval

Where the platform supports it, a managed service account is recommended, for example a group managed service account in Windows. The platform manages the credential, so no person can retrieve it.

## Periodic review of failures

As a best practice, failure tickets should be reviewed periodically to identify trends. The review may consider:

- Jobs that fail repeatedly
- Root causes that recur across jobs
- Failures not resolved within the expected resolution time
- Alerts that did not result in a ticket
- Tickets that remain open

The results may be used to address underlying causes, revisit the priority of a job, or adjust alerting.

Where a review is performed, a record of what was reviewed, the period covered, and any actions taken should be retained.
