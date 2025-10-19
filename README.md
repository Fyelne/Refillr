# 🧴 Refillr

> **Refillr** — track your inventory, visualize trends, and never run out again.

Refillr is a modern **inventory and stock management app** built with Flutter.  
It helps you keep track of your products, monitor stock levels, record refills, and visualize everything through a sleek, data-driven dashboard.

---

## ✨ Features

- 📦 **Inventory Tracking** – Manage your products and their stock levels.  
- 🔁 **Refill Logs** – Record and visualize refills over time.  
- 🏷️ **Tag System** – Organize items with custom tags and tag hierarchies.  
- 📊 **Statistics Dashboard** – Interactive charts for stock, trends, and tag relationships.  
- ⚠️ **Low Stock Alerts** – Instantly spot what needs restocking.  
- 💾 **Local Database** – Offline-first with SQLite integration.  

---

## 🧠 Tech Stack

- **Flutter** – UI & cross-platform framework  
- **Provider** – State management  
- **Sqflite** – Local database for offline persistence  
- **fl_chart** – Charts and data visualization  
- **flutter_settings_screens** – User preferences and thresholds  

---

## 🧰 Structure Overview

```md
lib/
├── core/
│ └── utils/ # Utility classes (colors, helpers, etc.)
├── data/
│ ├── models/ # Product, Tag, and RefillLog models
│ ├── providers/ # Database provider (SQLite)
│ └── repositories/ # Data access logic
├── features/
│ ├── product/ # Product CRUD and UI
│ ├── tag/ # Tag management
│ └── stats/ # Dashboard, charts, analytics
└── main.dart # Entry point
```

---

## 🚀 Getting Started

### 1. Clone the repo

```bash
git clone https://github.com/<your-username>/refillr.git
cd refillr
```

### 2. Get dependencies

```bash
flutter pub get
```

### 3. Run the app

```bash
flutter run
```

## References

- [LilyYang](https://lilyyang.work/images/ozharvest_hi_fi.png)
- [Economiq](https://dribbble.com/shots/25782378-Ecomiq-SaaS-E-Commerce-Inventory-Management)
- [Project 365](https://dribbble.com/shots/5395283-Admin-Inventory-Management-App-Day-287-365-Project365)
- [Odama](https://dribbble.com/shots/25005705-Store-Inventory-Dashboard)
- [Mathias Abdissa](https://www.figma.com/community/file/1407978880658431227/inventory-management-system)
