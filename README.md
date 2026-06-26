# Flutter CRUD API Integration: Offline-First Extension

This repository contains the extended Flutter application demonstrating offline data persistence, clean architecture, and advanced state management.

## 🏗️ Architecture Explanation
This application follows a **Clean Architecture** approach utilizing the **Repository Pattern** to ensure a strict separation of concerns:
* **UI Layer:** Displays data and listens to state changes. Contains zero business logic.
* **State Management (Provider):** Mediates between the UI and the Repository. Handles all UI states (Loading, Success, Error).
* **Repository Layer:** The "brain" of the app. It decides whether to fetch live data from the API Service or cached data from the Local Database based on network availability.
* **Service Layer:** The API service strictly handles external HTTP requests, while the local storage service (Hive) handles reading/writing local data.

**Data Flow:** `UI` ➔ `Provider` ➔ `Repository` ➔ `API Service` OR `Local Database`

## 🧠 Offline and State Management Approach
**Offline Strategy:** The application acts "Offline-First" by default when the network drops. The `CourseRepository` attempts an API call; if a network exception occurs, it intercepts the error and instantly retrieves the latest synchronized payload from the local Hive database. 

**State Management Approach:**
`Provider` was selected to replace basic `setState`. It centralizes the application state, managing asynchronous operations cleanly. It implements **Optimistic UI Updates** by immediately updating the local list during a deletion event and reverting the change only if the backend API returns an error, ensuring a highly responsive user experience.

## 🛠️ Tools and Packages Used
* **State Management:** `provider` (Scalable and separates UI from logic)
* **Local Storage:** `hive` & `hive_flutter` (Lightweight, lightning-fast NoSQL database)
* **Network Requests:** `http` (Standard package for REST API communication)
* **Path Generation:** `path_provider` (Required for Hive directory mapping)

## 🌿 Branch Name
All development for this assignment was completed on the dedicated branch:
`feature/offline-cache-and-state-manangement`

## 📸 Screenshots


## 📸 Screenshots

![Online Mode](image.png)

![Offline Mode](image-1.png)

---
**Developer:** Hafsa Hoath | Software Engineering