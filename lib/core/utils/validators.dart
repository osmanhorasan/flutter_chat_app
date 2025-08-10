class Validators {
  // Email validation
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'E-posta adresi gereklidir';
    }
    
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Geçerli bir e-posta adresi girin';
    }
    
    return null;
  }

  // Password validation
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Şifre gereklidir';
    }
    
    if (value.length < 6) {
      return 'Şifre en az 6 karakter olmalıdır';
    }
    
    if (value.length > 20) {
      return 'Şifre en fazla 20 karakter olabilir';
    }
    
    return null;
  }

  // Confirm password validation
  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Şifre tekrarı gereklidir';
    }
    
    if (value != password) {
      return 'Şifreler eşleşmiyor';
    }
    
    return null;
  }

  // Username validation
  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Kullanıcı adı gereklidir';
    }
    
    if (value.length < 3) {
      return 'Kullanıcı adı en az 3 karakter olmalıdır';
    }
    
    if (value.length > 20) {
      return 'Kullanıcı adı en fazla 20 karakter olabilir';
    }
    
    // Username should only contain letters, numbers, and underscores
    final usernameRegex = RegExp(r'^[a-zA-Z0-9_]+$');
    if (!usernameRegex.hasMatch(value)) {
      return 'Kullanıcı adı sadece harf, rakam ve alt çizgi içerebilir';
    }
    
    return null;
  }

  // Full name validation
  static String? validateFullName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Ad soyad gereklidir';
    }
    
    if (value.length < 2) {
      return 'Ad soyad en az 2 karakter olmalıdır';
    }
    
    if (value.length > 50) {
      return 'Ad soyad en fazla 50 karakter olabilir';
    }
    
    return null;
  }

  // Phone number validation
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Phone is optional
    }
    
    // Remove all non-digit characters
    final digitsOnly = value.replaceAll(RegExp(r'[^\d]'), '');
    
    if (digitsOnly.length < 10) {
      return 'Geçerli bir telefon numarası girin';
    }
    
    if (digitsOnly.length > 15) {
      return 'Telefon numarası çok uzun';
    }
    
    return null;
  }

  // Message validation
  static String? validateMessage(String? value) {
    if (value == null || value.isEmpty) {
      return 'Mesaj boş olamaz';
    }
    
    if (value.length > 1000) {
      return 'Mesaj çok uzun (maksimum 1000 karakter)';
    }
    
    return null;
  }

  // Required field validation
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName gereklidir';
    }
    
    return null;
  }

  // URL validation
  static String? validateUrl(String? value) {
    if (value == null || value.isEmpty) {
      return null; // URL is optional
    }
    
    try {
      final uri = Uri.parse(value);
      if (!uri.hasScheme || !uri.hasAuthority) {
        return 'Geçerli bir URL girin';
      }
    } catch (e) {
      return 'Geçerli bir URL girin';
    }
    
    return null;
  }

  // Age validation
  static String? validateAge(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Age is optional
    }
    
    final age = int.tryParse(value);
    if (age == null) {
      return 'Geçerli bir yaş girin';
    }
    
    if (age < 13) {
      return 'Yaşınız en az 13 olmalıdır';
    }
    
    if (age > 120) {
      return 'Geçerli bir yaş girin';
    }
    
    return null;
  }

  // Bio validation
  static String? validateBio(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Bio is optional
    }
    
    if (value.length > 500) {
      return 'Hakkımda metni çok uzun (maksimum 500 karakter)';
    }
    
    return null;
  }

  // Search query validation
  static String? validateSearchQuery(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Arama terimi gereklidir';
    }
    
    if (value.trim().length < 2) {
      return 'Arama terimi en az 2 karakter olmalıdır';
    }
    
    return null;
  }

  // File size validation (in bytes)
  static String? validateFileSize(int fileSize, int maxSize) {
    if (fileSize > maxSize) {
      final maxSizeMB = (maxSize / (1024 * 1024)).toStringAsFixed(1);
      return 'Dosya boyutu $maxSizeMB MB\'dan büyük olamaz';
    }
    
    return null;
  }

  // File type validation
  static String? validateFileType(String fileName, List<String> allowedExtensions) {
    final extension = fileName.split('.').last.toLowerCase();
    
    if (!allowedExtensions.contains(extension)) {
      final allowedTypes = allowedExtensions.join(', ');
      return 'Sadece $allowedTypes dosya türleri desteklenir';
    }
    
    return null;
  }

  // Credit card number validation (basic)
  static String? validateCreditCard(String? value) {
    if (value == null || value.isEmpty) {
      return 'Kart numarası gereklidir';
    }
    
    // Remove spaces and dashes
    final cleanNumber = value.replaceAll(RegExp(r'[\s\-]'), '');
    
    if (cleanNumber.length < 13 || cleanNumber.length > 19) {
      return 'Geçerli bir kart numarası girin';
    }
    
    // Luhn algorithm check
    if (!_isValidLuhn(cleanNumber)) {
      return 'Geçersiz kart numarası';
    }
    
    return null;
  }

  // Luhn algorithm implementation
  static bool _isValidLuhn(String number) {
    int sum = 0;
    bool alternate = false;
    
    for (int i = number.length - 1; i >= 0; i--) {
      int n = int.parse(number[i]);
      if (alternate) {
        n *= 2;
        if (n > 9) {
          n = (n % 10) + 1;
        }
      }
      sum += n;
      alternate = !alternate;
    }
    
    return (sum % 10 == 0);
  }

  // Date validation
  static String? validateDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Tarih gereklidir';
    }
    
    try {
      DateTime.parse(value);
    } catch (e) {
      return 'Geçerli bir tarih girin';
    }
    
    return null;
  }

  // Future date validation
  static String? validateFutureDate(String? value) {
    final dateError = validateDate(value);
    if (dateError != null) {
      return dateError;
    }
    
    final date = DateTime.parse(value!);
    final now = DateTime.now();
    
    if (date.isBefore(now)) {
      return 'Gelecek bir tarih seçin';
    }
    
    return null;
  }

  // Past date validation
  static String? validatePastDate(String? value) {
    final dateError = validateDate(value);
    if (dateError != null) {
      return dateError;
    }
    
    final date = DateTime.parse(value!);
    final now = DateTime.now();
    
    if (date.isAfter(now)) {
      return 'Geçmiş bir tarih seçin';
    }
    
    return null;
  }
}
