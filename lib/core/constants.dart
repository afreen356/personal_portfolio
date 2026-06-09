class AppConstants {
  // Personal Info
  static const String name = 'Ayshath Jabeena Afreen';
  static const String title = 'Flutter Developer';
  static const String tagline = 'Building scalable cross-platform Mobile, Web, and PWAs.';
  static const String phone = '+91 9037604616';
  static const String email = 'afriafreen30@gmail.com';
  static const String web3FormsAccessKey = 'YOUR_WEB3FORMS_ACCESS_KEY_HERE';
  
  static const String github = 'https://github.com/afreen356';
  static const String linkedin = 'https://www.linkedin.com/in/ayshath-jabeena-afreen-k-h-62bb792b4/';
  static const String leetcode = 'https://leetcode.com/u/afree356/';

  // Content
  static const String profileSummary = 
    'Flutter Developer with professional experience building scalable cross-platform Mobile, Web, and Progressive Web Applications (PWA) using Flutter and Dart. Skilled in Clean Architecture, BLoC, Provider, GetX, RESTful API integration, Firebase services, WebSocket communication, payment gateway integration, and responsive UI development. Experienced in healthcare and e-commerce domains, delivering production-ready applications with a focus on performance, maintainability, and user experience.';

  static const List<Map<String, dynamic>> skills = [
    {
      'category': 'Languages',
      'items': ['Dart', 'Python', 'Java', 'C', 'HTML', 'CSS']
    },
    {
      'category': 'Frameworks & SDKs',
      'items': ['Flutter', 'Bootstrap']
    },
    {
      'category': 'State Management',
      'items': ['BLoC', 'Provider', 'GetX']
    },
    {
      'category': 'Architecture',
      'items': ['Clean Architecture', 'App Architecture', 'MVC']
    },
    {
      'category': 'Backend & Databases',
      'items': ['Firebase', 'Firestore', 'Hive', 'SQLite']
    },
    {
      'category': 'API & Networking',
      'items': ['REST API', 'Dio', 'HTTP', 'WebSocket']
    },
    {
      'category': 'Tools',
      'items': ['Git', 'GitHub', 'Postman', 'Android Studio', 'VS Code', 'Figma']
    },
  ];

  static const List<Map<String, String>> experience = [
    {
      'role': 'Flutter Developer',
      'company': 'DimensionLeap',
      'duration': 'July 2025 – Present',
      'logo': 'asset/dimensionleap_technologies_pvt_ltd_logo.jpg',
      'project': 'Healthcare Mobile Application & PWA',
      'description': '• Led end-to-end development of a healthcare mobile application and PWA using Flutter, collaborating with designers, backend developers, and QA teams.\n• Developed core healthcare workflows including Consultation Booking, Service Booking, Lab Test Booking, and Medicine Ordering modules.\n• Integrated RESTful APIs using Dio and HTTP, ensuring seamless communication between frontend and backend services.\n• Implemented real-time chat functionality using WebSocket technology to support instant communication between users and healthcare providers.\n• Integrated location services to improve service accessibility and user experience.\n• Implemented PayU payment gateway to support secure online transactions and booking payments.\n• Designed reusable and maintainable modules following Clean Architecture and Provider state management principles.\n• Performed API testing, debugging, and validation using Postman to ensure application reliability and performance.\n• Collaborated in agile development processes using Git and GitHub, participating in code reviews, sprint planning, and feature releases.',
    },
    {
      'role': 'Flutter Developer Intern',
      'company': 'Bylukz',
      'duration': 'May 2025 – July 2025',
      'logo': 'asset/bylukz_corporation_private_limited_logo.jpg',
      'project': 'Bylukz E-commerce Application (Version 2)',
      'description': '• Contributed to the development and enhancement of Version 2 of the Bylukz e-commerce application using Flutter.\n• Implemented new features and UI improvements to enhance user experience and application usability.\n• Integrated RESTful APIs for product management, user interactions, and business workflows.\n• Developed responsive and reusable UI components while maintaining consistency across application modules.\n• Applied Clean Architecture and BLoC state management to improve scalability, maintainability, and code organization.\n• Assisted in debugging, testing, and performance optimization to improve application stability and responsiveness.\n• Collaborated closely with senior developers during feature implementation, issue resolution, and release activities.',
    },
    {
      'role': 'Flutter Developer Student',
      'company': 'Brototype, Calicut',
      'duration': 'Training Program',
      'logo': 'asset/brototype_logo.jpg',
      'project': 'Comprehensive Flutter Development Training',
      'description': '• Underwent intensive, hands-on training in Flutter and Dart, focusing on building scalable mobile applications.\n• Developed multiple real-world clone applications and practice projects focusing on state management, API integration, and clean architecture.\n• Collaborated with peers in an agile learning environment, participating in code reviews and strict deadline-driven project development.\n• Gained practical experience with Firebase, REST APIs, and modern app architecture patterns.',
      'certificateLink': 'https://brocamp.brototype.com/portfolio?id=0fbe16c2-49bd-4249-8868-652c68af0e0d',
    }
  ];

  static const List<Map<String, String>> projects = [
    {
      'title': 'Healthcare Mobile Application & PWA',
      'category': 'HEALTHCARE / PWAs',
      'techStack': 'Flutter · Dart · Provider · REST API · Dio · WebSocket · Firebase · PayU · Git',
      'description': '• Led end-to-end development of a healthcare mobile application and PWA using Flutter, collaborating with designers, backend developers, and QA teams.\n• Developed core healthcare workflows including Consultation Booking, Service Booking, Lab Test Booking, and Medicine Ordering modules.\n• Integrated RESTful APIs using Dio and HTTP, ensuring seamless communication between frontend and backend services.\n• Implemented real-time chat functionality using WebSocket technology to support instant communication between users and healthcare providers.\n• Integrated location services to improve service accessibility and user experience.\n• Implemented PayU payment gateway to support secure online transactions and booking payments.\n• Designed reusable and maintainable modules following Clean Architecture and Provider state management principles.\n• Performed API testing, debugging, and validation using Postman to ensure application reliability and performance.\n• Collaborated in agile development processes using Git and GitHub, participating in code reviews, sprint planning, and feature releases.',
      'liveLink': '#',
      'githubLink': '#'
    },
    {
      'title': 'Bylukz E-commerce Application (Version 2)',
      'category': 'E-COMMERCE APP',
      'techStack': 'Flutter · Dart · BLoC · REST API · Git',
      'description': '• Contributed to the development and enhancement of Version 2 of the Bylukz e-commerce application using Flutter.\n• Implemented new features and UI improvements to enhance user experience and application usability.\n• Integrated RESTful APIs for product management, user interactions, and business workflows.\n• Developed responsive and reusable UI components while maintaining consistency across application modules.\n• Applied Clean Architecture and BLoC state management to improve scalability, maintainability, and code organization.\n• Assisted in debugging, testing, and performance optimization to improve application stability and responsiveness.\n• Collaborated closely with senior developers during feature implementation, issue resolution, and release activities.',
      'liveLink': '#',
      'githubLink': '#'
    },
    {
      'title': 'Livilon | Customized Sofa Furniture App',
      'category': 'MOBILE & DESKTOP APP',
      'techStack': 'Flutter · Dart · Firebase Auth · Firebase Realtime DB · Amazon S3 · BLoC · Razorpay · Clean Architecture',
      'description': '• Cross-platform furniture shopping app for Android, Web, and Windows with sofa customization (dimensions & features).\n• Implemented Firebase Authentication, real-time chat, Razorpay payment gateway, and Amazon S3 image storage.\n• Structured with Clean Architecture and BLoC for maintainable, scalable codebase.',
      'liveLink': '#',
      'githubLink': '#'
    },
    {
      'title': 'QuizWorld | Quiz Application',
      'category': 'MOBILE APPLICATION',
      'techStack': 'Flutter · Dart · Firebase Authentication · Cloud Firestore',
      'description': '• Multi-category quiz app with real-time leaderboard, countdown timer, and score tracking across quizzes.\n• Integrated Firebase Authentication for secure login and Cloud Firestore for quiz data and user progress.',
      'liveLink': '#',
      'githubLink': '#'
    }
  ];
}
