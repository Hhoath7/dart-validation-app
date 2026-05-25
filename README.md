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
*(Insert your screenshots here before submission by dragging and dropping them into GitHub or providing local paths)*