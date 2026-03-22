import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';
import 'package:suguna_student_app/core/services/auth_api_service.dart';
import 'package:suguna_student_app/modules/assesement/bindings/assesement_bindings.dart';
import 'package:suguna_student_app/modules/assesement/views/assessment_list_screen.dart';
import 'package:suguna_student_app/modules/auth/bindings/login_binding.dart';
import 'package:suguna_student_app/modules/auth/views/login_view.dart';
import 'package:suguna_student_app/modules/bookmarked_question_view/bindings/bookmarked_questions_bindings.dart';
import 'package:suguna_student_app/modules/bookmarked_question_view/views/bookmarked_questions_view.dart';
import 'package:suguna_student_app/modules/bookmarked_question_view/views/question_details_view.dart';
import 'package:suguna_student_app/modules/home/bindings/home_binding.dart';
import 'package:suguna_student_app/modules/home/views/home_view.dart';
import 'package:suguna_student_app/modules/calendar_activity/bindings/calendar_activity_bindings.dart';
import 'package:suguna_student_app/modules/calendar_activity/views/calendar_activity_view.dart';
import 'package:suguna_student_app/modules/my_attendance/bindings/my_attendance_binding.dart';
import 'package:suguna_student_app/modules/my_attendance/views/my_attendance_view.dart';
import 'package:suguna_student_app/modules/my_circulars/bindings/my_circulars_binding.dart';
import 'package:suguna_student_app/modules/my_circulars/views/my_circulars_view.dart';
import 'package:suguna_student_app/modules/my_circulars/views/view_circulars.dart';
import 'package:suguna_student_app/modules/my_feedback/bindings/my_feedback_binding.dart';
import 'package:suguna_student_app/modules/my_feedback/views/my_feedback_view.dart';
import 'package:suguna_student_app/modules/my_fiis/bindings/my_fiis_binding.dart';
import 'package:suguna_student_app/modules/my_fiis/views/my_fiis_view.dart';
import 'package:suguna_student_app/modules/my_fiis/views/subjects_view.dart';
import 'package:suguna_student_app/modules/my_performance_report/bindings/my_performance_report_binding.dart';
import 'package:suguna_student_app/modules/my_performance_report/views/my_performance_report_view.dart';
import 'package:suguna_student_app/modules/my_profile/bindings/my_profile_binding.dart';
import 'package:suguna_student_app/modules/my_profile/views/my_profile_view.dart';
import 'package:suguna_student_app/modules/my_timetable/bindings/my_timetable_binding.dart';
import 'package:suguna_student_app/modules/my_timetable/views/my_timetable_view.dart';
import 'package:suguna_student_app/modules/package_completion_report/bindings/package_completion_report_binding.dart';
import 'package:suguna_student_app/modules/package_completion_report/views/package_completion_report_view.dart';
import 'package:suguna_student_app/modules/ptm/bindings/ptm_binding.dart';
import 'package:suguna_student_app/modules/ptm/views/ptm_details_view.dart';
import 'package:suguna_student_app/modules/ptm/views/ptm_view.dart';
import 'package:suguna_student_app/modules/student_activity/bindings/student_activity_bindings.dart';
import 'package:suguna_student_app/modules/student_activity/views/student_activity_view.dart';
import 'package:suguna_student_app/modules/support/bindings/support_binding.dart';
import 'package:suguna_student_app/modules/support/views/support_view.dart';

import '../../main.dart';
import '../../modules/assesement/views/questions_screen.dart';
import '../../modules/chats/chat_conversation_ui.dart';
import '../../modules/chats/chat_screen.dart';
import '../../modules/package_completion_report/views/package_subjects_view.dart';
import '../../modules/package_completion_report/views/pdf_viewer_page.dart';

class RouteConfig {
  static GoRouter get router => _router;
  static final AuthApiService _authService = AuthApiService();

  static final GoRouter _router = GoRouter(
    initialLocation: AppRoutes.login,
    navigatorKey: navigatorKey,
    redirect: (context, state) {
      final isAuthenticated = _authService.isAuthenticated();
      final isLoginRoute = state.matchedLocation == AppRoutes.login;

      // If user is authenticated and trying to access login, redirect to home
      if (isAuthenticated && isLoginRoute) {
        return AppRoutes.home;
      }

      // If user is not authenticated and trying to access protected routes, redirect to login
      if (!isAuthenticated && !isLoginRoute) {
        return AppRoutes.login;
      }

      // No redirect needed
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) {
          LoginBinding().dependencies();
          return const LoginView();
        },
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) {
          HomeBinding().dependencies();
          return const HomeView();
        },
      ),
      GoRoute(
        path: AppRoutes.myProfile,
        builder: (context, state) {
          MyProfileBinding().dependencies();
          return const MyProfileView();
        },
      ),
      GoRoute(
        path: AppRoutes.myTimetable,
        builder: (context, state) {
          MyTimetableBinding().dependencies();
          return const MyTimetableView();
        },
      ),
      GoRoute(
        path: AppRoutes.toPtm,
        builder: (context, state) {
          PtmBinding().dependencies();
          return const PtmView();
        },
      ),
      GoRoute(
        path: AppRoutes.ptmDetails,
        builder: (context, state) {
          return const PtmDetailsView();
        },
      ),
      GoRoute(
        path: AppRoutes.myCirculars,
        builder: (context, state) {
          MyCircularsBinding().dependencies();
          return const MyCircularsView();
        },
      ),
      GoRoute(
        path: AppRoutes.myAttendance,
        builder: (context, state) {
          MyAttendanceBinding().dependencies();
          return const MyAttendanceView();
        },
      ),
      GoRoute(
        path: AppRoutes.myPerformanceReport,
        builder: (context, state) {
          MyPerformanceReportBinding().dependencies();
          return const MyPerformanceReportView();
        },
      ),
      GoRoute(
        path: AppRoutes.myFiis,
        builder: (context, state) {
          // MyFiisBinding().dependencies();
          return const MyFiisView();
        },
      ),
      GoRoute(
        path: AppRoutes.subjectsView,
        builder: (context, state) {
          MyFiisBinding().dependencies();
          return const SubjectMaterialsView();
        },
      ),
      GoRoute(
        path: AppRoutes.subjectsViewPackage,
        builder: (context, state) {
          PackageCompletionReportBinding().dependencies();
          return const PackageSubjectsView();
        },
      ),
      GoRoute(
        path: AppRoutes.support,
        builder: (context, state) {
          SupportBinding().dependencies();
          return const SupportView();
        },
      ),
      GoRoute(
        path: AppRoutes.packageCompletionReport,
        builder: (context, state) {
          PackageCompletionReportBinding().dependencies();
          return const PackageCompletionReportView();
        },
      ),
      GoRoute(
        path: AppRoutes.myFeedback,
        builder: (context, state) {
          MyFeedbackBinding().dependencies();
          return const MyFeedbackView();
        },
      ),
      GoRoute(
        path: AppRoutes.myAssessments,
        builder: (context, state) {
          AssessmentBindings().dependencies();
          return const AssessmentListScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.mainAssessmentPage,
        builder: (context, state) {
          return const QuizQuestionPage();
        },
      ),

      GoRoute(
        path: AppRoutes.viewCirculars,
        builder: (context, state) {
          return const ViewCirculars();
        },
      ),
      GoRoute(
        path: AppRoutes.studentActivityView,
        builder: (context, state) {
          StudentActivityBindings().dependencies();
          return const StudentActivityView();
        },
      ),

      GoRoute(
        path: AppRoutes.calendarActivity,
        builder: (context, state) {
          CalendarActivityBindings().dependencies();
          return const CalendarActivityView();
        },
      ),

      GoRoute(
        path: '/pdf-viewer',
        name: 'pdfViewer',
        builder: (context, state) {
          final filePath = state.extra as String;
          return PdfViewerPage(
            filePath: filePath,
            title: 'File',
          );
        },
      ),

      GoRoute(
        path: AppRoutes.bookmarkedQuestionsView,
        builder: (context, state) {
          BookmarkedQuestionsBindings().dependencies();
          return BookmarkedQuestionsView();
        },
      ),

      GoRoute(
        path: AppRoutes.questionDetailsView,
        builder: (context, state) {
          return QuestionDetailView();
        },
      ),
      GoRoute(
        path: AppRoutes.chats,
        name: 'chats',
        builder: (context, state) {
          return const ChatHomeView();
        },
      ),
      GoRoute(
        path: AppRoutes.chatView,
        name: 'conversations',
        builder: (context, state) {
          return const ChatConversationUi();
        },
      ),
    ],
  );
}
