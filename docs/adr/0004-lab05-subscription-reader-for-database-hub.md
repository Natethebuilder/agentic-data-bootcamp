# ADR 0004: Reader on the Lab 05 subscription for Database Hub

## Status

Accepted, December 2026. Amends the least-privilege decision of
[ADR 0001](0001-console-provisioning-and-access.md): participants now hold Reader on the subscription
that holds the Lab 05 resource group.

## Context

ADR 0001 never granted subscription Reader, so that participants would not see each other's
resources, and expected Database Hub's SQL performance view to fall back to Azure Monitor metrics.
At the bootcamp in December 2026, participants could not see the Azure SQL database in Database Hub;
PostgreSQL and Cosmos DB worked. Database Hub's Azure SQL performance data comes from a telemetry
store that requires Reader on each subscription that contains the resources
([Query performance monitoring telemetry](https://learn.microsoft.com/fabric/database/hub/microsoft-sql-query-performance-monitoring-telemetry#prerequisites)).
The PostgreSQL and Cosmos DB charts come from Azure Monitor metrics, which Reader on the resource
group covers. Lab 05's Monitor step starts in Database Hub, and Azure SQL is one of its three tracks.

## Decision

- **`global-event-deploy.ps1` gives every participant Reader on the Lab 05 subscription**, as a direct
  assignment marked with the description
  `Agentic Data Bootcamp participant: Database Hub view of the Lab 05 subscription`. It grants it
  after removing the console's unmarked subscription Reader, and verifies it.
- **The shared allowlist accepts only this marked Reader at subscription scope.**
  `Test-LabParticipantAssignmentAllowed` keeps it through the participant hooks and
  `Invoke-BootcampLifecycle.ps1 -Action Status`; any other subscription role, including the console's
  unmarked Reader, is still removed or reported.
- **A failed grant only warns.** The other labs don't depend on it, and a rerun retries it.
- **One direct assignment per participant, never a group.** The hooks fail on roles held through a
  group, so a group-based Reader would block every later deployment run.

## Consequences

- Participants see, read-only, every resource in the Lab 05 subscription, including the other
  participants' capacities and Lab 06 accounts there, their metrics and their deployment parameters
  (participant object IDs, no names). They can't read or change anyone's data: no keys or passwords
  exist, Reader can't list keys, and data access still needs the per-resource roles. Participants in
  the event's other subscriptions see only their own resource group there.
- Database Hub shows all three Lab 05 engines. The Azure portal metrics stay the fallback when a chart
  is empty.
- The marked Reader outlives the participant resource groups: organizers remove it after the event
  with the command in `labautomation/README.md`.
- A participant whose grant failed sees PostgreSQL and Cosmos DB but not Azure SQL until the
  deployment is rerun.
