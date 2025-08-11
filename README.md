# Sambag Inventory Manager

A comprehensive Flutter application for managing Sambag inventory and customer tabs, designed for offline use.

## Features

### 📦 Sambag Inventory Management

- **Add/Edit Food Items**: Complete item management with details
- **Photo Support**: Take or select photos for food items
- **Categorization**: Organize items by categories (Fruits, Vegetables, Meat, Dairy, etc.)
- **Stock Tracking**: Monitor quantity and stock levels
- **Price Tracking**: Optional price per unit
- **Date Management**: Purchase date and expiration date tracking
- **Expiry Alerts**: Visual indicators for expired or soon-to-expire items
- **Search**: Find items by name or category
- **Notes**: Add custom notes for each item

### 📋 Tab Manager

- **Customer Tabs**: Create and manage customer tabs
- **Item Addition**: Add products to customer tabs with quantity and pricing
- **Tab Tracking**: Monitor open and settled tabs
- **Settlement**: Mark tabs as paid with settlement date
- **Edit Capability**: Update tab items and customer information
- **History**: View settled tab history

### 🎨 UI/UX Features

- **Bottom Navigation**: Smooth switching between Inventory and Tab Manager
- **Material Design 3**: Modern, clean interface
- **Responsive Design**: Works on various screen sizes
- **Visual Status Indicators**: Color-coded expiry status and tab status
- **Search Functionality**: Quick search across inventory items

### 💾 Offline Capability

- **SQLite Database**: All data stored locally for offline access
- **No Backend Required**: Fully functional without internet connection
- **Data Persistence**: All information saved locally on device

## Technical Stack

- **Framework**: Flutter
- **Database**: SQLite (sqflite package)
- **Image Handling**: image_picker package
- **Date Formatting**: intl package
- **File Storage**: path_provider package

## Project Structure

```
lib/
├── main.dart                     # App entry point
├── models/                       # Data models
│   ├── food_item.dart           # Food item model
│   ├── customer_tab.dart        # Customer tab model
│   └── tab_item.dart            # Tab item model
├── screens/                      # App screens
│   ├── home_screen.dart         # Bottom navigation container
│   ├── inventory_screen.dart    # Sambag inventory list
│   ├── add_edit_food_screen.dart # Add/edit food items
│   ├── tab_manager_screen.dart  # Tab management
│   ├── tab_details_screen.dart  # Individual tab details
│   ├── add_customer_tab_screen.dart # Create new customer tab
│   └── add_tab_item_screen.dart # Add items to tab
├── services/                     # Business logic
│   └── database_service.dart    # SQLite database operations
└── widgets/                      # Reusable components
    └── food_item_card.dart      # Food item display widget
```

## Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- Android Studio or VS Code with Flutter extensions
- Android emulator or physical device

### Installation

1. Clone or download the project
2. Navigate to the project directory:
   ```bash
   cd food_inventory
   ```
3. Get dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

### Database Schema

The app uses SQLite with three main tables:

#### food_items

- id (PRIMARY KEY)
- name, quantity, category
- date_purchased, expiration_date
- notes, image_path, price, stock

#### customer_tabs

- id (PRIMARY KEY)
- customer_name, created_date
- settled_date, is_settled, total_amount

#### tab_items

- id (PRIMARY KEY)
- tab_id (FOREIGN KEY)
- product_name, price, quantity
- total_price, added_date

## Usage

### Managing Sambag Inventory

1. Tap the "+" button to add new items
2. Fill in item details, take photos, set expiry dates
3. Use the search bar to find specific items
4. Tap items to edit or view details
5. Monitor expiry status with color indicators

### Managing Customer Tabs

1. Switch to "Tab Manager" via bottom navigation
2. Create new customer tabs with the "+" button
3. Add items to tabs with pricing and quantities
4. View tab details and manage items
5. Settle tabs when customers pay

## Features in Detail

### Expiry Management

- **Green**: Fresh items (>3 days until expiry)
- **Orange**: Expiring soon (≤3 days)
- **Red**: Expired items

### Tab Status

- **Open Tabs**: Active customer tabs
- **Settled Tabs**: Paid and closed tabs

## Contributing

This is a learning project. Feel free to fork and modify for your needs.

## License

Open source project for educational purposes. This app allows users to add, edit, and delete food items, as well as filter items by category. It provides a user-friendly interface for tracking food items, their quantities, purchase dates, expiration dates, and additional notes.

## Features

- Add new food items with details such as name, quantity, category, purchase date, expiration date, and notes.
- Edit existing food items.
- Delete food items from the inventory.
- Filter food items by category.
- User-friendly interface with responsive design.

## Project Structure

```
food_inventory
├── lib
│   ├── main.dart                  # Entry point of the application
│   ├── models
│   │   └── food_item.dart         # Model representing a food item
│   ├── screens
│   │   ├── inventory_screen.dart   # Screen displaying the list of food items
│   │   └── add_edit_item_screen.dart # Screen for adding/editing food items
│   ├── widgets
│   │   ├── food_item_card.dart     # Widget displaying food item details
│   │   └── category_filter.dart     # Widget for filtering items by category
│   ├── services
│   │   └── storage_service.dart     # Service for data storage and retrieval
│   └── utils
│       └── constants.dart          # Constants used throughout the app
├── assets
│   └── images                      # Directory for image assets
├── test
│   └── widget_test.dart            # Widget tests for the application
├── pubspec.yaml                    # Flutter project configuration file
└── README.md                       # Project documentation
```

## Installation

1. Clone the repository:
   ```
   git clone <repository-url>
   ```
2. Navigate to the project directory:
   ```
   cd food_inventory
   ```
3. Install the dependencies:
   ```
   flutter pub get
   ```

## Usage

To run the application, use the following command:

```
flutter run
```

## Contributing

Contributions are welcome! Please feel free to submit a pull request or open an issue for any suggestions or improvements.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
"# Sambag-Inventory-Manager" 
"# Sambag_Inventory" 
