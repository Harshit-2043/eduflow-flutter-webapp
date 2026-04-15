import 'dart:async';

import '../domain/course.dart';

class CourseService {
  Future<List<Course>> fetchCourses() async {
    await Future<void>.delayed(const Duration(milliseconds: 700));

    return const [
      Course(
        id: 'flutter-bootcamp',
        title: 'Flutter Development Bootcamp',
        shortDescription:
            'Build beautiful cross-platform apps with modern Flutter patterns.',
        description:
            'A complete bootcamp covering responsive UI, Riverpod state management, clean architecture, navigation, and production-ready app delivery.',
        instructor: 'Sophie Turner',
        imageUrl:
            'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=1200&q=80',
        duration: '8h 20m',
        progress: 0.72,
        accentValue: 0xFF5B67F7,
        lessons: [
          'Getting started with Dart',
          'Widgets and layouts',
          'State management with Riverpod',
          'Networking and repositories',
          'Animations and polish',
        ],
      ),
      Course(
        id: 'react-mastery',
        title: 'React Mastery',
        shortDescription:
            'Master components, hooks, state, and scalable front-end architecture.',
        description:
            'Learn how to design maintainable React applications with reusable components, data fetching strategies, and effective UI composition.',
        instructor: 'David Kim',
        imageUrl:
            'https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&w=1200&q=80',
        duration: '6h 45m',
        progress: 0.48,
        accentValue: 0xFF00B8D9,
        lessons: [
          'Component architecture',
          'Hooks and state',
          'Routing patterns',
          'API integration',
          'Testing and optimization',
        ],
      ),
      Course(
        id: 'dsa',
        title: 'Data Structures & Algorithms',
        shortDescription:
            'Sharpen problem-solving with practical algorithm design.',
        description:
            'Build a strong foundation in arrays, trees, graphs, recursion, and algorithmic analysis to improve interview and engineering performance.',
        instructor: 'Priya Shah',
        imageUrl:
            'https://images.unsplash.com/photo-1526379095098-d400fd0bf935?auto=format&fit=crop&w=1200&q=80',
        duration: '10h 10m',
        progress: 0.31,
        accentValue: 0xFFFF8A65,
        lessons: [
          'Big O essentials',
          'Arrays and hash maps',
          'Stacks and queues',
          'Trees and graphs',
          'Dynamic programming',
        ],
      ),
      Course(
        id: 'ui-ux',
        title: 'UI/UX Design Fundamentals',
        shortDescription:
            'Craft intuitive, user-centered experiences with strong visual design.',
        description:
            'Discover typography, spacing systems, accessibility, wireframing, and design thinking to create interfaces users love.',
        instructor: 'Ava Martinez',
        imageUrl:
            'https://images.unsplash.com/photo-1545239351-1141bd82e8a6?auto=format&fit=crop&w=1200&q=80',
        duration: '5h 25m',
        progress: 0.84,
        accentValue: 0xFF7C4DFF,
        lessons: [
          'Design principles',
          'Color and typography',
          'User flows',
          'Prototyping essentials',
          'Accessibility checklist',
        ],
      ),
      Course(
        id: 'ml-basics',
        title: 'Machine Learning Basics',
        shortDescription:
            'Understand core ML concepts and build first predictive models.',
        description:
            'Explore supervised learning, model evaluation, feature engineering, and practical workflows for beginner-friendly machine learning projects.',
        instructor: 'Noah Patel',
        imageUrl:
            'https://images.unsplash.com/photo-1485827404703-89b55fcc595e?auto=format&fit=crop&w=1200&q=80',
        duration: '7h 15m',
        progress: 0.26,
        accentValue: 0xFF26A69A,
        lessons: [
          'What is machine learning?',
          'Preparing datasets',
          'Regression and classification',
          'Model evaluation',
          'Deploying simple models',
        ],
      ),
      Course(
        id: 'node-backend',
        title: 'Node.js Backend Development',
        shortDescription:
            'Build scalable APIs, authentication, and backend workflows.',
        description:
            'Create production-grade Node.js services with Express, database integration, authentication flows, validation, and deployment essentials.',
        instructor: 'Mason Lee',
        imageUrl:
            'https://images.unsplash.com/photo-1555066931-4365d14bab8c?auto=format&fit=crop&w=1200&q=80',
        duration: '6h 05m',
        progress: 0.59,
        accentValue: 0xFF43A047,
        lessons: [
          'REST API fundamentals',
          'Authentication and sessions',
          'Database integration',
          'Validation and middleware',
          'Deployment workflow',
        ],
      ),
    ];
  }
}
