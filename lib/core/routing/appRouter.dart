import 'package:doc_care/features/Appointment/appointment.dart';
import 'package:doc_care/features/Setting/FAQ.dart';
import 'package:doc_care/features/Setting/Language.dart';
import 'package:doc_care/features/Setting/Security.dart';
import 'package:doc_care/features/Setting/notification.dart';
import 'package:doc_care/features/Setting/setting.dart';
import 'package:doc_care/features/auth/forgotPassword.dart';
import 'package:doc_care/features/auth/login.dart';
import 'package:doc_care/features/auth/register.dart';
import 'package:doc_care/features/boarding/boarding.dart';
import 'package:doc_care/features/calendar/calendar.dart';
import 'package:doc_care/features/chat/chatscreen.dart';
import 'package:doc_care/features/chat/homechat.dart';
import 'package:doc_care/features/doctor/doctor.dart';
import 'package:doc_care/features/doctor/profile_doctor.dart';
import 'package:doc_care/features/doctor/rec_doctor.dart';
import 'package:doc_care/features/home/home.dart';
import 'package:doc_care/features/home/mainscreen.dart';
import 'package:doc_care/features/map/map.dart';
import 'package:doc_care/features/profile/personal_information.dart';
import 'package:doc_care/features/specialties/Speciality.dart';
import 'package:doc_care/features/splash/splash.dart';
import 'package:go_router/go_router.dart';

class Approuter {
  static String splash = '/splash';
  static String boarding = '/boarding';
  static String login = '/login';
  static String register = '/register';
  static String forgotPassword = '/forgotPassword';
  static String home = '/home';
  static String main = '/main';
  static String speciality = '/speciality';
  static String recdoctor = '/recdoctor';
  static String doctor = '/doctor';
  static String prodoctor = '/prodoctor';
  static String appointment = '/appointment';
  static String calendar = '/calendar';
  static String personalInformation = '/personalInformation';
  static String setting = '/setting';
  static String notificationPage = '/notificationPage';
  static String faqPage = '/FAQPage';
  static String securityPage = '/securityPage';
  static String languagePage = '/languagePage';
  static String chat = '/chat';
  static String chatscreen = '/chatscreen';
  static String map = '/map';

  static GoRouter goRouter = GoRouter(initialLocation: splash, routes: [
    GoRoute(
      path: splash,
      builder: (context, state) => Splash(),
    ),
    GoRoute(
      path: boarding,
      builder: (context, state) => Boarding(),
    ),
    GoRoute(
      path: login,
      builder: (context, state) => Login(),
    ),
    GoRoute(
      path: register,
      builder: (context, state) => Register(),
    ),
    GoRoute(
      path: forgotPassword,
      builder: (context, state) => Forgotpassword(),
    ),
    GoRoute(
      path: home,
      builder: (context, state) => Home(),
    ),
    GoRoute(
      path: main,
      builder: (context, state) => Mainscreen(),
    ),
    GoRoute(
      path: speciality,
      builder: (context, state) => Speciality(),
    ),
    GoRoute(
      path: recdoctor,
      builder: (context, state) => RecDoctor(),
    ),
    GoRoute(
      path: doctor,
      builder: (context, state) {
        final spec = state.extra as Map<String, dynamic>;
        return Doctor(spec: spec);
      },
    ),
    GoRoute(
      path: prodoctor,
      builder: (context, state) {
        final spec = state.extra as Map<String, dynamic>;
        return ProfileDoctor(spec: spec);
      },
    ),
    GoRoute(
      path: appointment,
      builder: (context, state) {
        final spec = state.extra as Map<String, dynamic>;
        return Appointment(spec: spec);
      },
    ),
    GoRoute(
      path: calendar,
      builder: (context, state) => Calendar(),
    ),
    GoRoute(
      path: personalInformation,
      builder: (context, state) => PersonalInformation(),
    ),
    GoRoute(
      path: setting,
      builder: (context, state) => Setting(),
    ),
    GoRoute(
      path: notificationPage,
      builder: (context, state) => NotificationPage(),
    ),
    GoRoute(
      path: faqPage,
      builder: (context, state) => FAQPage(),
    ),
    GoRoute(
      path: securityPage,
      builder: (context, state) => SecurityPage(),
    ),
    GoRoute(
      path: languagePage,
      builder: (context, state) => LanguagePage(),
    ),
    GoRoute(
      path: chat,
      builder: (context, state) => Homechat(),
    ),
    GoRoute(
      path: chatscreen,
      builder: (context, state) {
        final room = state.extra as Map<String, dynamic>;
        return ChatScreen(room: room);
      },
    ),
    GoRoute(
      path: map,
      builder: (context, state) => MapSample(),
    )
  ]);
}
