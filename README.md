# Base Code (Assessment Version)

This repository includes an assessment-specific version of my Flutter base code, created for an evaluation project for a company I aim to work for.

## Purpose

This version demonstrates my development flow, coding style, UI structure, and architectural decisions using my personal base setup.  
It highlights how I build scalable, maintainable Flutter applications in a real-world context.

## Key Features

### Login Page
- Includes a simple Login Page with email and password validation
- The **Login** button activates only when all fields are valid
- You can enter any valid email and any non-empty password
- Successful login redirects to the Home Page

### Home Page
The Home Page contains two main actions:

#### **1. Trigger API**
- Fetches character data from the **Rick and Morty API**
- Uses a repository layer + Swagger-style models (`SampleRepositoryResponse`, etc.)
- Displays a scrollable list of characters with images
- Each item includes a **More Details** button that expands additional info:
    - Status
    - Gender
    - Origin
    - Location

**Demonstrates:**
- API integration
- Model serialization
- Expandable UI
- BLoC state management

#### **2. Logout**
- Logs the user out
- Redirects back to the Login Page

### Architecture & Code Quality
- Follows the same clean and scalable architecture used in my primary base code
- Uses reusable widgets, proper validation, layered organization, and predictable BLoC state flow

---

If you're reviewing this for assessment purposes, this reflects how I structure, design, and implement the foundation of my production-level Flutter applications.
