# Meeting room auto-release

* **Author:** Lea Martin
* **Date:** 2026-11-30
* **Status:** Reviewed

## Overview

Employees book meeting rooms and often do not use them. Other employees then find no free room. This feature frees a booked room when nobody checks in, so unused bookings go back to everyone.

## Problem and Success Metrics

- **Problem:** In the October 2026 audit, 32 % of booked room-hours had nobody in the room. Office managers receive about 15 complaints a week about "fully booked" floors with empty rooms.
- **Success metrics:**

| Metric | Baseline | Target | By | Who measures |
| :--- | :--- | :--- | :--- | :--- |
| Share of booked room-hours with nobody in the room, counted by the office managers' monthly walk-through audit, the method of the October 2026 audit | 32 % (October 2026 audit) | 15 % | 2027-03-31 | Office manager |

## Actors

| Actor | Who they are | What they need from this release | How many |
| :--- | :--- | :--- | :--- |
| Booker | An employee who books a meeting room | Keep the room when they use it | About 900 |
| Employee | Any employee looking for a free room | Find rooms that are booked but unused | About 1,200 |
| Office manager | Runs one office and its rooms | See which rooms are booked but unused | 4 |

## Glossary

| Term | Meaning | Avoid |
| :--- | :--- | :--- |
| Booking | A reservation of one room by one booker for a time slot | None. |
| Free room | A room with no booking for a time slot. Any employee can book it for that slot. | Available room |
| Check in | The booker marks their own booking as in use. Only the booker of a booking can check in to it. | None. |
| Release a booking | End a booking before its end time, so the room is a free room for the rest of the slot | None. |

## Original Requests

| ID | Source | Quote | Covered by |
| :--- | :--- | :--- | :--- |
| R-1 | Request | "free the room if nobody shows up after 10 minutes" | FR-1, FR-2 |
| R-6 | Request | "each office manager must be able to switch it off for their office" | FR-6 |
| R-2 | Request | "warn people before we take their room" | FR-3 |
| R-3 | Request | "a monthly report of released bookings per room would be nice" | FR-4 |
| R-4 | Request | "do not move people to another room, they pick their own" | FR-5 |
| R-5 | Request | "the room must show as free within a minute" | NFR-1 |

## Functional Requirements

### FR-1 [Must] Unused booking released

- **Requirement:** The system releases a booking when its booker has not checked in before 10 minutes after the booking start. The room is then a free room for the rest of the slot, and the booker receives a notice that the booking was released.
- **Business need:** so that employees can book rooms that would otherwise sit empty.
- **Acceptance criteria:**
  - Given a booking from 10:00 to 11:00 with no check-in, when 10:10 passes, then the room is a free room from 10:10 to 11:00, and any employee can book it.
  - Given the same booking, when it is released, then the booker receives a notice that names the room and the released time.
- **Source:** R-1

### FR-2 [Must] Booker checks in

- **Requirement:** A booker can check in to their booking from 5 minutes before its start until the booking is released (FR-1).
- **Business need:** so that a booker who is in the room does not lose it to a release.
- **Acceptance criteria:**
  - Given a booking from 10:00, when the booker checks in at 10:04, then the booking is not released at 10:10.
  - Given a booking from 10:00, when the booker tries to check in at 09:50, then the booker sees that check-in opens at 09:55, and the booking is unchanged.
  - Given a booking from 10:00 released at 10:10, when the booker tries to check in at 10:12, then the booker sees that the booking was released at 10:10, and the room stays a free room.
- **Source:** R-1

### FR-3 [Should] Reminder before release

- **Requirement:** A booker who has not checked in by 5 minutes after the booking start receives a reminder that the booking will be released at 10 minutes after the booking start (FR-1).
- **Business need:** so that bookers who are running late keep their room.
- **Acceptance criteria:**
  - Given a booking from 10:00 with no check-in, when 10:05 passes, then the booker receives a reminder that names the room and the release time 10:10.
- **Source:** R-2

### FR-4 [Could] Monthly release report

- **Requirement:** An office manager can see, for each room in their office, how many bookings were released in each of the last 12 calendar months. A released booking counts in the month of its start.
- **Business need:** so that office managers can find rooms that are often booked and unused, and change the booking rules for them.
- **Acceptance criteria:**
  - Given 3 released bookings for room A in November, when the office manager opens the November report, then room A shows 3 released bookings.
- **Source:** R-3

### FR-5 [Won't] Move the booker to another room

- **Requirement:** The system moves the booker of a released booking to another free room.
- **Reason excluded:** The facilities lead excluded it: "people pick their own rooms".
- **Source:** R-4

### FR-6 [Must] Office manager turns auto-release off

- **Requirement:** An office manager can turn auto-release off and on for their own office. While it is off, no booking in that office is released and no reminder is sent.
- **Business need:** so that an office manager can stop releases at once if bookers in their office lose rooms they use.
- **Acceptance criteria:**
  - Given auto-release is off for the Paris office, when a Paris booking reaches 10 minutes after its start with no check-in, then the booking is not released.
  - Given auto-release is off for the Paris office, when a Lyon booking reaches 10 minutes after its start with no check-in, then the Lyon booking is released.
- **Source:** R-6

## Non-Functional Requirements

### NFR-1 Release shown quickly

- **Category:** Performance
- **Quality:** the time between the release of a booking (FR-1) and the room being a free room that any employee can book, in the working-day hour with the most booking starts (about 400 booking starts across the 4 offices, October 2026 audit).
- **Must:** under 1 minute for 99 % of released bookings.
- **Business need:** so that an employee looking for a room just after the release can book it.
- **Source:** R-5

## Goals vs. Non-Goals

* **In-Scope Goals:** FR-1 (Must) Unused booking released, FR-2 (Must) Booker checks in, FR-6 (Must) Office manager turns auto-release off, FR-3 (Should) Reminder before release, NFR-1 (Must) Release shown under 1 minute.
* **Optional Goals:** FR-4 (Could) Monthly release report.
* **Out-of-Scope Non-Goals:** FR-5 (Won't) Move the booker to another room.

## Milestones

### M-1 [Must] MVP: unused rooms go back to everyone

- **Outcome:** Employees can book rooms that their bookers did not use.
- **Includes:** FR-1, FR-2, FR-6, NFR-1 (Must tier)
- **Depends on:** None.
- **Exit criteria:** FR-1, FR-2 and FR-6 acceptance criteria pass. NFR-1 Must tier met.

### M-2 [Should] Late bookers keep their room

- **Outcome:** Bookers who are running late are warned before their booking is released.
- **Includes:** FR-3
- **Depends on:** M-1
- **Exit criteria:** FR-3 acceptance criteria pass.

### M-3 [Could] Office managers see unused rooms

- **Outcome:** Office managers can see how often each room's bookings are released.
- **Includes:** FR-4
- **Depends on:** M-1
- **Exit criteria:** FR-4 acceptance criteria pass.

## Constraints, Assumptions and Dependencies

- **Constraints:** None stated.
- **Assumptions:** Every booking has exactly one booker. If not, FR-1, FR-2 and FR-3 change.
- **Dependencies:** None stated.

## Rollout and Launch Criteria

- **Launch criteria:** The M-1 exit criteria pass. The 4 office managers sign off.
- **Rollout:** The Paris office first, on 2027-01-11, because its manager raised the problem. The other 3 offices on 2027-02-01. An office manager can turn auto-release off for their office (FR-6).

## Risks

- Bookers lose a room they meant to use because they forgot to check in. Affects FR-1. Owner: office managers. Answered by FR-2 and FR-3.

## Alternatives Weighed

- A 15-minute window. The office managers rejected it: "a 15-minute empty room is a lost meeting".

## Key Decisions & Staging for Next Steps

### Scope rules for implementation

- **Must**: implement all.
- **Should**: implement unless it forces a costlier design. Ask before you drop one.
- **Could**: implement only at no extra design cost.
- **Won't**: do not build, and do not design for it.

### Implementation preferences raised (not requirements)

None.

### Open questions

None.

## Analysis

Reviewed on 2026-11-30. No Blocker remained.
