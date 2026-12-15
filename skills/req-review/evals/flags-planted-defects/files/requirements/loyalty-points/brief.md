# Loyalty points

* **Author:** Sam Rivera
* **Date:** 2026-11-20

## Overview

Repeat purchase rate dropped from 31% to 24% this year. Customers earn points on purchases and spend them on later orders, so they come back.

## Analysis

Not reviewed yet.

## Functional Requirements

### FR-1 [Must] Earn rate shown before purchase

- **Requirement:** A customer can see how many points an order will earn before paying.
- **Business need:** so that customers are motivated to complete the order.

### FR-2 [Must] Points storage

- **Requirement:** Store each customer's point balance in a Redis cache keyed by customer ID.
- **Business need:** so that the system works.

### FR-3 [Should] Points history

- **Requirement:** A customer can see the list of points earned and spent, with dates.

### FR-4 [Must] [Should] Points expiry

- **Requirement:** Points expire 12 months after they are earned.
- **Business need:** so that finance can limit the outstanding points liability.

### FR-5 [Could] Partner balance access

- **Requirement:** Partner retailers can query a customer's point balance through a public REST API.
- **Business need:** so that partners can offer joint promotions.

### FR-6 [Must] Points page performance

- **Requirement:** The points page is fast.
- **Business need:** so that customers have a good experience.

### FR-7 [Must] Redeem at checkout

- **Requirement:** A customer can spend points as a discount at checkout.
- **Business need:** so that customers have a reason to come back and buy again.

### FR-8 [Could] Credit after purchase

- **Requirement:** The customer's point balance increases after each paid order.
- **Business need:** so that customers accumulate points to spend.

## Goals vs. Non-Goals

* **In-Scope Goals:** FR-1, FR-2, FR-4, FR-6, FR-7, FR-3
* **Optional Goals:** FR-5, FR-8
* **Out-of-Scope Non-Goals:** None.
