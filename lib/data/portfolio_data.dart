/// Portfolio Data - Vijay Arther's Resume Data
///
/// All content data from resume structured as models.
library;

class PortfolioData {
  PortfolioData._();

  // Personal Info
  static const String name = 'Vijay Arther';
  static const String role = 'Software Engineer';
  static const String tagline = 'Flutter Developer • Mobile App Specialist';
  static const String location = 'Chennai, India';
  static const String email = 'arvijay605@gmail.com';
  static const String phone = '+91 8778667396';

  // Social Links
  static const String linkedin = 'https://linkedin.com/in/vijayarther';
  static const String github = 'https://github.com/vijayarther';

  // About / Objective
  static const String objective =
      '''Highly skilled and passionate Software Developer with a strong foundation in Software development. I have around 3 years of experience creating innovative and user-friendly Software applications in Flutter development.

Innovative individual with proven success in evaluating requirements for software development projects to design innovative solutions. Out-of-the-box thinker and problem solver dedicated to improving performance. Works well in teams and consistently delivers to deadlines.''';

  // Stats
  static const List<Map<String, String>> stats = [
    {'value': '3+', 'label': 'Years Experience'},
    {'value': '10+', 'label': 'Projects Delivered'},
    {'value': '6+', 'label': 'Apps in Production'},
  ];

  // Experience
  static const List<Experience> experiences = [
    Experience(
      title: 'Software Engineer',
      company: 'CI Global Technologies',
      location: 'Chennai',
      duration: 'Aug 2023 - Present',
      isCurrent: true,
      responsibilities: [
        'Developed and implemented responsive mobile applications using Flutter, enhancing user experience and engagement',
        'Integrated RESTful APIs and third-party libraries, optimising application performance and functionality',
        'Evaluated functionality and performance of existing software to best target new releases',
        'Kept detailed records of releases and software fixes for optimum traceability',
      ],
    ),
    Experience(
      title: 'Junior Software Engineer',
      company: 'Techno Jaws',
      location: 'Madurai',
      duration: 'Feb 2022 - Jun 2023',
      isCurrent: false,
      responsibilities: [
        'Conducted thorough testing and debugging of applications to identify and resolve issues prior to deployment',
        'Documented application processes and technical specifications to facilitate knowledge sharing among team members',
        'Worked closely with other team members to identify and remove software bugs',
      ],
    ),
  ];

  // Projects
  static const List<Project> projects = [
    Project(
      name: 'Sage - TimeSlip & Payroll',
      description:
          'Centralized Payroll & TimeSlip Tracking with automated payroll calculation, deductions, and reporting.',
      status: 'Production',
      tags: ['Flutter', 'Payroll', 'Time Tracking'],
    ),
    Project(
      name: 'Farm 7 Days',
      description:
          'End-to-end ERP for Livestock & Meat Sales with dynamic pricing, KOT printing, and offline-first sync.',
      status: 'Production',
      tags: ['Flutter', 'ERP', 'Offline Sync'],
    ),
    Project(
      name: 'Meatproteins - Meat Shop POS',
      description:
          'Cross-platform POS for meat shops with real-time inventory and weight-based billing.',
      status: 'Active',
      tags: ['Flutter', 'POS', 'Inventory'],
    ),
    Project(
      name: 'Rupos - Retail POS System',
      description:
          'Flutter-based POS with dynamic discounts, user management, DevOps deployment, and multi-platform support.',
      status: 'Live',
      tags: ['Flutter', 'Retail', 'DevOps'],
    ),
    Project(
      name: 'Spaid - Ice Hockey Streaming',
      description:
          'Real-time scores, Firebase sync, WebSocket integration for live match tracking and streaming.',
      status: 'Production',
      tags: ['Flutter', 'Firebase', 'WebSocket'],
    ),
    Project(
      name: 'Customer Order Entry',
      description:
          'Cross-platform bulk order app for distributors with offline storage, auto sync, and responsive UI.',
      status: 'Production',
      tags: ['Flutter', 'Offline', 'B2B'],
    ),
    Project(
      name: 'Teapioca - Coffee Kiosk',
      description:
          'Modern self-service kiosk app with admin setup, smooth tablet UX, and payment gateway integration.',
      status: 'Production',
      tags: ['Flutter', 'Kiosk', 'Payments'],
    ),
    Project(
      name: 'Pitch Matters',
      description:
          'Startup-investor matchmaking app using geolocation and interest matching algorithms.',
      status: 'Beta',
      tags: ['Flutter', 'Geolocation', 'Matching'],
    ),
    Project(
      name: 'Tucker - EV Charging',
      description:
          'EV charging and monitoring app with navigation, real-time status, and secure payments.',
      status: 'Beta',
      tags: ['Flutter', 'IoT', 'Maps'],
    ),
    Project(
      name: 'Fatafat - Utility & Rewards',
      description:
          'Smart utility reading app with IoT data integration, usage insights, and reward system.',
      status: 'Pilot',
      tags: ['Flutter', 'IoT', 'Gamification'],
    ),
  ];

  // Skills
  static const Map<String, List<String>> skillCategories = {
    'Mobile Development': [
      'Flutter',
      'Dart',
      'Mobile UI/UX',
      'Cross-platform Apps',
    ],
    'Backend & APIs': [
      'RESTful APIs',
      'API Integration',
      'Firebase',
      'WebSocket',
    ],
    'Database': ['SQL', 'SQLite', 'Offline Storage', 'Data Sync'],
    'Development Tools': ['Git', 'Version Control', 'DevOps', 'CI/CD'],
    'Soft Skills': [
      'Problem Solving',
      'Team Collaboration',
      'Creative Thinking',
      'Decision Making',
    ],
  };

  // All skills flat list
  static const List<String> allSkills = [
    'Flutter',
    'Dart',
    'Mobile Development',
    'API Integration',
    'Firebase',
    'WebSocket',
    'SQL',
    'Git',
    'DevOps',
    'Problem Solving',
    'Team Collaboration',
    'Code Review',
    'Technical Troubleshooting',
    'Quality Assurance',
  ];

  // Education
  static const Education education = Education(
    degree: 'Bachelor of Commerce',
    institution: 'The American College',
    location: 'Madurai, TN',
    year: '2020',
  );

  // Accomplishments
  static const List<String> accomplishments = [
    'Conducted AI training sessions and developed custom conversational bots, leading end-to-end project implementation from design to deployment',
    'Developed fully functional chatbots using n8n and AI automation, implementing real-world solutions for data extraction, workflow automation, and customer support systems',
  ];
}

// Models
class Experience {
  final String title;
  final String company;
  final String location;
  final String duration;
  final bool isCurrent;
  final List<String> responsibilities;

  const Experience({
    required this.title,
    required this.company,
    required this.location,
    required this.duration,
    required this.isCurrent,
    required this.responsibilities,
  });
}

class Project {
  final String name;
  final String description;
  final String status;
  final List<String> tags;

  const Project({
    required this.name,
    required this.description,
    required this.status,
    required this.tags,
  });
}

class Education {
  final String degree;
  final String institution;
  final String location;
  final String year;

  const Education({
    required this.degree,
    required this.institution,
    required this.location,
    required this.year,
  });
}
