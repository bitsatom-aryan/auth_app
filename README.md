# 🔐 Rails Authentication System (Devise)

A basic authentication system built using Ruby on Rails and Devise.

---

## 🚀 Features

- User Registration (Sign Up)
- User Login
- User Logout
- Protected Profile Page
- Session-based Authentication
- Redirect after login
- Authorization using Devise helpers

---

## 🛠️ Tech Stack

- Ruby on Rails 8
- PostgreSQL
- Devise Gem
- Ruby 3.4+

---

## 🔐 Authentication Flow

This project uses Devise for authentication:

1. User signs up or logs in
2. Password is encrypted using bcrypt
3. Devise creates a session cookie
4. `current_user` stores logged-in user
5. `before_action :authenticate_user!` protects routes
6. Logout destroys session

---

## 📌 Routes

- `/users/sign_up` → Register
- `/users/sign_in` → Login
- `/profile` → User Profile (Protected)
- `/` → Home Page

---

## 👤 Profile Page

Displays:
- Email of logged-in user
- Account creation date

Only accessible after login.

---

## 🔒 Authorization

Protected using:

```ruby
before_action :authenticate_user!
