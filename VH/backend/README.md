# 🖥️ RetireRight Backend — Vashisht Hackathon 3.0

> **Robust API powering the RetireRight ecosystem.**
> *A Node.js/Express server with MongoDB integration for secure data persistence.*

---

## 📌 Overview

The **RetireRight Backend** provides the data layer for both the web and mobile applications. It handles user authentication, data synchronization, and persistent storage for financial profiles, habits, and gamification progress.

---

## 🛠️ Tech Stack

- **Runtime**: [Node.js](https://nodejs.org/)
- **Framework**: [Express.js](https://expressjs.com/)
- **Database**: [MongoDB](https://www.mongodb.com/) (Atlas)
- **ODM**: [Mongoose](https://mongoosejs.com/)
- **Authentication**: [JSON Web Tokens (JWT)](https://jwt.io/)
- **Security**: `bcryptjs` for password hashing, `cors`, `dotenv`.

---

## 🚀 Getting Started

### Prerequisites
- Node.js installed.
- MongoDB connection string (Atlas or Local).

### Installation
1.  Navigate to the backend directory.

2.  Install dependencies:
    ```bash
    npm install
    ```

3.  Configure environment variables:
    Create an environmental file setup based on the provided template:
    ```env
    PORT=5000
    MONGO_URI=your_mongodb_connection_string
    JWT_SECRET=your_jwt_secret
    ```

4.  Start the server:
    ```bash
    # Development mode
    npm start
    ```

---

## 🏗️ Project Structure
The backend is organized into modular components including controllers for logic, models for database schemas, routes for API endpoints, middleware for security, and utility helpers.

---

## 🔌 API Endpoints (Brief)

| Endpoint | Method | Description |
|---|---|---|
| `/api/auth/register` | POST | Register a new user |
| `/api/auth/login` | POST | Authenticate user & return JWT |
| `/api/profile` | GET/POST | Fetch/Update retirement profile |
| `/api/habits` | GET/POST | Manage daily financial habits |
| `/api/gamification` | GET | Fetch XP and badges |

---
*Developed for Vashisht Hackathon 3.0*
