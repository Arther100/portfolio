/// Chat Service - AI chatbot response logic
library;

import '../../../data/portfolio_data.dart';

class ChatService {
  static String getResponse(String userMessage) {
    final message = userMessage.toLowerCase().trim();

    // Greetings
    if (_containsAny(message, ['hi', 'hello', 'hey', 'hola', 'greetings'])) {
      return "Hello! 👋 I'm Vijay's AI assistant. I can tell you about his skills, projects, experience, or how to contact him. What would you like to know?";
    }

    // Name / Who
    if (_containsAny(message, [
      'who',
      'name',
      'about you',
      'yourself',
      'introduce',
    ])) {
      return "I'm representing ${PortfolioData.name}, a ${PortfolioData.role} based in ${PortfolioData.location}. ${PortfolioData.objective.split('.').first}.";
    }

    // Skills
    if (_containsAny(message, [
      'skill',
      'technology',
      'tech stack',
      'know',
      'expertise',
      'good at',
    ])) {
      final skills = PortfolioData.allSkills.take(8).join(', ');
      return "Vijay's key skills include: $skills, and more! He specializes in Flutter development with 3+ years of experience building mobile and web applications.";
    }

    // Flutter specific
    if (_containsAny(message, ['flutter', 'dart', 'mobile'])) {
      return "Flutter is Vijay's primary expertise! He has built ${PortfolioData.projects.length}+ applications using Flutter, including POS systems, ERP solutions, kiosk apps, and real-time streaming apps. He's proficient in state management, offline-first architecture, and cross-platform development.";
    }

    // Experience
    if (_containsAny(message, [
      'experience',
      'work',
      'job',
      'career',
      'company',
      'worked',
    ])) {
      final current = PortfolioData.experiences.first;
      final previous = PortfolioData.experiences.last;
      return "Vijay currently works as ${current.title} at ${current.company} (${current.duration}). Previously, he was ${previous.title} at ${previous.company}. In total, he has 3+ years of professional software development experience.";
    }

    // Projects
    if (_containsAny(message, [
      'project',
      'built',
      'developed',
      'app',
      'application',
      'work on',
    ])) {
      final projectNames = PortfolioData.projects
          .take(5)
          .map((p) => p.name)
          .join(', ');
      return "Vijay has worked on ${PortfolioData.projects.length}+ projects including: $projectNames, and more. These range from POS systems and ERP solutions to real-time sports streaming apps!";
    }

    // Specific projects
    if (_containsAny(message, ['sage', 'timeslip', 'payroll'])) {
      return "Sage - TimeSlip & Payroll is a centralized payroll tracking system with automated payroll calculation, deductions, and reporting. It's currently in production!";
    }

    if (_containsAny(message, ['farm', 'livestock', 'meat'])) {
      return "Farm 7 Days is an end-to-end ERP for Livestock & Meat Sales featuring dynamic pricing, KOT printing, and offline-first sync capabilities. Vijay built this using Flutter.";
    }

    if (_containsAny(message, ['rupos', 'pos', 'retail'])) {
      return "Rupos is a Retail POS System with dynamic discounts, user management, DevOps deployment, and multi-platform support. It's currently live and serving real customers!";
    }

    // Education
    if (_containsAny(message, [
      'education',
      'degree',
      'study',
      'college',
      'university',
      'qualification',
    ])) {
      final edu = PortfolioData.education;
      return "Vijay holds a ${edu.degree} from ${edu.institution}, ${edu.location} (${edu.year}). While his degree is in Commerce, his passion for technology led him to become a skilled software developer.";
    }

    // Contact
    if (_containsAny(message, [
      'contact',
      'reach',
      'email',
      'phone',
      'call',
      'hire',
      'connect',
    ])) {
      return "You can reach Vijay via:\n📧 Email: ${PortfolioData.email}\n📞 Phone: ${PortfolioData.phone}\n📍 Location: ${PortfolioData.location}\n\nHe's open to new opportunities!";
    }

    // Location
    if (_containsAny(message, [
      'location',
      'where',
      'based',
      'city',
      'country',
      'live',
    ])) {
      return "Vijay is based in ${PortfolioData.location}. He's open to remote work and relocation opportunities!";
    }

    // AI / Chatbot accomplishments
    if (_containsAny(message, ['ai', 'chatbot', 'automation', 'n8n'])) {
      return "Vijay has experience with AI and automation! He's conducted AI training sessions, developed conversational chatbots, and built automation solutions using n8n. He loves exploring how AI can enhance applications.";
    }

    // Accomplishments
    if (_containsAny(message, ['accomplish', 'achieve', 'award', 'proud'])) {
      return "Some of Vijay's accomplishments:\n• Conducted AI training sessions and developed custom conversational bots\n• Built fully functional chatbots using n8n and AI automation\n• Successfully delivered ${PortfolioData.projects.length}+ projects to production";
    }

    // Thanks
    if (_containsAny(message, ['thank', 'thanks', 'helpful', 'great'])) {
      return "You're welcome! 😊 Feel free to ask me anything else about Vijay's skills, projects, or experience. I'm here to help!";
    }

    // Bye
    if (_containsAny(message, ['bye', 'goodbye', 'see you', 'later'])) {
      return "Goodbye! 👋 Thanks for learning about Vijay. Feel free to reach out to him directly if you'd like to collaborate!";
    }

    // Fallback
    return "I can help you learn about Vijay's:\n• 🛠️ Skills (Flutter, APIs, databases)\n• 💼 Experience (3+ years)\n• 🚀 Projects (${PortfolioData.projects.length}+ apps)\n• 📚 Education\n• 📬 Contact info\n\nWhat would you like to know?";
  }

  static bool _containsAny(String text, List<String> keywords) {
    return keywords.any((keyword) => text.contains(keyword));
  }

  // Quick suggestions for the chat
  static List<String> get quickSuggestions => [
    'What are your skills?',
    'Tell me about your projects',
    'How can I contact you?',
    'What\'s your experience?',
  ];
}
