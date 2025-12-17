# Personal Expense Tracker - Flutter + Supabase

A comprehensive Flutter application for tracking personal expenses, leveraging Supabase for authentication, database, and real-time updates.

## Features

- ✅ **Authentication**: Sign up and log in with email and password.
- ✅ **Expense Management**: Add, edit, delete, and view all expenses.
- ✅ **Filtering**: Filter expenses by date and category.
- ✅ **Analytics**: Interactive charts (Pie Chart and Bar Chart).
- ✅ **Real-time Updates**: Automatic updates when expenses are added, edited, or deleted.
- ✅ **Modern UI**: Built with Material Design 3.

## Prerequisites

Before starting, ensure you have the following installed:

1. **Flutter SDK** (version 3.0.0 or later)
   - Download: [Flutter Installation Guide](https://flutter.dev/docs/get-started/install)
   - Verify installation: `flutter doctor`

2. **Supabase Account** (Free tier available)
   - Sign up: [Supabase](https://supabase.com)

3. **Git** (Optional)

## Setup Instructions

### 1. Create a Supabase Project

1. Log in to [Supabase](https://supabase.com).
2. Click **"New Project"**.
3. Provide the following details:
   - **Project Name**: `personal-expense-tracker` (or any preferred name).
   - **Database Password**: Choose a strong password and save it.
   - **Region**: Select the nearest region.
4. Click **"Create new project"** and wait for the setup to complete (this may take a minute or two).

### 2. Configure the Database

1. Navigate to **SQL Editor** in the Supabase dashboard.
2. Click **"New query"**.
3. Copy the contents of the `supabase_migration.sql` file.
4. Paste the content into the SQL editor.
5. Click **"Run"** or press `Ctrl+Enter` (or `Cmd+Enter` on Mac).
6. Ensure you see a success message.

### 3. Enable Realtime

1. Go to **Database > Replication** in the Supabase dashboard.
2. Locate the `expenses` table.
3. Toggle the switch next to `expenses` to enable Realtime.
4. Ensure the status is **"Active"**.

### 4. Retrieve API Keys

1. Navigate to **Settings > API** in the Supabase dashboard.
2. Copy the following:
   - **Project URL**
   - **anon public key**

### 5. Set Up the Flutter Project

1. **Clone or Open the Project**:
   ```bash
   cd "C:\Users\Data-DCS\Documents\Personal Expense Tracker"
   ```

2. **Install Dependencies**:
   ```bash
   flutter pub get
   ```

3. **Create a `.env` File**:
   - Duplicate `.env.example` and rename it to `.env`.
   - Open the `.env` file in a text editor.
   - Replace `your_supabase_project_url_here` with your Supabase Project URL.
   - Replace `your_supabase_anon_key_here` with your Supabase anon public key.

   Example:
   ```
   SUPABASE_URL=https://your-project.supabase.co
   SUPABASE_ANON_KEY=your-anon-key
   ```

4. **Add `.env` to `.gitignore`** (already included).

### 6. Run the Application

#### On Android Emulator or iOS Simulator:

```bash
flutter run
```

#### On a Physical Android Device:

1. Enable **Developer Options** and **USB Debugging** on your device.
2. Connect the device to your computer.
3. Run:
   ```bash
   flutter devices
   ```
4. Ensure your device appears, then:
   ```bash
   flutter run
   ```

#### On a Physical iOS Device (Mac required):

```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # Entry point and Supabase configuration
├── models/
│   └── expense_model.dart    # Expense data model
├── services/
│   └── supabase_service.dart # Supabase service (CRUD + Aggregation)
├── providers/
│   ├── auth_provider.dart    # Authentication state management
│   └── expense_provider.dart # Expense state management
├── screens/
│   ├── login_screen.dart     # Login/Sign-up screen
│   ├── home_screen.dart      # Home screen (Expense list)
│   ├── add_edit_expense_screen.dart  # Add/Edit expense screen
│   ├── analytics_screen.dart  # Analytics and charts screen
│   └── profile_screen.dart   # Profile screen
├── widgets/
│   ├── expense_item.dart     # Expense item widget
│   └── category_selector.dart # Category selector widget
└── utils/
    └── constants.dart        # Constants (categories, colors, etc.)
```

## Testing the Application

### Manual Testing Checklist

#### 1. Authentication
- [ ] Open the app - Login screen should appear.
- [ ] Create a new account (Sign Up).
- [ ] Log in with an existing account (Sign In).
- [ ] Log out from the Profile screen.

#### 2. Expense Management
- [ ] Add a new expense.
- [ ] Edit an existing expense (tap on an expense).
- [ ] Delete an expense (tap the delete icon).
- [ ] View the list of all expenses.

#### 3. Filtering
- [ ] Filter by date (Today, Last 7 Days, Last 30 Days, Custom Range).
- [ ] Filter by category (Food, Transport, etc.).
- [ ] Combine filters (Date + Category).

#### 4. Analytics
- [ ] View total monthly expenses.
- [ ] View Pie Chart for categories.
- [ ] View Bar Chart for daily expenses.
- [ ] Change the displayed month.

#### 5. Real-time Updates
- [ ] Add an expense on another device/browser - It should appear automatically.
- [ ] Edit an expense - It should update automatically.
- [ ] Delete an expense - It should disappear automatically.

## Troubleshooting

### Error: "SUPABASE_URL is not defined"
- Ensure the `.env` file is created in the root directory.
- Verify the keys are correctly entered (no extra spaces).
- Restart the app after modifying `.env`.

### Error: "Row Level Security policy violation"
- Ensure the `supabase_migration.sql` file is fully executed.
- Verify RLS is enabled on the `expenses` table.
- Check policies in Supabase Dashboard > Authentication > Policies.

### Error: "Realtime subscription failed"
- Ensure Realtime is enabled on the `expenses` table.
- Go to Database > Replication in the Supabase Dashboard.
- Verify Realtime is active for the `expenses` table.

### App Not Updating Automatically
- Check internet connection.
- Ensure Realtime is enabled in Supabase.
- Restart the app.

### Dependency Installation Issues
```bash
flutter clean
flutter pub get
```

## Useful Commands

```bash
# Check Flutter setup
flutter doctor

# List available devices
flutter devices

# Run the app in development mode
flutter run

# Build production APK (Android)
flutter build apk --release

# Build production App Bundle (Android)
flutter build appbundle --release

# Build iOS (Mac required)
flutter build ios --release
```

## Technologies Used

- **Flutter**: Cross-platform app development framework.
- **Supabase**: Backend-as-a-Service (BaaS) for authentication and database.
- **Provider**: State management.
- **fl_chart**: Charting library.
- **flutter_dotenv**: Environment variable management.

## Security

- ✅ Row Level Security (RLS) enabled - Users can only see their data.
- ✅ Secure authentication via Supabase Auth.
- ✅ Passwords are not stored in the app.
- ✅ All requests are made over HTTPS.

## Support

If you encounter any issues:

1. Verify all steps are correctly followed.
2. Refer to the "Troubleshooting" section above.
3. Check Supabase Dashboard logs.
4. Check Flutter logs: `flutter run -v`.

## License

This project is open-source and available for personal and educational use.

---

**Built with**: Flutter + Supabase  
**Version**: 1.0.0  
**Created**: 2024

