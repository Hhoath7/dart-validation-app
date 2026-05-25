# Flutter Multi-Screen App - Extension 1

## Overview
This branch adds full CRUD (Create, Read, Update, Delete) capabilities to the existing Flutter application by integrating a REST API. The architecture strictly separates API service logic from the UI state.

## API Used
**JSONPlaceholder**: A free fake REST API used for testing and development.
* Base URL: `https://jsonplaceholder.typicode.com/posts` (Posts endpoint mapped to Courses).

## Reference Documentation Followed
* [JSONPlaceholder Official Guide](https://jsonplaceholder.typicode.com/guide)

## Branch Details
* **Branch Name:** `feature/course-api-integration`

## Features Implemented
1. **Read (GET):** Fetches the course list and handles Loading/Success/Error states.
2. **Create (POST):** Form adds a new course and reflects in the UI state immediately.
3. **Update (PUT):** Pre-fills existing data in the dialog box and updates the specific index upon success.
4. **Delete (DELETE):** Prompts a confirmation dialog before sending the delete request and removing the item from the list.

## Screenshots
<img width="771" height="417" alt="register" src="https://github.com/user-attachments/assets/ffe239c6-09ea-4ccd-8663-41b35a2e2f23" />
<img width="772" height="236" alt="login" src="https://github.com/user-attachments/assets/463e7d5b-8c59-499b-bc3a-476149a010c8" />
<img width="773" height="346" alt="Course API dashboard" src="https://github.com/user-attachments/assets/23bc5880-e384-4972-9f81-cab5b9a05743" />
<img width="768" height="452" alt="Add course" src="https://github.com/user-attachments/assets/95d6f841-4f48-4c4b-8d8f-d439c02b31b0" />




