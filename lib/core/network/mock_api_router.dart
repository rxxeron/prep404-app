import 'dart:convert';
import 'package:http/http.dart' as http;

/// In-memory Mock API Router for Frontend-Only Prototype Mode.
/// Serves realistic Bangladeshi university admission data for all `/api/v1/*` routes.
class MockApiRouter {
  static http.Response handleGet(String path) {
    final uri = Uri.parse(path.startsWith('/') ? path : '/$path');
    final p = uri.path;

    if (p == '/api/v1/app/bootstrap') {
      return _json(200, {
        'success': true,
        'settings': {
          'minSupportedVersion': '1.0.0',
          'latestVersion': '1.0.0',
          'maintenanceMode': false,
          'checkoutMode': 'sandbox',
        },
        'featureFlags': {
          'enableAiMentor': true,
          'enable1v1Battle': true,
          'enablePrintableOmr': true,
          'enableBkashCheckout': true,
          'enableNagadCheckout': true,
          'enableCardCheckout': true,
          'enableDashboardPromos': true,
        },
        'promotionalBanners': [
          {
            'id': 'aethermind-2026',
            'title': 'BRACU & NSU Spring 2027 Sprint',
            'subtitle': 'Zero Negative Marking • Authentic Past Papers + Socratic AI',
            'badge': 'LIVE MOCKUP',
            'actionRoute': '/exams/daily',
          },
        ],
        'universities': [
          {'id': 'bracu', 'code': 'BRACU', 'name': 'BRAC University', 'shortName': 'BRACU', 'negativeMarking': 0.0, 'applicationFee': 1750},
          {'id': 'nsu', 'code': 'NSU', 'name': 'North South University', 'shortName': 'NSU', 'negativeMarking': 0.0, 'applicationFee': 2000},
          {'id': 'aust', 'code': 'AUST', 'name': 'Ahsanullah Univ. of Sci. & Tech', 'shortName': 'AUST', 'negativeMarking': 0.0, 'applicationFee': 800},
          {'id': 'iub', 'code': 'IUB', 'name': 'Independent University, Bangladesh', 'shortName': 'IUB', 'negativeMarking': 0.0, 'applicationFee': 1500},
          {'id': 'uiu', 'code': 'UIU', 'name': 'United International University', 'shortName': 'UIU', 'negativeMarking': 0.0, 'applicationFee': 1000},
          {'id': 'ewu', 'code': 'EWU', 'name': 'East West University', 'shortName': 'EWU', 'negativeMarking': 0.0, 'applicationFee': 1500},
        ],
        'communityLinks': [
          {'id': 'discord', 'title': 'Prep404 Study Discord', 'platform': 'discord', 'url': 'https://rxxeron.github.io/prep404-aethermind'},
          {'id': 'fb', 'title': 'Admissions Bangladesh Group', 'platform': 'facebook', 'url': 'https://rxxeron.github.io/prep404-aethermind'},
        ],
      });
    }

    if (p == '/api/v1/user/streak') {
      return _json(200, {
        'success': true,
        'streak': {
          'currentStreak': 14,
          'longestStreak': 21,
          'totalXp': 11450,
          'todayCompleted': true,
          'weeklyDays': [true, true, true, true, true, true, true],
        },
      });
    }

    if (p == '/api/v1/user/notifications') {
      return _json(200, {
        'success': true,
        'notifications': [
          {
            'id': 'n1',
            'title': 'BRACU CSE Daily Live Exam Open',
            'body': 'Today’s 25-question sprint is live with 0.00 negative marking.',
            'type': 'exam',
            'isRead': false,
            'createdAt': '2026-12-02T00:15:00Z',
          },
          {
            'id': 'n2',
            'title': 'Diamond League Promotion!',
            'body': 'You climbed to #4 in your weekly Diamond League bracket.',
            'type': 'league',
            'isRead': false,
            'createdAt': '2026-12-01T18:30:00Z',
          },
          {
            'id': 'n3',
            'title': 'FSRS Mistake Vault Reminder',
            'body': '3 Calculus & Physics mistakes are due for spaced-repetition review.',
            'type': 'vault',
            'isRead': true,
            'createdAt': '2026-12-01T10:00:00Z',
          },
        ],
      });
    }

    if (p == '/api/v1/questions' || p.contains('/dynamic-session') || p.contains('/topic-practice')) {
      return _json(200, {
        'success': true,
        'questions': _mockQuestions,
        'items': _mockQuestions,
        'total': _mockQuestions.length,
      });
    }

    if (p == '/api/v1/daily-test/today') {
      return _json(200, {
        'success': true,
        'exam': {
          'id': 'daily-bracu-2026-12-02',
          'slug': 'daily-bracu-sprint',
          'title': 'Daily Live Admission Sprint (BRACU / NSU)',
          'universityCode': uri.queryParameters['university'] ?? 'BRACU',
          'durationMinutes': 20,
          'totalMarks': 25,
          'negativeMarking': 0.0,
          'participantsCount': 418,
          'questions': _mockQuestions,
        },
      });
    }

    if (p == '/api/v1/exam/live') {
      return _json(200, {
        'success': true,
        'exams': [
          {
            'id': 'ex1',
            'slug': 'bracu-cse-model-1',
            'title': 'BRACU CSE Full Model Test #1',
            'universityCode': 'BRACU',
            'durationMinutes': 60,
            'questionCount': 60,
            'negativeMarking': 0.0,
            'status': 'live',
          },
          {
            'id': 'ex2',
            'slug': 'nsu-bba-cse-mock-2',
            'title': 'NSU Admission Official Mock #2',
            'universityCode': 'NSU',
            'durationMinutes': 60,
            'questionCount': 60,
            'negativeMarking': 0.0,
            'status': 'live',
          },
          {
            'id': 'ex3',
            'slug': 'du-ka-science-mock',
            'title': 'DU KA Science Standard Test',
            'universityCode': 'DU KA',
            'durationMinutes': 45,
            'questionCount': 60,
            'negativeMarking': 0.25,
            'status': 'upcoming',
          },
        ],
      });
    }

    if (p.contains('/breakdown')) {
      return _json(200, {
        'success': true,
        'uni_exam': [
          {'id': 'u1', 'slug': 'bracu-2024', 'title': 'BRACU Spring 2024 Past Paper', 'questionCount': 60},
          {'id': 'u2', 'slug': 'bracu-2023', 'title': 'BRACU Fall 2023 Past Paper', 'questionCount': 60},
        ],
        'model_test': [
          {'id': 'm1', 'slug': 'bracu-mt-1', 'title': 'Official Model Test #1', 'questionCount': 60},
          {'id': 'm2', 'slug': 'bracu-mt-2', 'title': 'Official Model Test #2', 'questionCount': 60},
        ],
        'section_exam': [
          {'id': 's1', 'slug': 'bracu-math', 'title': 'Higher Math & Calculus Section', 'questionCount': 25},
          {'id': 's2', 'slug': 'bracu-eng', 'title': 'English & Comprehension Section', 'questionCount': 25},
        ],
      });
    }

    if (p == '/api/v1/user/vault/summary') {
      return _json(200, {
        'success': true,
        'totalMistakes': 12,
        'dueToday': 4,
        'masteredCount': 28,
        'topics': [
          {'topicId': 'calc', 'topicName': 'Calculus — Integration', 'subject': 'Higher Math', 'mistakeCount': 5},
          {'topicId': 'mech', 'topicName': 'Work, Energy & Power', 'subject': 'Physics', 'mistakeCount': 4},
          {'topicId': 'eqm', 'topicName': 'Chemical Equilibrium', 'subject': 'Chemistry', 'mistakeCount': 3},
        ],
      });
    }

    if (p == '/api/v1/admission-plan/patterns') {
      return _json(200, {
        'success': true,
        'patterns': [
          {'universityCode': 'BRACU', 'name': 'BRAC University', 'negativeMarking': 0.0, 'totalMarks': 100, 'durationMinutes': 90},
          {'universityCode': 'NSU', 'name': 'North South University', 'negativeMarking': 0.0, 'totalMarks': 100, 'durationMinutes': 90},
          {'universityCode': 'AUST', 'name': 'AUST', 'negativeMarking': 0.0, 'totalMarks': 100, 'durationMinutes': 90},
        ],
      });
    }

    if (p == '/api/v1/admission-plan/journey') {
      return _json(200, {
        'success': true,
        'universityCode': uri.queryParameters['universityCode'] ?? 'BRACU',
        'milestones': [
          {'id': 'm1', 'title': 'Vectors & Kinematics', 'subject': 'Physics', 'status': 'completed', 'xp': 120},
          {'id': 'm2', 'title': 'Matrices & Determinants', 'subject': 'Higher Math', 'status': 'completed', 'xp': 150},
          {'id': 'm3', 'title': 'Calculus: Limits & Integration', 'subject': 'Higher Math', 'status': 'active', 'xp': 200},
          {'id': 'm4', 'title': 'English Comprehension & Grammar', 'subject': 'English', 'status': 'locked', 'xp': 140},
        ],
      });
    }

    if (p == '/api/v1/ai/fleet/status') {
      return _json(200, {'success': true, 'online': true, 'model': 'Prep404 Socratic Engine (Mock)'});
    }

    if (p == '/api/v1/ai/chat/sessions') {
      return _json(200, {
        'success': true,
        'sessions': [
          {
            'id': 'sess-1',
            'title': 'Calculus Integration Doubt',
            'updatedAt': '2026-12-02T00:30:00Z',
          },
        ],
      });
    }

    if (p.contains('/api/v1/ai/chat/sessions/') && p.endsWith('/messages')) {
      return _json(200, {
        'success': true,
        'messages': [
          {
            'id': 'm1',
            'role': 'user',
            'content': 'How do I integrate x * e^(x^2) from 0 to 1?',
            'createdAt': '2026-12-02T00:30:00Z',
          },
          {
            'id': 'm2',
            'role': 'assistant',
            'content': r'Great question! Instead of jumping straight to the answer, look at the exponent $x^2$. What is its derivative $\frac{d}{dx}(x^2)$? Try substituting $u = x^2$!',
            'createdAt': '2026-12-02T00:30:02Z',
          },
        ],
      });
    }

    if (p == '/api/v1/billing/plans') {
      return _json(200, {
        'success': true,
        'plans': [
          {'id': 'free', 'name': 'Free Explorer', 'priceBdt': 0, 'period': 'forever'},
          {'id': 'pro', 'name': 'Prep404 Pro', 'priceBdt': 299, 'period': 'month'},
          {'id': 'season', 'name': 'Admission Season Pass', 'priceBdt': 1499, 'period': '6 months'},
        ],
      });
    }

    if (p == '/api/v1/billing/my-subscription') {
      return _json(200, {
        'success': true,
        'subscription': {'planId': 'pro', 'planName': 'Prep404 Pro (Demo)', 'status': 'active'},
      });
    }

    if (p == '/api/v1/omr-packs/my-history') {
      return _json(200, {
        'success': true,
        'packs': [
          {'id': 'pack-1', 'shortCode': 'P404-BRACU-01', 'title': 'BRACU CSE 20-MCQ Practice OMR', 'questionCount': 20, 'createdAt': '2026-12-01T16:00:00Z'},
        ],
      });
    }

    return _json(200, {'success': true});
  }

  static http.Response handlePost(String path, Object? body) {
    final p = Uri.parse(path.startsWith('/') ? path : '/$path').path;

    if (p == '/api/v1/ai/chat/sessions') {
      return _json(200, {
        'success': true,
        'session': {'id': 'sess-demo', 'title': 'Socratic Study Session'},
      });
    }

    if (p.contains('/api/v1/ai/chat/sessions/') && p.endsWith('/messages')) {
      return _json(200, {
        'success': true,
        'reply': {
          'id': 'ai-reply-${DateTime.now().millisecondsSinceEpoch}',
          'role': 'assistant',
          'content': 'Let’s break this down step by step! First, identify the core formula or conservation law that connects the given quantities. What variables do you already have?',
        },
      });
    }

    return _json(200, {'success': true});
  }

  static http.Response _json(int code, Map<String, dynamic> data) {
    return http.Response(
      jsonEncode(data),
      code,
      headers: const {'content-type': 'application/json; charset=utf-8'},
    );
  }

  static const List<Map<String, dynamic>> _mockQuestions = [
    {
      'id': 'q1',
      'subject': 'Higher Math',
      'chapter': 'Calculus — Integration',
      'university': "BRACU CSE '24",
      'difficulty': 'Medium',
      'questionText': r'Evaluate the definite integral: $\int_0^1 x e^{x^2}\,dx$',
      'options': [r'$\frac{e - 1}{2}$', r'$e - 1$', r'$\frac{e + 1}{2}$', r'$\frac{e^2}{2}$'],
      'correctIndex': 0,
      'explanation': r'Substitute $u = x^2 \Rightarrow du = 2x\,dx$. Thus $\frac{1}{2}\int_0^1 e^u\,du = \frac{e - 1}{2}$.',
    },
    {
      'id': 'q2',
      'subject': 'Physics',
      'chapter': 'Work, Energy & Power',
      'university': "DU KA '23",
      'difficulty': 'Medium',
      'questionText': r'A $2\text{ kg}$ block is thrown upward at $20\text{ m/s}$ ($g = 10\text{ m/s}^2$). At what height is $KE = PE$?',
      'options': ['5 m', '10 m', '15 m', '20 m'],
      'correctIndex': 1,
      'explanation': r'Initial $KE = \frac{1}{2}(2)(20)^2 = 400\text{ J}$. When $KE = PE$, $PE = 200\text{ J} \Rightarrow 2(10)h = 200 \Rightarrow h = 10\text{ m}$.',
    },
    {
      'id': 'q3',
      'subject': 'English',
      'chapter': 'Sentence Correction',
      'university': "NSU '24",
      'difficulty': 'Easy',
      'questionText': 'Choose the grammatically correct sentence:',
      'options': [
        'Neither the mentor nor the students was present.',
        'Neither the mentor nor the students were present.',
        'Neither the mentor or the students were present.',
        'Neither the mentor nor the students is present.',
      ],
      'correctIndex': 1,
      'explanation': "With 'neither...nor', the verb agrees with the nearer plural subject ('students'), so 'were' is correct.",
    },
    {
      'id': 'q4',
      'subject': 'Chemistry',
      'chapter': 'Chemical Equilibrium',
      'university': "BUET '23",
      'difficulty': 'Hard',
      'questionText': r'For $N_2(g) + 3H_2(g) \rightleftharpoons 2NH_3(g)$ ($\Delta H = -92\text{ kJ}$), which condition maximizes $NH_3$ yield?',
      'options': [
        'High temperature & low pressure',
        'Low temperature & high pressure',
        'High temperature & high pressure',
        'Inert gas at constant volume',
      ],
      'correctIndex': 1,
      'explanation': r'Exothermic forward reaction ($\Delta H < 0$) with fewer product gas moles ($4 \to 2$) favors low temperature and high pressure.',
    },
  ];
}
