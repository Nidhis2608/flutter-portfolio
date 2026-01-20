import 'package:get/get.dart';
import '../models/experience_model.dart';

class ExperienceController extends GetxController {
  final experience = <ExperienceModel>[
    ExperienceModel(
      role: 'Software Engineer',
      company: 'QuickTouch Technologies Limited',
      duration: 'Jul 2025 – Present',
      location: 'Delhi, India · On-site',
      description:
          '• Developing and enhancing scalable web applications using React and JavaScript with a focus on performance and clean UI architecture.\n'
          '• Resolving bugs and implementing new features to improve user experience and application reliability.\n'
          '• Building reusable components and integrating REST APIs for efficient front-end solutions.\n',
      skills: ['React.js', 'JavaScript', 'REST APIs'],
    ),

    ExperienceModel(
      role: 'Software Engineer',
      company: 'Circle Of Games',
      duration: 'Jun 2024 – May 2025',
      location: 'Bengaluru, India · On-site',
      description:
          '• Developed and enhanced the Circle of Games app with 100k+ users using Flutter and React.\n'
          '• Implemented new features and resolved bugs to improve user engagement.\n'
          '• Managed sprint cycles and collaborated with cross-functional teams.\n'
          '• Oversaw build processes and ensured quality through QA testing.\n'
          '• Worked with Web3 technologies and Blockchain integrations.\n',
      skills: ['Flutter', 'Dart', 'React', 'Web3', 'Blockchain'],
    ),
  ].obs;
}
