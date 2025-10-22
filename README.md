Mini Taxi Booking App
A simple and clean Flutter application that simulates a ride-booking experience.
This project demonstrates how to build a basic multi-screen app with input validation, navigation, and simple state handling using Flutter’s core features.

📱 Overview
The Mini Taxi Booking App allows users to:


Enter their pickup and destination locations.


View a list of available rides with prices.


Select a ride and confirm the booking.


See a success message upon completion.


This project was developed as a short assessment to showcase clean UI, functional navigation, and readable Flutter code.

🧩 Features
🏠 Home Screen


Two input fields:


Pickup Location


Destination




A "Find Ride" button.


Simple validation: both fields must be filled before continuing.


🚗 Available Rides Screen


Displays 3 ride options:


🏍️ Bike – PKR 200


🚗 Car – PKR 500


🚘 Premium – PKR 800




Each ride option includes a “Select” button.


Selecting a ride navigates to the booking confirmation page.


✅ Booking Confirmation Screen


Displays:


Selected ride type


Selected fare


Entered pickup and destination




A “Confirm Booking” button.


Shows a success message:

“Your ride has been booked successfully!”




⚙️ Technical Details
FeatureDescriptionFrameworkFlutter 3.x or higherLanguageDartState ManagementBasic setState (Provider optional)NavigationFlutter’s built-in NavigatorUI DesignSimple, responsive, dark-themed designBackendNone (local simulation only)


    

🎨 UI Design
The app follows a clean dark theme with clear contrast and modern rounded UI components.
All screens are responsive and maintain a consistent design system using the defined color palette from app_colors.dart.
Color Highlights:


Primary: Neon Green #B3FF00


Background: Dark Gray #0E0E10


Text: White / Gray tones



🚀 How to Run the App




Install Flutter dependencies
bashCopy codeflutter pub get



Run the app
bashCopy codeflutter run



(Optional) Build a release APK
bashCopy codeflutter build apk --release




📄 Notes


This app uses local data only — no backend or API calls.


Intended for demonstration and interview use.


Easy to extend for future features like:


Real-time ride tracking


API integration


Payment options


Map integration





🧠 What You’ll Learn


Building multiple screens in Flutter


Using Navigator.push() and Navigator.pop() for routing


Managing state with setState()


Input validation and simple UI logic


Creating reusable widgets (custom text fields, buttons)


Applying consistent theming using a utility class


