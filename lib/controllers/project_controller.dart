import 'package:get/get.dart';

import '../models/project_model.dart';

class ProjectController extends GetxController {
  final projects = <ProjectModel>[
    ProjectModel(
      title: 'Reverse Minesweeper',
      description:
          'This is a bug tracker application that allows users to add bugs based on severity and displays them in their respective stacks',
      tech: 'React,Chakra UI,Express.js,Node.js',
      liveUrl: 'https://bug-tracker-fe-ten.vercel.app/',
      repoUrl: 'https://github.com/Nidhis2608/BugTrackerFE',
      image: 'assets/images/QuizApp.png',
    ),
    ProjectModel(
      title: 'Quiz Me',
      description:
          'Quiz Me is a quiz application designed to offer users an interactive platform to assess their knowledge in various subjects. It covers user authentication, quiz management, result tracking features.',
      tech: 'Node.js,Express.js',
      liveUrl: 'https://quizme-teal.vercel.app/',
      repoUrl: 'https://github.com/Nidhis2608/Logic-Lakshan-2345',
      image: 'assets/images/QuizApp.png',
    ),
    ProjectModel(
      title: 'Bon Voyage',
      description:
          'About Bon Voyage, your ultimate online vacation booking destination, is designed to transform your travel dreams into reality. Our platform presents a diverse array of destinations and accommodations, ensuring you discover the perfect match for your ideal getaway.',
      tech: 'HTML,CSS,React,Redux,JavaScript,Chakra UI',
      liveUrl:
          'https://65ae04d77f6077f381dc06a8--cheery-sprite-5f8d56.netlify.app/',
      repoUrl: 'https://github.com/Nidhis2608/Bon_Voyage-Travel',
      image: 'assets/images/QuizApp.png',
    ),
    ProjectModel(
      title: 'Bug Tracker',
      description:
          'This is a bug tracker application that allows users to add bugs based on severity and displays them in their respective stacks',
      tech: 'React,Chakra UI,Express.js,Node.js',
      liveUrl: 'https://bug-tracker-fe-ten.vercel.app/',
      repoUrl: 'https://github.com/Nidhis2608/BugTrackerFE',
      image: 'assets/images/QuizApp.png',
    ),
  ].obs;
}
