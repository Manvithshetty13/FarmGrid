import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppLocalizations {
  static const List<Locale> supportedLocales = [
    Locale('en', 'US'), // English
    Locale('hi', 'IN'), // Hindi
    Locale('kn', 'IN'), // Kannada
  ];

  static const List<LocalizationsDelegate> localizationsDelegates = [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  static const Locale fallbackLocale = Locale('en', 'US');
}

// Localization strings
class AppStrings {
  static const Map<String, Map<String, String>> translations = {
    'en': {
      // App
      'app_title': 'FarmGrid',
      'app_subtitle': 'Connecting Farmers and Buyers',
      
      // Auth
      'login': 'Login',
      'register': 'Register',
      'logout': 'Logout',
      'email': 'Email',
      'password': 'Password',
      'confirm_password': 'Confirm Password',
      'forgot_password': 'Forgot Password?',
      'sign_in_with_google': 'Sign in with Google',
      'sign_in_with_phone': 'Sign in with Phone',
      'phone_number': 'Phone Number',
      'verify_otp': 'Verify OTP',
      'enter_otp': 'Enter OTP',
      'resend_otp': 'Resend OTP',
      'name': 'Name',
      'farm_name': 'Farm Name',
      'role': 'Role',
      'farmer': 'Farmer',
      'buyer': 'Buyer',
      
      // Navigation
      'home': 'Home',
      'products': 'Products',
      'orders': 'Orders',
      'cart': 'Cart',
      'profile': 'Profile',
      'notifications': 'Notifications',
      'dashboard': 'Dashboard',
      'add_product': 'Add Product',
      'my_products': 'My Products',
      'my_orders': 'My Orders',
      
      // Products
      'product_name': 'Product Name',
      'product_description': 'Product Description',
      'price': 'Price',
      'quantity': 'Quantity',
      'unit': 'Unit',
      'category': 'Category',
      'available': 'Available',
      'unavailable': 'Unavailable',
      'add_to_cart': 'Add to Cart',
      'buy_now': 'Buy Now',
      'edit_product': 'Edit Product',
      'delete_product': 'Delete Product',
      'upload_images': 'Upload Images',
      
      // Cart & Orders
      'cart_empty': 'Your cart is empty',
      'checkout': 'Checkout',
      'total': 'Total',
      'order_summary': 'Order Summary',
      'delivery_address': 'Delivery Address',
      'payment_method': 'Payment Method',
      'place_order': 'Place Order',
      'order_status': 'Order Status',
      'payment_status': 'Payment Status',
      'processing': 'Processing',
      'confirmed': 'Confirmed',
      'shipped': 'Shipped',
      'delivered': 'Delivered',
      'cancelled': 'Cancelled',
      'pending': 'Pending',
      'paid': 'Paid',
      'failed': 'Failed',
      'refunded': 'Refunded',
      
      // Profile
      'edit_profile': 'Edit Profile',
      'change_language': 'Change Language',
      'settings': 'Settings',
      'about': 'About',
      'contact_us': 'Contact Us',
      'privacy_policy': 'Privacy Policy',
      'terms_conditions': 'Terms & Conditions',
      
      // Common
      'save': 'Save',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'edit': 'Edit',
      'add': 'Add',
      'search': 'Search',
      'filter': 'Filter',
      'sort': 'Sort',
      'loading': 'Loading...',
      'error': 'Error',
      'success': 'Success',
      'retry': 'Retry',
      'no_data': 'No data available',
      'try_again': 'Try Again',
      'location': 'Location',
      'address': 'Address',
      
      // Categories
      'vegetables': 'Vegetables',
      'fruits': 'Fruits',
      'grains': 'Grains',
      'spices': 'Spices',
      'dairy': 'Dairy',
      'meat': 'Meat',
      'seafood': 'Seafood',
    },
    'hi': {
      // App
      'app_title': 'फार्मग्रिड',
      'app_subtitle': 'किसानों और खरीदारों को जोड़ना',
      
      // Auth
      'login': 'लॉगिन',
      'register': 'रजिस्टर',
      'logout': 'लॉगआउट',
      'email': 'ईमेल',
      'password': 'पासवर्ड',
      'confirm_password': 'पासवर्ड की पुष्टि करें',
      'forgot_password': 'पासवर्ड भूल गए?',
      'sign_in_with_google': 'Google के साथ साइन इन करें',
      'sign_in_with_phone': 'फोन के साथ साइन इन करें',
      'phone_number': 'फोन नंबर',
      'verify_otp': 'OTP सत्यापित करें',
      'enter_otp': 'OTP दर्ज करें',
      'resend_otp': 'OTP पुनः भेजें',
      'name': 'नाम',
      'farm_name': 'खेत का नाम',
      'role': 'भूमिका',
      'farmer': 'किसान',
      'buyer': 'खरीदार',
      
      // Navigation
      'home': 'होम',
      'products': 'उत्पाद',
      'orders': 'ऑर्डर',
      'cart': 'कार्ट',
      'profile': 'प्रोफाइल',
      'notifications': 'सूचनाएं',
      'dashboard': 'डैशबोर्ड',
      'add_product': 'उत्पाद जोड़ें',
      'my_products': 'मेरे उत्पाद',
      'my_orders': 'मेरे ऑर्डर',
      
      // Products
      'product_name': 'उत्पाद का नाम',
      'product_description': 'उत्पाद का विवरण',
      'price': 'कीमत',
      'quantity': 'मात्रा',
      'unit': 'इकाई',
      'category': 'श्रेणी',
      'available': 'उपलब्ध',
      'unavailable': 'अनुपलब्ध',
      'add_to_cart': 'कार्ट में जोड़ें',
      'buy_now': 'अभी खरीदें',
      'edit_product': 'उत्पाद संपादित करें',
      'delete_product': 'उत्पाद हटाएं',
      'upload_images': 'छवियां अपलोड करें',
      
      // Cart & Orders
      'cart_empty': 'आपकी कार्ट खाली है',
      'checkout': 'चेकआउट',
      'total': 'कुल',
      'order_summary': 'ऑर्डर सारांश',
      'delivery_address': 'डिलीवरी पता',
      'payment_method': 'भुगतान विधि',
      'place_order': 'ऑर्डर दें',
      'order_status': 'ऑर्डर स्थिति',
      'payment_status': 'भुगतान स्थिति',
      'processing': 'प्रसंस्करण',
      'confirmed': 'पुष्टि की गई',
      'shipped': 'भेजा गया',
      'delivered': 'डिलीवर किया गया',
      'cancelled': 'रद्द किया गया',
      'pending': 'लंबित',
      'paid': 'भुगतान किया गया',
      'failed': 'असफल',
      'refunded': 'वापस किया गया',
      
      // Profile
      'edit_profile': 'प्रोफाइल संपादित करें',
      'change_language': 'भाषा बदलें',
      'settings': 'सेटिंग्स',
      'about': 'के बारे में',
      'contact_us': 'संपर्क करें',
      'privacy_policy': 'गोपनीयता नीति',
      'terms_conditions': 'नियम और शर्तें',
      
      // Common
      'save': 'सहेजें',
      'cancel': 'रद्द करें',
      'delete': 'हटाएं',
      'edit': 'संपादित करें',
      'add': 'जोड़ें',
      'search': 'खोजें',
      'filter': 'फ़िल्टर',
      'sort': 'क्रमबद्ध करें',
      'loading': 'लोड हो रहा है...',
      'error': 'त्रुटि',
      'success': 'सफलता',
      'retry': 'पुनः प्रयास करें',
      'no_data': 'कोई डेटा उपलब्ध नहीं',
      'try_again': 'पुनः प्रयास करें',
      'location': 'स्थान',
      'address': 'पता',
      
      // Categories
      'vegetables': 'सब्जियां',
      'fruits': 'फल',
      'grains': 'अनाज',
      'spices': 'मसाले',
      'dairy': 'डेयरी',
      'meat': 'मांस',
      'seafood': 'समुद्री भोजन',
    },
    'kn': {
      // App
      'app_title': 'ಫಾರ್ಮ್ ಗ್ರಿಡ್',
      'app_subtitle': 'ರೈತರು ಮತ್ತು ಖರೀದಿದಾರರನ್ನು ಸಂಪರ್ಕಿಸುವುದು',
      
      // Auth
      'login': 'ಲಾಗಿನ್',
      'register': 'ನೋಂದಣಿ',
      'logout': 'ಲಾಗ್ ಔಟ್',
      'email': 'ಇಮೇಲ್',
      'password': 'ಪಾಸ್‌ವರ್ಡ್',
      'confirm_password': 'ಪಾಸ್‌ವರ್ಡ್ ದೃಢೀಕರಿಸಿ',
      'forgot_password': 'ಪಾಸ್‌ವರ್ಡ್ ಮರೆತಿದ್ದೀರಾ?',
      'sign_in_with_google': 'Google ನೊಂದಿಗೆ ಸೈನ್ ಇನ್ ಮಾಡಿ',
      'sign_in_with_phone': 'ಫೋನ್ ನೊಂದಿಗೆ ಸೈನ್ ಇನ್ ಮಾಡಿ',
      'phone_number': 'ಫೋನ್ ಸಂಖ್ಯೆ',
      'verify_otp': 'OTP ಪರಿಶೀಲಿಸಿ',
      'enter_otp': 'OTP ನಮೂದಿಸಿ',
      'resend_otp': 'OTP ಮರುಕಳಿಸಿ',
      'name': 'ಹೆಸರು',
      'farm_name': 'ಕೃಷಿ ಭೂಮಿಯ ಹೆಸರು',
      'role': 'ಪಾತ್ರ',
      'farmer': 'ರೈತ',
      'buyer': 'ಖರೀದಿದಾರ',
      
      // Navigation
      'home': 'ಮುಖಪುಟ',
      'products': 'ಉತ್ಪನ್ನಗಳು',
      'orders': 'ಆದೇಶಗಳು',
      'cart': 'ಕಾರ್ಟ್',
      'profile': 'ಪ್ರೊಫೈಲ್',
      'notifications': 'ಅಧಿಸೂಚನೆಗಳು',
      'dashboard': 'ಡ್ಯಾಶ್‌ಬೋರ್ಡ್',
      'add_product': 'ಉತ್ಪನ್ನ ಸೇರಿಸಿ',
      'my_products': 'ನನ್ನ ಉತ್ಪನ್ನಗಳು',
      'my_orders': 'ನನ್ನ ಆದೇಶಗಳು',
      
      // Products
      'product_name': 'ಉತ್ಪನ್ನದ ಹೆಸರು',
      'product_description': 'ಉತ್ಪನ್ನದ ವಿವರಣೆ',
      'price': 'ಬೆಲೆ',
      'quantity': 'ಪ್ರಮಾಣ',
      'unit': 'ಘಟಕ',
      'category': 'ವರ್ಗ',
      'available': 'ಲಭ್ಯವಿದೆ',
      'unavailable': 'ಲಭ್ಯವಿಲ್ಲ',
      'add_to_cart': 'ಕಾರ್ಟ್‌ಗೆ ಸೇರಿಸಿ',
      'buy_now': 'ಈಗ ಖರೀದಿಸಿ',
      'edit_product': 'ಉತ್ಪನ್ನ ಸಂಪಾದಿಸಿ',
      'delete_product': 'ಉತ್ಪನ್ನ ಅಳಿಸಿ',
      'upload_images': 'ಚಿತ್ರಗಳನ್ನು ಅಪ್‌ಲೋಡ್ ಮಾಡಿ',
      
      // Cart & Orders
      'cart_empty': 'ನಿಮ್ಮ ಕಾರ್ಟ್ ಖಾಲಿಯಾಗಿದೆ',
      'checkout': 'ಚೆಕ್‌ಔಟ್',
      'total': 'ಒಟ್ಟು',
      'order_summary': 'ಆದೇಶ ಸಾರಾಂಶ',
      'delivery_address': 'ವಿತರಣೆ ವಿಳಾಸ',
      'payment_method': 'ಪಾವತಿ ವಿಧಾನ',
      'place_order': 'ಆದೇಶ ನೀಡಿ',
      'order_status': 'ಆದೇಶ ಸ್ಥಿತಿ',
      'payment_status': 'ಪಾವತಿ ಸ್ಥಿತಿ',
      'processing': 'ಸಂಸ್ಕರಣೆ',
      'confirmed': 'ದೃಢೀಕರಿಸಲಾಗಿದೆ',
      'shipped': 'ಕಳುಹಿಸಲಾಗಿದೆ',
      'delivered': 'ವಿತರಿಸಲಾಗಿದೆ',
      'cancelled': 'ರದ್ದುಗೊಳಿಸಲಾಗಿದೆ',
      'pending': 'ಬಾಕಿ',
      'paid': 'ಪಾವತಿಸಲಾಗಿದೆ',
      'failed': 'ವಿಫಲ',
      'refunded': 'ಹಿಂತಿರುಗಿಸಲಾಗಿದೆ',
      
      // Profile
      'edit_profile': 'ಪ್ರೊಫೈಲ್ ಸಂಪಾದಿಸಿ',
      'change_language': 'ಭಾಷೆ ಬದಲಾಯಿಸಿ',
      'settings': 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು',
      'about': 'ಬಗ್ಗೆ',
      'contact_us': 'ನಮ್ಮನ್ನು ಸಂಪರ್ಕಿಸಿ',
      'privacy_policy': 'ಗೌಪ್ಯತೆ ನೀತಿ',
      'terms_conditions': 'ನಿಯಮಗಳು ಮತ್ತು ಷರತ್ತುಗಳು',
      
      // Common
      'save': 'ಉಳಿಸಿ',
      'cancel': 'ರದ್ದುಗೊಳಿಸಿ',
      'delete': 'ಅಳಿಸಿ',
      'edit': 'ಸಂಪಾದಿಸಿ',
      'add': 'ಸೇರಿಸಿ',
      'search': 'ಹುಡುಕಿ',
      'filter': 'ಫಿಲ್ಟರ್',
      'sort': 'ವಿಂಗಡಿಸಿ',
      'loading': 'ಲೋಡ್ ಆಗುತ್ತಿದೆ...',
      'error': 'ದೋಷ',
      'success': 'ಯಶಸ್ಸು',
      'retry': 'ಮರುಪ್ರಯತ್ನಿಸಿ',
      'no_data': 'ಯಾವುದೇ ಡೇಟಾ ಲಭ್ಯವಿಲ್ಲ',
      'try_again': 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ',
      'location': 'ಸ್ಥಳ',
      'address': 'ವಿಳಾಸ',
      
      // Categories
      'vegetables': 'ತರಕಾರಿಗಳು',
      'fruits': 'ಹಣ್ಣುಗಳು',
      'grains': 'ಧಾನ್ಯಗಳು',
      'spices': 'ಮಸಾಲೆಗಳು',
      'dairy': 'ದುಗ್ಧ',
      'meat': 'ಮಾಂಸ',
      'seafood': 'ಸಮುದ್ರ ಆಹಾರ',
    },
  };

  static String getString(BuildContext context, String key) {
    final locale = Localizations.localeOf(context);
    final languageCode = locale.languageCode;
    
    if (translations.containsKey(languageCode) && 
        translations[languageCode]!.containsKey(key)) {
      return translations[languageCode]![key]!;
    }
    
    // Fallback to English
    return translations['en']![key] ?? key;
  }
}
