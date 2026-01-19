# CarRent - Premium Car Rental App

A modern, visually stunning car rental booking application built with Flutter. Features a glassmorphism UI design with smooth user experience and full responsiveness for all device types.

## Features

### Core Features
- **User Authentication** - Login and Signup with local storage persistence
- **Session Management** - Auto-login using SharedPreferences
- **Car Catalog** - Browse 8 premium cars with detailed information
- **Car Details** - View specifications, features, pricing, and availability
- **Booking System** - Complete booking flow with date and location selection
- **Booking Confirmation** - Summary page with booking details and receipt

### UI/UX Features
- **Glassmorphism Design** - Modern frosted glass effect throughout the app
- **Dark Theme** - Eye-friendly dark color scheme with purple/teal accents
- **Gradient Backgrounds** - Beautiful gradient transitions
- **Fully Responsive** - Adapts to mobile, tablet, and desktop screens
- **Splash Screen** - Animated loading screen with auto-login check
- **Image Fallbacks** - Graceful handling of network image failures

### New Features Added
- **Signup Page** - Complete user registration with validation
- **Local Storage** - SharedPreferences for persistent user data
- **Responsive Utils** - Helper class for adaptive layouts
- **Grid/List Toggle** - Automatic grid layout on tablets/desktop
- **Social Login UI** - Google and Apple sign-in buttons (UI ready)

## Tech Stack

| Technology | Purpose |
|------------|---------|
| **Flutter** | Cross-platform UI framework |
| **Dart** | Programming language |
| **Riverpod** | State management |
| **SharedPreferences** | Local data persistence |
| **Google Fonts** | Typography (Poppins) |
| **intl** | Date formatting |

## Project Structure

```
lib/
├── main.dart                    # App entry point with initialization
│
├── data/
│   └── mock_data.dart           # Mock car data & locations
│
├── models/
│   ├── car_model.dart           # Car data model
│   ├── booking_model.dart       # Booking data model
│   └── user_model.dart          # User data model
│
├── providers/
│   ├── auth_provider.dart       # Authentication with local storage
│   ├── car_provider.dart        # Car list & selection state
│   └── booking_provider.dart    # Booking form & history state
│
├── screens/
│   ├── splash_screen.dart       # Animated splash with auto-login
│   ├── login_screen.dart        # Login page (responsive)
│   ├── signup_screen.dart       # Registration page (responsive)
│   ├── car_list_screen.dart     # Car catalog (grid/list adaptive)
│   ├── car_detail_screen.dart   # Car details page
│   ├── booking_form_screen.dart # Booking form page
│   └── booking_confirmation_screen.dart # Confirmation page
│
├── services/
│   └── local_storage_service.dart # SharedPreferences wrapper
│
├── utils/
│   └── responsive.dart          # Responsive design utilities
│
├── theme/
│   ├── app_colors.dart          # Color palette definitions
│   └── app_theme.dart           # App-wide theme configuration
│
└── widgets/
    ├── glass_container.dart     # Reusable glass card widget
    ├── glass_button.dart        # Glass-style button widget
    ├── glass_text_field.dart    # Glass-style input field
    ├── glass_dropdown.dart      # Glass-style dropdown
    ├── car_card.dart            # Car list item card
    └── gradient_background.dart # Gradient background wrapper
```

## Responsive Design

The app uses a custom `Responsive` utility class for adaptive layouts:

```dart
// Device type detection
Responsive.isMobile(context)   // < 600px
Responsive.isTablet(context)   // 600px - 1200px
Responsive.isDesktop(context)  // > 1200px

// Responsive sizing
Responsive.fontSize(context, 16)      // Adaptive font size
Responsive.padding(context)           // Adaptive padding
Responsive.spacing(context)           // Adaptive spacing
Responsive.iconSize(context)          // Adaptive icon size
Responsive.borderRadius(context)      // Adaptive border radius
Responsive.gridColumns(context)       // Grid columns based on width
```

### Breakpoints
| Device | Width | Layout |
|--------|-------|--------|
| Mobile | < 600px | Single column list |
| Tablet | 600-1200px | 2 column grid |
| Desktop | > 1200px | 3 column grid |

## Local Storage (SharedPreferences)

### LocalStorageService Methods

```dart
// Initialize (call in main.dart)
await LocalStorageService.init();

// User session
LocalStorageService.saveUser(user);
LocalStorageService.getUser();
LocalStorageService.isLoggedIn();
LocalStorageService.clearUser();

// User registration
LocalStorageService.registerUser(name, email, password);
LocalStorageService.validateLogin(email, password);
LocalStorageService.emailExists(email);
LocalStorageService.getRegisteredUsers();
```

## State Management (Riverpod)

### Providers Used

```dart
// Authentication (with local storage)
final authProvider = StateNotifierProvider<AuthNotifier, User?>

// Car Data
final carsProvider = Provider<List<Car>>
final availableCarsProvider = Provider<List<Car>>
final selectedCarProvider = StateProvider<Car?>
final carByIdProvider = Provider.family<Car?, String>

// Booking
final bookingFormProvider = StateNotifierProvider<BookingFormNotifier, BookingFormState>
final currentBookingProvider = StateProvider<Booking?>
final bookingsProvider = StateNotifierProvider<BookingsNotifier, List<Booking>>
```

## Reusable Widgets

### GlassContainer
Glassmorphism container with blur effect and border.

```dart
GlassContainer(
  padding: EdgeInsets.all(16),
  borderRadius: 20,
  blur: 10,
  opacity: 0.1,
  child: YourWidget(),
)
```

### GlassButton
Gradient button with glass effect and loading state.

```dart
GlassButton(
  text: 'Book Now',
  icon: Icons.calendar_today,
  isLoading: false,
  onPressed: () {},
)
```

### GlassTextField
Input field with glass styling and validation.

```dart
GlassTextField(
  controller: controller,
  hintText: 'Enter your name',
  prefixIcon: Icons.person,
  validator: (value) => value!.isEmpty ? 'Required' : null,
)
```

### GlassDropdown
Dropdown selector with glass styling.

```dart
GlassDropdown<String>(
  value: selectedValue,
  items: ['Option 1', 'Option 2'],
  hintText: 'Select option',
  itemLabel: (item) => item,
  onChanged: (value) {},
)
```

## Color Palette

| Color | Hex | Usage |
|-------|-----|-------|
| Primary | `#6C63FF` | Buttons, accents, highlights |
| Secondary | `#3F3D56` | Secondary elements |
| Background | `#0F0F1E` | Main background |
| Card | `#1A1A2E` | Card backgrounds |
| Success | `#4CAF50` | Available status |
| Error | `#FF5252` | Error states |

## Getting Started

### Prerequisites
- Flutter SDK (3.8.0 or higher)
- Dart SDK (3.8.0 or higher)
- Android Studio / VS Code

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd car_booking_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Build for Production

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

## Mock Data

The app includes 8 pre-configured cars:

| Brand | Model | Price/Day | Seats | Fuel |
|-------|-------|-----------|-------|------|
| Tesla | Model S | $150 | 5 | Electric |
| BMW | M4 Competition | $200 | 4 | Petrol |
| Audi | A6 | $120 | 5 | Diesel |
| Mercedes | C-Class | $130 | 5 | Hybrid |
| Porsche | 911 Carrera | $350 | 2 | Petrol |
| Land Rover | Range Rover Sport | $180 | 7 | Diesel |
| Toyota | Camry | $65 | 5 | Hybrid |
| Ford | Mustang GT | $140 | 4 | Petrol |

## Authentication Flow

### First Time User
1. Open app → Splash Screen
2. Auto-redirect to Login Screen
3. Click "Sign Up" → Registration
4. Fill form → Submit → Auto-login → Car List

### Returning User (Registered)
1. Open app → Splash Screen
2. Check local storage → User found
3. Auto-redirect to Car List

### Login
1. Enter registered email/password
2. Validate against local storage
3. Save session → Navigate to Car List

## Demo Credentials

**Option 1: Register a new account**
- Fill in the signup form with any valid details

**Option 2: Quick demo (if no users registered)**
- Email: `demo@test.com`
- Password: `1234` (minimum 4 characters)

## Dependencies

```yaml
dependencies:
  flutter_riverpod: ^2.5.1       # State management
  shared_preferences: ^2.3.4    # Local storage
  intl: ^0.19.0                 # Date formatting
  google_fonts: ^6.2.1          # Custom typography
  cupertino_icons: ^1.0.8       # iOS-style icons
```

## Architecture

The app follows a clean architecture pattern:

```
┌─────────────────────────────────────────┐
│              UI Layer                    │
│  (Screens & Widgets)                     │
├─────────────────────────────────────────┤
│           State Layer                    │
│  (Riverpod Providers)                    │
├─────────────────────────────────────────┤
│          Service Layer                   │
│  (LocalStorageService)                   │
├─────────────────────────────────────────┤
│           Data Layer                     │
│  (Models & Mock Data)                    │
└─────────────────────────────────────────┘
```

## App Screens

### 1. Splash Screen (NEW)
- Animated logo appearance
- Loading indicator
- Auto-login check
- Smooth transition to next screen

### 2. Login Screen
- App logo with branding
- Email and password fields
- Form validation
- Social login buttons (UI ready)
- Link to signup page
- Responsive layout

### 3. Signup Screen (NEW)
- Full name, email, password fields
- Password confirmation
- Terms & conditions checkbox
- Social signup buttons (UI ready)
- Link to login page
- Form validation
- Responsive layout

### 4. Car List Screen
- User greeting header
- Logout button
- Search bar (UI ready)
- Stats cards (Total cars, Available, Rating)
- Adaptive layout (List on mobile, Grid on tablet/desktop)
- Car cards with full details

### 5. Car Detail Screen
- Large car image
- Brand and model info
- Availability status
- Rating and price display
- Specifications section
- Description
- Features list with chips
- Book Now button

### 6. Booking Form Screen
- Car summary card
- Customer name input
- Date pickers (Pickup & Drop-off)
- Location dropdowns
- Dynamic price calculation
- Confirm booking button

### 7. Booking Confirmation Screen
- Success icon with animation
- Booking ID
- Vehicle details
- Customer information
- Rental period
- Pickup/Drop-off locations
- Payment summary
- Total amount highlight
- Back to home button
- Download receipt option

## Future Enhancements

- [x] ~~User registration~~ (Completed)
- [x] ~~Local storage persistence~~ (Completed)
- [x] ~~Responsive design~~ (Completed)
- [x] ~~Splash screen~~ (Completed)
- [ ] Backend integration (Firebase/REST API)
- [ ] Payment gateway integration
- [ ] Push notifications
- [ ] Car search and filters
- [ ] Booking history page
- [ ] User profile management
- [ ] Reviews and ratings
- [ ] Multi-language support
- [ ] Dark/Light theme toggle
- [ ] Favorites/Wishlist

## License

This project is open source and available under the MIT License.

---

**Note:** This is an MVP (Minimum Viable Product) demonstration app. No real transactions or bookings are processed. User data is stored locally on device using SharedPreferences.
