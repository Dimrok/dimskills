# Visitor check-in

* **Author:** Dana Moreau
* **Date:** 2026-11-28
* **Status:** Draft

## Overview

Receptionists at our 4 offices check visitors in on paper. Hosts are not told when their visitor arrives, and visitors wait in the lobby. This release lets visitors check in themselves and tells the host at once.

## Functional Requirements

### FR-1 [Must] Visitor self check-in

- **Requirement:** A visitor can check in at the lobby with their name, company and host, and gets a printed badge with their name and photo.
- **Business need:** so that receptionists stop filling paper forms and visitors reach their host sooner.
- **Acceptance criteria:**
  - Given a visitor at the lobby, when they enter their name, company and host, then a badge with their name and photo prints.

### FR-2 [Must] Host notified on arrival

- **Requirement:** The host receives a notice when their visitor checks in.
- **Business need:** so that hosts collect visitors without a call from reception.
- **Acceptance criteria:**
  - Given a visitor checked in for a host, when the check-in completes, then the host receives a notice naming the visitor.

### FR-3 [Should] Visitor log for reception

- **Requirement:** A receptionist can see the list of visitors in the building today, with their photo and host.
- **Business need:** so that reception knows who is on site during a fire drill.

### FR-4 [Won't] Pre-registration by hosts

- **Requirement:** A host can register a visitor before the visit.
- **Reason excluded:** Facilities deferred it to next quarter.

## Non-Functional Requirements

None.

## Key Decisions & Staging for Next Steps

### Open questions

- Q1: Check-in must be fast. Owner: Facilities. Blocks: FR-1.
