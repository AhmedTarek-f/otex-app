# 🛍️ Otex App

The **Otex App** is a Flutter-based e-commerce application designed to help users browse and filter through various product categories easily and subscribe to premium packages for enhanced visibility and engagement. The app provides a clean shopping experience, advanced filtering, and clear categorization — ensuring users can explore, shop, and manage preferences efficiently.

---

## ✨ Features

### 🏠 Home Screen
- **Categories List** – Browse different product categories.
- **Category Types List** – Explore products by specific types within each category.
- **Products List** – Scroll through available products with prices, images, and offers.

### 🔍 Filter Screen
- **Advanced Filters** – Narrow down your search by:
  - **Location**
  - **Property Type**
  - **Room Count**
  - **Price Range**
  - **Payment Methods**

### 👤 Profile Screen
- **Available Packages** – View and subscribe to different advertising packages:
  - 🟤 **Basic**: Standard 30-day visibility.
  - 🔵 **Extra**: Priority listing & increased visibility.
  - 💎 **Plus**: Featured listing with premium placement and reach.
- **Package Benefits**:
  - Extend ad duration.
  - Highlight listings.
  - Boost views and engagement.
 
## 🧪 Testing
The project includes **unit testing** and **widget testing** to ensure stability and maintainability.

### 🏠 Home Screen Tests
- **Unit Tests**: Verify the correctness of business logic.  
- **Widget Tests**: Validate UI components and their interactions on the Home Screen.

---

## 🛠️ Technologies Used

- **Flutter**: Cross-platform UI toolkit.  
- **SQLite**: Local database for efficient offline data storage.  
- **Bloc / Cubit (MVI Pattern)**: Structured state management with clear separation of concerns.  
- **Clean Architecture**: Ensures scalability, maintainability, and testability.  
- **Repository Pattern**: Abstraction layer for clean data flow.  
- **Dependency Injection**: Enhances modularity and testing.  

---

## 📂 Project Structure
```bash
lib/
├── data/
│   └── data_source/        # Local/remote data sources & implementations
│   └── models/             # Data models
│   └── repositories/       # Repository implementations
├── domain/
│   └── entities/           # Domain entities
│   └── repositories/       # Repository contracts
│   └── usecases/           # Business logic use cases
├── presentation/
│   └── views/              # UI screens & widgets
│   └── view_models/        # Bloc/Cubit state management files

```

---

## 🛠️ Setup Instructions

### 1.Clone the repository
```bash
git clone https://github.com/AhmedTarek-f/otex-app.git
```
### 2.Navigate into the project directory
```bash
cd otex-app
```
### 3.Install dependencies
```bash
flutter pub get
```
### 4.Run the app
```bash
flutter run
```

---

## Screenshots 📸

<img src="https://github.com/user-attachments/assets/02d5bed5-0a86-49c3-a61a-5a630d8c5aaa" alt="Screenshot 1" width="300"/>
<img src="https://github.com/user-attachments/assets/6c1dd60b-9504-4917-8c44-89b6fb2e5abc" alt="Screenshot 2" width="300"/>
<img src="https://github.com/user-attachments/assets/6e81d75f-979c-4505-8b03-4c9fb24b99d3" alt="Screenshot 3" width="300"/>
<img src="https://github.com/user-attachments/assets/d9660c90-1961-4c2b-a2f8-c3be05d601e5" alt="Screenshot 4" width="300"/>
<img src="https://github.com/user-attachments/assets/77e97f29-bd27-49d6-add9-db772f8a2ddf" alt="Screenshot 5" width="300"/>

---

## Download 📥

Get the Otex app on your device:

- [Download for Android](https://drive.google.com/file/d/1_l0MdFFWEYTKanyNWw1r4d7gZkKs6Y6x/view?usp=sharing).
