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
- Display the results on a separate page.
- Navigate back to the home page.

## Application Pages

**1. Home Page**
- Displays generator status and electricity price.
- Allows users to enter previous and current meter readings.
- Includes a Calculate Bill button.

**2. Result Page**
- Displays electricity consumption.
- Displays the estimated electricity bill.
- Includes a Back to Home button.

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

## Project Structure
- `main.dart`: Starts the application.
- `home.dart`: Contains the home page and calculation logic.
- `result.dart`: Displays the bill results.
- `item.dart`: Stores the electricity price.

## Project Information
- **Project Name:** GenTrack
- **Project Type:** Individual Mobile Application Project.
- **Project Name:** GenTrack
- **Project Type:** Individual Mobile Application Project.
