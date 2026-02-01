# Chit Fund Management App Blueprint

## Overview

This document outlines the architecture and implementation of a comprehensive Chit Fund Management application built with Flutter and Firebase. The app provides a platform for customers, agents, and admins to manage chit fund activities seamlessly.

## Features

*   **Role-Based Authentication:** Secure login and registration for customers, agents, and admins.
*   **Customer Dashboard:** Allows customers to view their profile, manage chit fund subscriptions, and participate in auctions.
*   **Agent Dashboard:** Enables agents to manage their assigned customers and track their performance.
*   **Admin Dashboard:** Provides administrators with full control over the application, including user management and chit fund creation.
*   **Real-time Auctions:** A live auction screen where customers can place bids on chit funds.
*   **Payment Gateway Integration:** Secure payment processing using Razorpay.

## Project Structure

The project follows a feature-first architectural pattern, with each feature encapsulated in its own directory. The core components are organized as follows:

```
lib
├── src
│   ├── core
│   │   ├── presentation
│   │   │   └── routes
│   │   │       └── app_router.dart
│   │   └── services
│   ├── features
│   │   ├── admin
│   │   ├── agent
│   │   ├── auth
│   │   ├── chit_fund
│   │   └── customer
│   └── main.dart
└── ...
```

## Implementation Details

### Authentication

The authentication flow is managed using Firebase Authentication and Riverpod for state management. The `AuthRepository` class handles user creation, login, and session management. The UI is updated reactively based on the authentication state.

### User Roles

The application supports three user roles: customer, agent, and admin. User roles are stored in Firestore and are used to control access to different features of the application. The `AppRouter` uses the user's role to navigate them to the appropriate dashboard after login.

### Chit Fund Auctions

The real-time auction feature is built using Firestore's real-time database capabilities. The `ChitFundRepository` class provides a stream of bids for a given chit group, and the `AuctionScreen` displays the bids in real-time. Customers can place bids, and the UI is updated instantly.

### Payment Processing

Payment processing is handled by the Razorpay payment gateway. The `razorpay_flutter` package is used to integrate the payment flow into the application. The `PaymentScreen` allows users to make payments for their chit fund subscriptions securely.
