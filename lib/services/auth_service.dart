class AuthService {
  // List untuk menyimpan akun yang sudah terdaftar
  static final List<Map<String, String>> _registeredAccounts = [
    {
      'email': 'user@example.com',
      'password': 'password123',
      'name': 'Demo User',
      'location': '',
    }
  ];

  // Current logged in user
  static String? _currentUserEmail;

  // Check apakah akun sudah terdaftar
  static bool isAccountRegistered(String email) {
    return _registeredAccounts.any((acc) => acc['email'] == email);
  }

  // Validasi login
  static bool validateLogin(String email, String password) {
    final account = _registeredAccounts.firstWhere(
      (acc) => acc['email'] == email,
      orElse: () => {},
    );
    
    if (account.isEmpty) {
      return false; // Akun tidak ditemukan
    }
    
    return account['password'] == password; // Cek password
  }

  // Daftar akun baru
  static void registerAccount({
    required String name,
    required String email,
    required String password,
  }) {
    _registeredAccounts.add({
      'email': email,
      'password': password,
      'name': name,
      'location': '',
    });
  }

  // Dapatkan nama user
  static String? getUserName(String email) {
    final account = _registeredAccounts.firstWhere(
      (acc) => acc['email'] == email,
      orElse: () => {},
    );
    return account['name'];
  }

  // Set user yang sedang login
  static void setCurrentUser(String email) {
    _currentUserEmail = email;
  }

  // Dapatkan user yang sedang login
  static String? getCurrentUserEmail() {
    return _currentUserEmail;
  }

  // Dapatkan info user yang sedang login
  static Map<String, String>? getCurrentUserInfo() {
    if (_currentUserEmail == null) return null;
    return _registeredAccounts.firstWhere(
      (acc) => acc['email'] == _currentUserEmail,
      orElse: () => {},
    );
  }

  // Update lokasi user
  static void updateUserLocation(String email, String location) {
    final index = _registeredAccounts.indexWhere((acc) => acc['email'] == email);
    if (index != -1) {
      _registeredAccounts[index]['location'] = location;
    }
  }

  // Logout
  static void logout() {
    _currentUserEmail = null;
  }
}
