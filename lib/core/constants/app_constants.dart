class AppConstants {
  // App Info
  static const String appName = 'Flutter Chat App';
  static const String appVersion = '1.0.0';
  
  // API Constants
  static const String baseUrl = 'https://api.example.com';
  static const String apiVersion = '/v1';
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String themeKey = 'app_theme';
  static const String languageKey = 'app_language';
  
  // Validation Constants
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 20;
  static const int minUsernameLength = 3;
  static const int maxUsernameLength = 20;
  
  // Message Constants
  static const int maxMessageLength = 1000;
  static const int maxFileSize = 10 * 1024 * 1024; // 10MB
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 50;
  
  // Error Messages
  static const String networkError = 'İnternet bağlantısı hatası';
  static const String serverError = 'Sunucu hatası';
  static const String unknownError = 'Bilinmeyen hata';
  static const String invalidCredentials = 'Geçersiz kimlik bilgileri';
  static const String userNotFound = 'Kullanıcı bulunamadı';
  static const String emailAlreadyExists = 'Bu e-posta adresi zaten kullanımda';
  static const String usernameAlreadyExists = 'Bu kullanıcı adı zaten kullanımda';
  
  // Success Messages
  static const String loginSuccess = 'Başarıyla giriş yapıldı';
  static const String registerSuccess = 'Hesap başarıyla oluşturuldu';
  static const String logoutSuccess = 'Başarıyla çıkış yapıldı';
  static const String profileUpdated = 'Profil başarıyla güncellendi';
  static const String messageSent = 'Mesaj gönderildi';
  
  // Placeholder Texts
  static const String emailHint = 'E-posta adresinizi girin';
  static const String passwordHint = 'Şifrenizi girin';
  static const String confirmPasswordHint = 'Şifrenizi tekrar girin';
  static const String usernameHint = 'Kullanıcı adınızı girin';
  static const String fullNameHint = 'Adınızı ve soyadınızı girin';
  static const String messageHint = 'Mesajınızı yazın...';
  static const String searchHint = 'Ara...';
  
  // Button Texts
  static const String login = 'Giriş Yap';
  static const String register = 'Kayıt Ol';
  static const String logout = 'Çıkış Yap';
  static const String send = 'Gönder';
  static const String cancel = 'İptal';
  static const String save = 'Kaydet';
  static const String edit = 'Düzenle';
  static const String delete = 'Sil';
  static const String confirm = 'Onayla';
  static const String back = 'Geri';
  static const String next = 'İleri';
  static const String skip = 'Atla';
  
  // Tab Labels
  static const String chats = 'Sohbetler';
  static const String contacts = 'Kişiler';
  static const String profile = 'Profil';
  static const String settings = 'Ayarlar';
}
