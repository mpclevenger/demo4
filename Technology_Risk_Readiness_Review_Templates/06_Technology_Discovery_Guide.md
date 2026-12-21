# Technology Discovery Guide

*Internal Technology Risk guidance for preliminary discussions. Use existing architecture documents, service inventories and prior reviews where available. This is not a questionnaire for management to complete.*

## 1. Establish the review context

Record the technology and its Backstage ID in Technology Reviews. Use discovery notes to capture intended use, dependencies, changes and ownership boundaries.

## 2. Understand the environment

Discuss the following topics with the service owner and relevant technical teams. Capture the material facts, open questions and supporting sources rather than requiring a response to every prompt.

| Topic | Discussion prompts |
|---|---|
| Business purpose and use | What does the technology do? Who consumes the service? Which business processes rely on it? Is the intended use existing, planned or changing? What disruption or incorrect output would matter? |
| Architecture and boundaries | What are the main components, environments, hosting models and management interfaces? How do components communicate? Where are the trust, administrative and ownership boundaries? Which dependencies sit outside the service owner's control? |
| Ownership and operating model | Who owns the service, administers its resources, consumes it and operates underlying infrastructure? Which responsibilities are delegated or inherited from another team or provider? How are new resources and users onboarded? |
| Access and identity | How do humans and non-human identities obtain access? Which paths are centrally managed, native, delegated or alternative? Which roles are privileged, and how are rights removed or periodically reviewed? |
| Change and configuration | What can change production behavior? How are changes authorized, tested and deployed? Are direct changes possible? How are baselines, lifecycle and vendor-driven changes managed? |
| Operations and resilience | How are availability, jobs, failures, capacity and incidents monitored? What are recovery objectives and dependencies, and how is recovery validated? |
| Data and outputs | What data is stored, transferred, processed or consumed? What is material to integrity and availability? Where are transformations and published outputs controlled? |
| Enterprise processes and third parties | Which existing firmwide processes support control objectives? What is inherited, what remains local and what sits with a third party? Where is coverage uncertain? |

## 3. Document the architecture and risk implications

Use an existing or simplified architecture diagram to establish scope. Show the actual hosting and service topology, major components, management planes, integrations and applicable control boundaries. Identify where proposed risks and controls apply. A conceptual control diagram is not a substitute for the actual environment where component-level scope matters.

Separate confirmed facts from assumptions and open questions. Record relevant supporting references and identify who can confirm unresolved items. Do not treat absent documentation as evidence that a component or control does not exist.

## 4. Prepare the proposed RCM

- Identify material technology risks in the context of the intended use and architecture. Consider applicable layers, interfaces, dependencies and delegated responsibilities.
- Select reusable objectives in the Control Catalog; tailor them into system-specific control requirements. Propose additional objectives only where a material risk is not covered.
- Leverage existing firmwide control requirements where they are relevant. Do not assume the enterprise process covers all local access paths, resources or activities; confirm actual coverage during the review.
- Select each relevant catalog ID and confirm the owner. Add technology-specific coverage in Additional Details Supplement. Refer security requirements to Cybersecurity.
- Generate the dated management RCM and prepare the kickoff memo. Clearly identify that the requirements are proposed and subject to management validation.

## 5. Minimum discovery outcomes

Before initiating the readiness review, Technology Risk should have a reasonable understanding of the technology's purpose, architecture, scope and ownership; an initial set of risks and proposed control requirements; and a clear list of material assumptions or open questions. Unresolved detail can be validated during walkthroughs when it does not prevent a meaningful proposed scope. Where a material uncertainty prevents risk identification, resolve it before presenting the affected conclusion.
