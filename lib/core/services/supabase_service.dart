import 'dart:async';
import '../models/university_target.dart';
import '../models/user_profile.dart';

enum AuthChangeEvent { initialSession, signedIn, signedOut, tokenRefreshed, userUpdated }
enum OtpType { sms, email, signup, recovery }
enum OAuthProvider { google, facebook, apple }

class AuthException implements Exception {
  final String message;
  const AuthException(this.message);
  @override
  String toString() => message;
}

class UserIdentity {
  final String provider;
  const UserIdentity({required this.provider});
}

class User {
  final String id;
  final String? email;
  final String? phone;
  final Map<String, dynamic>? userMetadata;
  final List<UserIdentity>? identities;

  const User({
    required this.id,
    this.email,
    this.phone,
    this.userMetadata,
    this.identities,
  });
}

class Session {
  final String accessToken;
  final User user;
  const Session({required this.accessToken, required this.user});
}

class AuthResponse {
  final bool success;
  final bool needsVerification;
  final String? token;
  final String? errorMessage;
  final Session? session;
  final User? user;

  const AuthResponse({
    this.success = true,
    this.needsVerification = false,
    this.token = 'mock-frontend-token',
    this.errorMessage,
    this.session,
    this.user,
  });
}

class AuthState {
  final AuthChangeEvent event;
  final Session? session;
  const AuthState(this.event, this.session);
}

class OAuthLinkResponse {
  final String url;
  const OAuthLinkResponse(this.url);
}

class MockGoTrueClient {
  User? _user;
  Session? _session;

  User? get currentUser => _user;
  Session? get currentSession => _session;

  Future<OAuthLinkResponse> getLinkIdentityUrl(
    OAuthProvider provider, {
    String? redirectTo,
  }) async {
    return const OAuthLinkResponse('https://rxxeron.github.io/prep404-aethermind');
  }
}

class SupabaseClient {
  final MockGoTrueClient auth = MockGoTrueClient();
}

/// Mock Frontend-Only SupabaseService (No Backend / No Network Auth Calls)
class SupabaseService {
  static String get supabaseUrl => '';
  static String get supabaseAnonKey => '';

  static final SupabaseService _instance = SupabaseService._internal();
  factory SupabaseService() => _instance;
  SupabaseService._internal();

  bool _isInitialized = true;
  final SupabaseClient _client = SupabaseClient();
  final StreamController<AuthState> _authController = StreamController<AuthState>.broadcast();

  User? _currentUser = const User(
    id: 'demo-candidate-01',
    email: 'rafid.hasan@student.edu.bd',
    phone: '+8801712345678',
    userMetadata: {'full_name': 'Rafid Hasan', 'name': 'Rafid Hasan'},
    identities: [UserIdentity(provider: 'google')],
  );

  bool get isInitialized => _isInitialized;
  SupabaseClient get client => _client;
  User? get currentUser => _currentUser;
  String? get currentAccessToken => _currentUser != null ? 'mock-frontend-token' : null;
  Stream<AuthState> get authStateChanges => _authController.stream;

  Future<void> initialize() async {
    _isInitialized = true;
    _client.auth._user = _currentUser;
    _client.auth._session = _currentUser != null
        ? Session(accessToken: 'mock-frontend-token', user: _currentUser!)
        : null;
  }

  Future<bool> signInWithGoogle() async {
    await initialize();
    final session = Session(accessToken: 'mock-google-token', user: _currentUser!);
    _authController.add(AuthState(AuthChangeEvent.signedIn, session));
    return true;
  }

  Future<bool> signInWithFacebook() async {
    return signInWithGoogle();
  }

  Future<AuthResponse> signUpWithPassword({
    required String email,
    required String password,
    String? fullName,
  }) async {
    _currentUser = User(
      id: 'demo-candidate-01',
      email: email,
      userMetadata: {'full_name': fullName ?? 'Rafid Hasan'},
    );
    await signInWithGoogle();
    return AuthResponse(success: true, token: 'mock-token', session: _client.auth._session, user: _currentUser);
  }

  Future<AuthResponse> signInWithPassword({
    required String email,
    required String password,
  }) async {
    _currentUser = User(
      id: 'demo-candidate-01',
      email: email,
      userMetadata: const {'full_name': 'Rafid Hasan'},
    );
    await signInWithGoogle();
    return AuthResponse(success: true, token: 'mock-token', session: _client.auth._session, user: _currentUser);
  }

  Future<bool> sendOtp(String phone) async => true;
  Future<void> resendEmailOtp({required String email}) async {}

  Future<String?> verifyOtp(String phone, String code) async {
    await signInWithGoogle();
    return 'mock-otp-token';
  }

  Future<String?> verifyEmailOtp({
    required String email,
    required String token,
  }) async {
    await signInWithGoogle();
    return 'mock-email-otp-token';
  }

  Future<void> signOut() async {
    _currentUser = null;
    _client.auth._user = null;
    _client.auth._session = null;
    _authController.add(const AuthState(AuthChangeEvent.signedOut, null));
  }

  Future<void> deleteAccount() async => signOut();

  Future<UserProfile?> fetchUserProfile([String? userId]) async => UserProfile(
        id: userId ?? 'demo-candidate-01',
        name: 'Rafid Hasan',
        phone: '+8801712345678',
        medium: StudentMedium.bangla,
        academicBatch: 'HSC 2026',
        targetSelections: const {
          'bracu': ['cse', 'eee'],
          'nsu': ['cse'],
          'du_ka': ['ka'],
        },
        institutionName: 'Rajuk Uttara Model College',
        hscBatch: '2026',
        hscEiin: '108573',
        studyStreakDays: 14,
      );

  Future<bool> saveUserProfile(UserProfile profile) async => true;
  Future<UserProfile?> fetchProfile() async => fetchUserProfile();
  Future<bool> saveProfile(UserProfile profile) async => true;

  Future<List<Map<String, dynamic>>> fetchUniversities() async => [];
  Future<List<Map<String, dynamic>>> fetchCommunityLinks() async => [];
  Future<List<Map<String, dynamic>>> fetchAdmissionPatterns() async => [];
  Future<List<Map<String, dynamic>>> fetchUniversityBlueprints() async => [];

  Future<List<Map<String, dynamic>>> fetchDivisions() async => const [
        {'id': 1, 'name': 'Dhaka'},
        {'id': 2, 'name': 'Chattogram'},
        {'id': 3, 'name': 'Rajshahi'},
        {'id': 4, 'name': 'Sylhet'},
        {'id': 5, 'name': 'Khulna'},
      ];

  Future<List<Map<String, dynamic>>> fetchDistricts({String? divisionId}) async => const [
        {'id': 1, 'name': 'Dhaka', 'division_id': 1},
        {'id': 2, 'name': 'Gazipur', 'division_id': 1},
        {'id': 3, 'name': 'Narayanganj', 'division_id': 1},
      ];

  Future<List<Map<String, dynamic>>> searchInstitutions(
    String query, {
    bool? isHsc,
    int? limit,
  }) async =>
      const [
        {'eiin': '108573', 'name': 'Rajuk Uttara Model College', 'district': 'Dhaka', 'division': 'Dhaka'},
        {'eiin': '108274', 'name': 'Notre Dame College', 'district': 'Dhaka', 'division': 'Dhaka'},
        {'eiin': '108357', 'name': 'Viqarunnisa Noon School & College', 'district': 'Dhaka', 'division': 'Dhaka'},
        {'eiin': '108209', 'name': 'Holy Cross College', 'district': 'Dhaka', 'division': 'Dhaka'},
      ];

  Future<List<Map<String, dynamic>>> searchEnglishMediumInstitutions(
    String query, {
    bool? isCollege,
    String? board,
    int? limit,
  }) async =>
      const [
        {'eiin': 'EM-001', 'name': 'Scholastica', 'district': 'Dhaka', 'division': 'Dhaka'},
        {'eiin': 'EM-002', 'name': 'Mastermind English Medium School', 'district': 'Dhaka', 'division': 'Dhaka'},
      ];

  Future<int> fetchEffectiveAdmissionYear() async => 2026;
  Future<List<String>> fetchEnglishMediumBoards() async => const ['Cambridge (CAIE)', 'Pearson Edexcel'];

  Future<List<Map<String, dynamic>>> fetchAcademicBatches({String? examLevel}) async => const [
        {'year': 2026, 'label': '2026'},
        {'year': 2025, 'label': '2025'},
        {'year': 2024, 'label': '2024'},
      ];

  Future<List<String>> fetchAcademicBoards() async => const ['Dhaka', 'Chattogram', 'Rajshahi', 'Sylhet', 'Cumilla', 'Jashore'];
  Future<List<Map<String, dynamic>>> fetchExamSubmissions([String? userId]) async => [];
  Future<List<Map<String, dynamic>>> fetchMistakeVault([String? userId]) async => [];
}
