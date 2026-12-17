# 🚇 Metro HCMC -- Digital Ticketing Platform

> A multi-platform metro ticketing system for Ho Chi Minh City Metro, featuring mobile ticket purchase, PayOS payment integration, QR-based ticket validation, and an admin dashboard for transit operations.

## 📌 Overview

Metro HCMC is a digital ticketing platform designed for urban rail transportation. The system allows passengers to purchase metro tickets through a mobile app, complete payments through PayOS, view QR-based tickets, and validate tickets through a dedicated scanner app used by station inspectors.

The project consists of **4 coordinated applications**:

- **Backend API** for authentication, ticketing, payment, scanner validation, and admin operations
- **Admin Dashboard** for metro operators to manage stations, routes, ticket products, reports, and users
- **Passenger Mobile App** for buying tickets, viewing QR tickets, and using an interactive metro map
- **Scanner Mobile App** for inspectors to scan QR codes and simulate station check-in/check-out validation

---

## 📂 Project Structure

| Component | Description | Tech Stack | Directory |
|-----------|-------------|------------|-----------|
| Backend API | REST API for tickets, payments, scanner validation, admin operations, and batch jobs | Node.js, Express, PostgreSQL, PayOS | **[metroHcmc---web-service](./metroHcmc---web-service)** |
| Admin Dashboard | Web dashboard for managing stations, ticket products, reports, users, and system data | React, Vite, TypeScript, Ant Design | **[metroHcmc---Admin](./metroHcmc---Admin)** |
| Passenger Mobile App | Mobile app for ticket purchase, payment, QR ticket display, and metro map features | React Native, Expo, TypeScript | **[metroHcmc---appMobile](./metroHcmc---appMobile)** |
| Scanner Mobile App | Mobile app for station inspectors to scan and validate QR tickets | React Native, Expo, expo-camera | **[metro-scanner-app](./metro-scanner-app)** |

---

## ✨ Key Features

- **Multi-platform architecture** with backend API, admin web dashboard, passenger mobile app, and scanner mobile app
- **Ticket purchasing flow** for single-ride tickets and multi-day pass tickets
- **PayOS payment integration** with webhook verification, payment status handling, mobile deep-link redirects, and demo payment mode
- **QR-based ticket validation** using a dedicated scanner app with camera-based barcode scanning
- **Ticket lifecycle state machine** implemented with PostgreSQL stored procedures
- **Check-in/check-out simulation** for station gate validation
- **Interactive metro map** with GPS-based nearest station detection and route visualization
- **Admin dashboard** for managing metro lines, stations, fare rules, ticket products, customers, reports, and audit logs
- **Batch jobs** for automated ticket activation, expiration, and cleanup of unpaid tickets
- **Role-based access control** for Customer, Admin, and Inspector users

---

## 📸 Demo Screenshots

### 📱 Passenger Mobile App (`metroHcmc---appMobile`)

<table>
  <tr>
    <td align="center" width="25%">
      <img src="./docs/screenshots/mobile-login.png" alt="Mobile Login & Biometrics" width="195" /><br />
      <sub><b>Login &amp; FaceID / Biometrics</b></sub>
    </td>
    <td align="center" width="25%">
      <img src="./docs/screenshots/mobile-home.png" alt="Passenger Home Screen" width="195" /><br />
      <sub><b>Home &amp; Notifications</b></sub>
    </td>
    <td align="center" width="25%">
      <img src="./docs/screenshots/mobile-buy-ticket.png" alt="Buy Ticket Screen" width="195" /><br />
      <sub><b>Pass &amp; Single-Ride Tickets</b></sub>
    </td>
    <td align="center" width="25%">
      <img src="./docs/screenshots/mobile-order-confirm.png" alt="Order Confirmation & PayOS" width="195" /><br />
      <sub><b>Checkout, Promo &amp; PayOS</b></sub>
    </td>
  </tr>
  <tr>
    <td align="center" colspan="4">
      <table>
        <tr>
          <td align="center" width="33%">
            <img src="./docs/screenshots/mobile-ticket-qr.png" alt="QR Ticket Wallet" width="205" /><br />
            <sub><b>My Tickets &amp; Active QR Code</b></sub>
          </td>
          <td align="center" width="33%">
            <img src="./docs/screenshots/mobile-metro-map.png" alt="Interactive Metro Line 1 Map" width="205" /><br />
            <sub><b>Interactive Metro Map &amp; GPS</b></sub>
          </td>
          <td align="center" width="33%">
            <img src="./docs/screenshots/mobile-account.png" alt="Passenger Account & Profile" width="205" /><br />
            <sub><b>Account Profile &amp; Security</b></sub>
          </td>
        </tr>
      </table>
    </td>
  </tr>
</table>

### 📷 Inspector Scanner App (`metro-scanner-app`)

<table>
  <tr>
    <td align="center" width="50%">
      <img src="./docs/screenshots/scanner-home.png" alt="Scanner Inspector Home" width="235" /><br />
      <sub><b>Inspector Dashboard</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="./docs/screenshots/scanner-qr-valid.png" alt="QR Ticket Validation Scanner" width="235" /><br />
      <sub><b>Live QR Scan &amp; Gate Check-In Validation</b></sub>
    </td>
  </tr>
</table>

### 🖥️ Admin Dashboard (`metroHcmc---Admin`) &amp; Backend API

<table>
  <tr>
    <td align="center" width="50%">
      <img src="./docs/screenshots/admin-dashboard.png" alt="Admin Overview Dashboard" width="100%" /><br />
      <sub><b>System Overview, Realtime KPIs &amp; Audit Logs</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="./docs/screenshots/admin-statistics.png" alt="Admin Revenue & Traffic Analytics" width="100%" /><br />
      <sub><b>Revenue Trends, Ticket Distribution &amp; Station Traffic</b></sub>
    </td>
  </tr>
</table>

<details>
<summary>🔍 View more Admin Management, System Map &amp; Swagger API Screenshots (6 screens)</summary>

<br />

<table>
  <tr>
    <td align="center" width="50%">
      <img src="./docs/screenshots/admin-station-map.png" alt="Admin Full Metro System Map" width="100%" /><br />
      <sub><b>Interactive Metro System Overview Map (14 Stations)</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="./docs/screenshots/admin-stations.png" alt="Station Management" width="100%" /><br />
      <sub><b>Metro Line 1 Station Management</b></sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <img src="./docs/screenshots/admin-tickets.png" alt="Ticket Products & Fare Rules" width="100%" /><br />
      <sub><b>Ticket Products &amp; Fare Rules Configuration</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="./docs/screenshots/admin-customers.png" alt="Customer Management" width="100%" /><br />
      <sub><b>Customer Management &amp; Ride History</b></sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <img src="./docs/screenshots/admin-promotions.png" alt="Promotions & Giftcodes" width="100%" /><br />
      <sub><b>Promotions &amp; Giftcode Campaigns</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="./docs/screenshots/swagger-api.png" alt="Swagger OpenAPI Documentation" width="100%" /><br />
      <sub><b>Backend REST API Documentation (Swagger / OpenAPI 3.0)</b></sub>
    </td>
  </tr>
</table>

</details>

---

## 🧰 Tech Stack

| Layer | Technologies |
|------|--------------|
| Backend | Node.js, Express.js, PostgreSQL, PayOS SDK |
| Database | PostgreSQL, raw SQL, stored procedures |
| Admin Web | React, Vite, TypeScript, Ant Design, Recharts |
| Mobile Apps | React Native, Expo, TypeScript |
| Scanner | expo-camera, QR/barcode scanning |
| Maps | react-native-maps, Leaflet |
| Payment | PayOS, webhook verification, mobile deep links |
| Scheduling | node-cron |
| API Documentation | Swagger / OpenAPI |

---

## 🏗️ System Architecture

```mermaid
flowchart LR
    Passenger["Passenger Mobile App\nReact Native + Expo"] -->|REST API| API["Backend API\nNode.js + Express"]
    Scanner["Scanner Mobile App\nReact Native + expo-camera"] -->|Scan QR / Validate Ticket| API
    Admin["Admin Dashboard\nReact + Vite + Ant Design"] -->|Admin REST API| API

    API --> DB[(PostgreSQL\nStored Procedures)]
    API --> PayOS["PayOS Payment Gateway"]
    API --> Cron["node-cron\nBatch Jobs"]

    Passenger -->|Payment Redirect / Deep Link| PayOS
```

---

## 🎫 Core Business Flow

```mermaid
sequenceDiagram
    participant User as Passenger App
    participant API as Backend API
    participant DB as PostgreSQL
    participant PayOS as PayOS
    participant Scanner as Scanner App

    User->>API: Select ticket and create order
    API->>DB: Create ticket with NEW status
    User->>API: Create payment request
    API->>PayOS: Generate checkout URL
    PayOS-->>User: Redirect to payment page
    PayOS->>API: Send payment webhook
    API->>DB: Confirm payment and update ticket
    User->>User: Display QR ticket
    Scanner->>API: Scan QR code
    API->>DB: Validate ticket state
    DB-->>API: Return validation result
    API-->>Scanner: Show success/failure response
```

---

## 🔁 Ticket Lifecycle

The ticket lifecycle is managed through PostgreSQL stored procedures to keep validation logic consistent and centralized.

```mermaid
stateDiagram-v2
    [*] --> NEW: Ticket created
    NEW --> ACTIVE: Pass ticket activated
    NEW --> USED: Single-ride ticket scanned
    ACTIVE --> EXPIRED: Validity period ended
    USED --> [*]
    EXPIRED --> [*]
    NEW --> CANCELLED: Payment cancelled
    CANCELLED --> [*]
```

### Lifecycle Highlights

- Single-ride tickets transition from `NEW` to `USED` after successful validation
- Pass tickets transition from `NEW` to `ACTIVE` and remain valid until expiration
- Expired, used, or cancelled tickets are rejected during validation
- Each scan creates validation records and audit logs
- Batch jobs automatically activate, expire, and clean up tickets when needed

---

## 💳 Payment Flow

The system integrates **PayOS** for ticket payment processing.

```mermaid
flowchart TD
    A["User confirms ticket order"] --> B["Backend creates payment record\nPENDING"]
    B --> C["Backend creates PayOS checkout URL"]
    C --> D["User pays through PayOS"]
    D --> E["PayOS sends webhook to Backend"]
    E --> F["Backend verifies webhook signature"]
    F --> G{"Payment valid?"}
    G -->|Yes| H["Update payment status to SUCCESS"]
    G -->|No| I["Mark payment as FAILED or reject callback"]
    H --> J["Enable ticket usage"]
    J --> K["Mobile app displays QR ticket"]
```

Key implementation details:

- PayOS SDK configuration
- HMAC-SHA256 webhook verification
- Payment status handling: `PENDING`, `SUCCESS`, `FAILED`
- Mobile deep-link redirects after payment
- Demo payment mode for development and testing
- Idempotent confirmation handling to avoid duplicate payment processing

---

## 📱 My Contributions

My confirmed contributions focused on the core passenger ticketing, payment, QR validation, and map features.

### Backend

- Authored PostgreSQL stored procedures for ticket creation, payment confirmation, and ticket validation
- Implemented ticket lifecycle logic for `NEW`, `ACTIVE`, `USED`, `EXPIRED`, and `CANCELLED` states
- Built REST API endpoints for ticket creation, payment processing, and scanner validation
- Integrated PayOS payment gateway with webhook verification and mobile redirect handling
- Implemented batch jobs using `node-cron` for ticket activation, expiration, and unpaid ticket cleanup

### Passenger Mobile App

- Developed the end-to-end ticket purchasing flow
- Built station selection, order confirmation, payment handling, and payment success screens
- Implemented QR ticket display and ticket history views
- Built an interactive metro map with GPS-based nearest station detection

### Scanner Mobile App

- Built the scanner app from scratch
- Implemented QR scanning using `expo-camera`
- Added station selection and check-in/check-out simulation
- Integrated scanner validation with the backend API
- Added visual feedback, haptic feedback, and automatic reset after each scan

---

## 🚀 Getting Started

This is a monorepo containing all components. You can run each component by navigating to its respective folder.

Recommended setup order:

1. **Start Database**: Set up and run your PostgreSQL database.
2. **Start Backend API**: Navigate to [metroHcmc---web-service](./metroHcmc---web-service) and run the server.
3. **Start Admin Dashboard**: Navigate to [metroHcmc---Admin](./metroHcmc---Admin) and run the client.
4. **Start Passenger Mobile App**: Navigate to [metroHcmc---appMobile](./metroHcmc---appMobile) and start the Expo project.
5. **Start Scanner Mobile App**: Navigate to [metro-scanner-app](./metro-scanner-app) and start the Expo project.

---

## ⚠️ Security Notes

Before making the repositories public, make sure the following files and values are not committed:

- `.env`
- Database URLs
- PayOS credentials
- JWT or session secrets
- API keys
- Private certificates
- Real user data
- Admin account credentials

Use `.env.example` files instead of real environment files.

---

## 👥 Team Project Notice

This was a team project. My main ownership covered:

- Ticket purchasing flow
- PayOS payment integration
- QR-based ticket validation
- Scanner mobile app
- PostgreSQL ticket lifecycle logic
- Interactive metro map features

Other modules such as authentication, face authentication, gift code/promotion management, and admin dashboard pages were implemented by other team members.

---

## 📄 License

Academic project for learning and portfolio purposes.