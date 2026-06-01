# Hardware Shop - Inventory Management App

A complete Flutter + Dart inventory management application for hardware shops, built with MVC architecture and fully offline local storage.

## Features

- **Complete Offline Support**: All data stored locally on device using SharedPreferences
- **MVC Architecture**: Clean separation of models, controllers, and views
- **Inventory Tracking**: Add, edit, delete, and adjust product quantities
- **Red Zone Alerts**: Automatic warnings when stock falls below minimum threshold
- **Stock Status Indicators**: Color-coded alerts (Red = Critical, Amber = Low Stock)
- **Real-time Statistics**: Total products, red zone count, and inventory value
- **Search & Filter**: Find products by name or category instantly
- **Tab Navigation**: Switch between "All Products" and "Red Zone" views
- **Material 3 Design**: Modern, clean, and intuitive UI

## Project Structure

```
lib/
├── main.dart                          # App entry point with Provider setup
├── models/
│   └── product_model.dart             # Product entity with serialization
├── controllers/
│   └── product_controller.dart        # Business logic and state management
├── views/
│   ├── home_screen.dart               # Main screen with tabs and search
│   ├── add_edit_product_screen.dart   # Form for adding/editing products
│   └── widgets/
│       ├── product_card.dart          # Individual product card widget
│       └── stats_bar.dart             # Statistics display widget
└── utils/
    └── local_storage.dart             # Local data persistence
```

## Data Model

### Product
- **id**: Unique identifier (UUID v4)
- **name**: Product name (required)
- **category**: Hardware, Electrical, Plumbing, Tools, Paint, Fasteners, Other
- **price**: Unit price in Rs (required, >= 0)
- **quantity**: Current stock quantity
- **minQuantity**: Red zone threshold (stock alert level)
- **unit**: Measurement unit (pcs, kg, meter, liter, box, bundle)

### Computed Properties
- `isRedZone`: True if quantity <= minQuantity
- `isAmberZone`: True if quantity is between minQuantity and minQuantity * 1.5

## Controller Methods

### Data Management
- `loadProducts()`: Load products from local storage
- `addProduct(Product)`: Add new product
- `updateProduct(Product)`: Update existing product
- `deleteProduct(String id)`: Delete product by ID
- `adjustQuantity(String id, int delta)`: Increment/decrement quantity

### Getters
- `allProducts`: List of all products
- `redZoneProducts`: List of products in red zone
- `totalProducts`: Count of unique SKUs
- `redZoneCount`: Count of red zone products
- `totalInventoryValue`: Sum of (price × quantity)
- `searchProducts(String query)`: Filter by name or category

## Getting Started

### Prerequisites
- Flutter SDK (latest stable)
- Dart 3.0+

### Installation

1. Navigate to the project directory:
```bash
cd hardware_shop
```

2. Get dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Sample Data

The app initializes with three sample products on first launch:

1. **3 inch Nails**
   - Category: Fasteners
   - Price: Rs 120
   - Quantity: 45 kg
   - Min Quantity: 20 kg

2. **Electrical Wire 2.5mm**
   - Category: Electrical
   - Price: Rs 850
   - Quantity: 4 meter
   - Min Quantity: 10 meter

3. **PVC Pipe 1 inch**
   - Category: Plumbing
   - Price: Rs 300
   - Quantity: 3 pcs
   - Min Quantity: 15 pcs

## State Management

This app uses the **Provider** pattern with `ChangeNotifier` for state management:

```dart
ChangeNotifierProvider(
  create: (_) => ProductController(),
  child: MaterialApp(...),
)
```

All UI updates are automatically triggered when the controller's `notifyListeners()` is called after data mutations.

## Local Storage

Data is persisted using **SharedPreferences**:
- Products are stored as a JSON list
- Auto-save triggers after every CRUD operation
- No internet connection required
- Data persists across app sessions

## UI Components

### Home Screen
- AppBar with shop name and info icon
- Statistics bar showing key metrics
- TabBar for switching views
- Search bar with real-time filtering
- FloatingActionButton for adding products

### Product Card
- Product details (name, category, price, quantity)
- Visual alerts (red/amber borders and chips)
- Action buttons: Edit, +, -, Delete
- Quantity displayed with unit
- Delete confirmation dialog

### Stats Bar
- Total Products metric card (blue)
- Red Zone count metric card (red)
- Total Inventory Value metric card (green)

### Add/Edit Form
- Product name (required)
- Category dropdown (7 options)
- Price input (must be >= 0)
- Quantity input (must be >= 0)
- Min Quantity input (must be >= 1)
- Unit dropdown (6 options)
- Validation for all fields
- Save and Cancel buttons

## Null Safety

The entire app uses **sound null safety** with all variables properly annotated.

## Design System

- **Primary Color**: Blue
- **Success Color**: Green
- **Warning Color**: Amber
- **Danger Color**: Red
- **Material 3**: Full Material 3 support with dynamic color theming

## Error Handling

- Form validation for all inputs
- Graceful error handling in data operations
- User-friendly error messages
- Confirmation dialogs for destructive actions

## Future Enhancements

Possible improvements:
- Cloud backup functionality
- CSV/PDF export of inventory
- Barcode scanning
- Product images
- Purchase history tracking
- Supplier management
- Multi-user support with cloud sync

## License

This project is provided as-is for educational and commercial use.

## Support

For issues or feature requests, please create an issue in the repository.
