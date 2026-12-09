class ApiConfig {
  // true = tanpa backend (login, register, dan data aset memakai data palsu)
  static const bool useMock = true;

  static const String baseUrl = 'http://10.100.3.240:8000';

  // Auth endpoints
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String getAllAsset = '/assets';
}
