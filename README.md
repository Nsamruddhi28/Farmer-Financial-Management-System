# Farmer Financial Management System

## Project Overview
A MySQL-based database management system designed to manage financial transactions between farmers and two interconnected agricultural businesses.

The system handles:
1. Agricultural shop credit purchases and farmer payments.
2. Agricultural produce settlements, commission deductions and farmer payouts.

Both businesses share a centralized Farmer ID to maintain consistent farmer records.

## Objectives
- Maintain centralized farmer information.
- Track agricultural shop credit transactions.
- Record payments received from farmers.
- Manage produce sales and commission deductions.
- Track payments made to farmers.
- Calculate outstanding balances for each farmer.

## Database Tables

Farmers - Stores farmer details 
Shop_Credit - Records credit purchases 
Shop_Payments - Records payments received 
Produce_Settlements - Records produce sales and commission 
Farmer_Payouts - Records payments made to farmers 

## Key SQL Concepts Used
- Primary Keys and Foreign Keys
- INSERT and SELECT
- LEFT JOIN
- Aggregate Functions (SUM)
- GROUP BY
- COALESCE
- CASE Statements
- Relational Database Design

## Main Feature
The system calculates the net financial balance of each farmer by combining transactions from both businesses.

It identifies whether:
- Farmer owes the business.
- Business owes the farmer.
- Both accounts are settled.

## Technology Used
- MySQL
- MySQL Workbench
- SQL

## Future Scope
- Vendor payment management.
- Product inventory management.
- Transaction history and farmer-wise ledger.
- Flask-based web dashboard.
- Automated financial reports.
