# Takoyakiks Mobile Application

## Project Overview

Takoyakiks is a Flutter-based mobile food ordering application designed for customers of Takoyakiks Sikatuna Branch. It allows customers to browse food products, customize orders, manage their shopping cart, select payment methods, and schedule deliveries.

The application was developed as an academic project featuring a user-friendly interface, organized navigation, local data storage, input validation, and confirmation dialogs.

## Features and Functionalities

- **Account Management** – Login, account creation, forgot password guidance, and logout.
- **Dashboard** – Personalized greetings, product categories, and quick navigation.
- **Product Menu** – Searchable and categorized menu with 30 food items, prices, and available add-ons.
- **Shopping Cart** – Product customization, quantity adjustment, item removal, and automatic total calculation.
- **Order Fulfillment** – Pickup, regular delivery, and scheduled delivery.
- **Reservation** – Advance food ordering with preferred delivery date and time.
- **Payment Methods** – Cash and GCash with reference number validation.
- **Order History** – View locally saved transactions, payment details, and delivery schedules.
- **Validation and Error Handling** – Input validation, confirmation popups, error messages, and success notifications.

## UI/UX Design

The application features a consistent visual design inspired by the Takoyakiks brand, using Poppins typography, rounded components, and organized layouts.

| Color | Hex Code |
| --- | --- |
| Chili Red | #B91D17 |
| Golden Yellow | #F5C65B |
| Warm Cream | #FFF8EB |
| Dark Brown | #241A16 |

The high-fidelity interface and application prototype were designed using Figma.

## Technologies Used

- Flutter – Mobile application development
- SharedPreferences – Local data storage
- Material Design – User interface components
- Google Fonts – Application typography
- Figma – UI/UX design and prototyping
- Visual Studio Code – Development environment
- GitHub – Source code management

## Application Workflow

Login → Dashboard → Product Menu → Shopping Cart → Checkout → Payment Selection → Order Confirmation → Order History

For scheduled delivery, customers must provide their delivery address and preferred date and time before confirming the order.

## Data Storage

The application uses SharedPreferences to store customer profiles, order records, payment details, GCash reference numbers, and scheduled delivery information locally.

## Installation and Setup

1. Download or clone the repository.
2. Open the project folder in Visual Studio Code.
3. Ensure that the Flutter SDK is installed.
4. Open the terminal and execute the following commands:

```bash
flutter pub get
flutter analyze
flutter run -d chrome
```

If the required platform folders are missing, run:

```bash
flutter create --platforms=android,web .
```

To run the application on an Android device or emulator:

```bash
flutter run
```

## Project Limitations

This application is an academic prototype that uses local data storage. Authentication, password recovery, payment recording, and scheduled deliveries are demonstration features. Actual payment processing, GCash verification, and live restaurant order management are not integrated.

## Future Enhancements

- Secure user authentication
- Cloud database integration
- Real-time order and delivery tracking
- Online payment integration
- Individual product photographs
- Restaurant management dashboard

## Project Information

**Application Name:** Takoyakiks Mobile Application

**Application Type:** Food Ordering and Scheduled Delivery

**Business Reference:** Takoyakiks Sikatuna Branch

**Development Framework:** Flutter

**Project Category:** Academic Mobile Development Project

## Acknowledgment

This application was developed for educational purposes to demonstrate mobile application development, UI/UX design, local data management, and customer-centered food ordering workflows.