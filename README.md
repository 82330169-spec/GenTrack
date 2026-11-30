# GenTrack – Smart Generator Management System

## Project Description
GenTrack is a simple mobile application developed using Flutter and Dart. It helps users manage generator electricity meter readings and calculate estimated electricity bills.

## Features
- Display generator status.
- Display the electricity price per kWh.
- Enter the previous meter reading.
- Enter the current meter reading.
- Calculate electricity consumption.
- Calculate the estimated electricity bill.

## How It Works
The application calculates electricity consumption and the estimated bill using these formulas:

- **Electricity Consumption = Current Reading - Previous Reading**
- **Estimated Bill = Electricity Consumption × Electricity Price**

**Example:**
- Previous Reading: 500
- Current Reading: 600
- Electricity Price: $0.20 per kWh
- Consumption: 100 kWh
- Estimated Bill: $20.00

## Technologies Used
- Flutter
- Dart
- Android Studio

## Database
This project does not use a database. The electricity price is stored as a sample value in the application.

## Project Information
- **Project Name:** GenTrack
- **Project Type:** Individual Mobile Application Project
