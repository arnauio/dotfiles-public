---
name: amplitude
description: >-
  Good practices for managing Amplitude through the Amplitude MCP: reading or
  querying charts and dashboards, building or changing them, and editing the
  tracking plan. Use whenever a task reads from or writes to Amplitude.
---

# Amplitude

Every write lands in a shared, durable place, and the MCP cannot delete what it
creates. These practices keep reads correct and writes reversible.

## Before starting

- **Know where you are.** Call `get_amplitude_context` and work in the
  production project unless asked otherwise.
- **Use Amplitude's playbook as the base.** Load the matching one with
  `use_amp_skill` (`list`, then `get`). Where it conflicts with this skill, this
  skill wins.
- **Read the user's guidelines first.** If they have metrics or dashboard
  guidelines (for example `~/dev/metrics`), read them before designing anything.

## Reading and counting

- **Never guess names.** Look up exact event and property names in the tracking
  plan, and read the event definitions in the codebase when it is available.
- **Find out who sends each event.** Server-side events are often attributed to
  a synthetic user, such as one bot user per account. Count those by an account
  or group property, never by users.
- **Reading is free, writing is not.** Answer questions with queries alone, and
  save nothing.

## Compare like with like

For a change in a metric, record the counting unit, denominator, cohort,
filters, timezone and date range. Compare equally complete windows. Check
for a partial day, a tracking change or a shift in the eligible population
before attributing a change to product behavior. For rates, show the
counts behind the percentage. Reuse the same definition for the follow-up.

## Charts and dashboards

- **Draft before saving.** Query to an unsaved draft, show the numbers and the
  design, and save once the user approves. Do not iterate on saved objects.
- **Assume a save creates a new object.** Changing an existing chart through the
  MCP may leave the old one behind. Prefer telling the user what to change in
  the UI. If the MCP has to replace it, say what will be left to archive.
- **Change one thing, then check it.** Before a batch, try the change on one
  object and read it back. After every write, read the dashboard again and
  compare it with what was intended.
- **Touch only what was asked.** Edit single rows of a dashboard, never replace
  its whole layout, so the user's own edits survive.
- **Avoid conflicts with the user.** Ask them to close the dashboard while it is
  being edited, and re-read it before each write.

## Tracking plan

- **Ask before org-wide changes.** The tracking plan is shared by everyone.
- **Change display names and descriptions only,** never the event names the code
  sends. Rename one event first and confirm its raw name did not change.

## Sharing and cleanup

- **Leave sharing to the user.** Publishing or moving a dashboard changes who can
  see it.
- **Keep a list of leftovers.** Whatever the MCP cannot archive or delete, hand
  to the user with ids, so nothing is left behind silently.
