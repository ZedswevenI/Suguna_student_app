import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/component/student_header.dart';
import 'package:suguna_student_app/modules/home/controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = ResponsiveHelper.isTablet(context);
    final media = MediaQuery.of(context);
    final isLandscape = media.orientation == Orientation.landscape;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppAppBar(
        title: AppStrings.appName,
        showBackButton: false,
        actions: [
          Obx(() => controller.isMdmManaged.value
              ? const SizedBox.shrink()
              : IconButton(
                  icon: const Icon(Icons.logout),
                  onPressed: () => controller.showLogoutDialog(context),
                )),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(isTablet ? 24 : 16),
          child: Column(
            children: [
              StudentHeader(isTablet: isTablet),
              GridView.count(
                shrinkWrap: true,
                physics: ClampingScrollPhysics(),
                crossAxisCount: isTablet ? isLandscape ? 4 : 3 : 2,
                crossAxisSpacing: isTablet ? 20 : 16,
                mainAxisSpacing: isTablet ? 20 : 16,
                childAspectRatio: isTablet ? isLandscape ? 1.8 : 1.5 : 1.1,
                children: [
                  _modernCard(
                    title: AppStrings.myProfile,
                    subtitle: "Personal details",
                    icon: Icons.person_outline,
                    gradient: _gradBlue(),
                    onTap: controller.navigateToMyProfile,
                  ),
                  _modernCard(
                    title: AppStrings.myTimetable,
                    subtitle: "Daily schedule",
                    icon: Icons.calendar_month_outlined,
                    gradient: _gradIndigo(),
                    onTap: controller.navigateToMyTimetable,
                  ),
                  _modernCard(
                    title: AppStrings.bookmarkedQuestions,
                    subtitle: "Daily schedule",
                    icon: Icons.bookmark_added_outlined,
                    gradient: _gradIndigo(),
                    onTap: controller.navigateToQuestions,
                  ),
                  // _modernCard(
                  //   title: AppStrings.studentActivity,
                  //   subtitle: "Track student activities",
                  //   icon: Icons.games_sharp,
                  //   gradient: _gradTeal(),
                  //   onTap: controller.navigateToActivities,
                  // ),
                  _modernCard(
                    title: AppStrings.calendarActivity,
                    subtitle: "Events & schedules",
                    icon: Icons.event,
                    gradient: _gradSky(),
                    onTap: controller.navigateToCalendarActivity,
                  ),
                  _modernCard(
                    title: AppStrings.myCirculars,
                    subtitle: "Latest updates",
                    icon: Icons.notifications_none,
                    gradient: _gradPurple(),
                    onTap: controller.navigateToMyCirculars,
                  ),
                  _modernCard(
                    title: AppStrings.myAttendance,
                    subtitle: "Track presence",
                    icon: Icons.check_circle_outline,
                    gradient: _gradSky(),
                    onTap: controller.navigateToMyAttendance,
                  ),
                  // _modernCard(
                  //   title: AppStrings.myChats,
                  //   subtitle: "Discussions",
                  //   icon: Icons.chat_outlined,
                  //   gradient: _gradOrange(),
                  //   onTap: controller.navigateToChats,
                  // ),
                  _modernCard(
                    title: AppStrings.ptm,
                    subtitle: "PTM",
                    icon: Icons.mark_chat_unread_outlined,
                    gradient: _gradOrange(),
                    onTap: controller.navigateToPtm,
                  ),
                  _modernCard(
                    title: AppStrings.performanceReport,
                    subtitle: "Scores & progress",
                    icon: Icons.insights_outlined,
                    gradient: _gradNavy(),
                    onTap: controller.navigateToMyPerformanceReport,
                  ),
                  _modernCard(
                    title: AppStrings.myFiis,
                    subtitle: "Materials",
                    icon: Icons.menu_book_sharp,
                    gradient: _gradGreen(),
                    onTap: controller.navigateToMyFiis,
                  ),
                  _modernCard(
                    title: AppStrings.support,
                    subtitle: "Need help?",
                    icon: Icons.support_agent_outlined,
                    gradient: _gradGold(),
                    onTap: controller.navigateToSupport,
                  ),
                  _modernCard(
                    title: AppStrings.packageCompletion,
                    subtitle: "Materials",
                    icon: Icons.task_alt_outlined,
                    gradient: _gradOrange(),
                    onTap: controller.navigateToPackageCompletionReport,
                  ),
                  Obx(() => controller.feedbackEnabled.value
                      ? _modernCard(
                          title: AppStrings.myFeedback,
                          subtitle: "Your feedback",
                          icon: Icons.feedback_outlined,
                          gradient: _gradTeal(),
                          onTap: controller.navigateToMyFeedback,
                        )
                      : const SizedBox.shrink()),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
  Widget _modernCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Gradient gradient,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 20, left: 20, bottom: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon container
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: gradient,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      title,
                      style: AppTextStyle.titleMedium,
                      fontWeight: FontWeight.w700,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    AppText(
                      subtitle,
                      style: AppTextStyle.bodySmall,
                      color: Colors.grey[600],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Gradient _gradOrangeOne() =>
      const LinearGradient(colors: [Color(0xFFD1855C), Color(0xFFE9A37A)]);
  Gradient _gradBlue() =>
      const LinearGradient(colors: [Color(0xFF4E61D3), Color(0xFF6E7FF3)]);
  Gradient _gradIndigo() =>
      const LinearGradient(colors: [Color(0xFF3F51B5), Color(0xFF5C6BC0)]);
  Gradient _gradPurple() =>
      const LinearGradient(colors: [Color(0xFF8F0177), Color(0xFFB43FA0)]);
  Gradient _gradSky() =>
      const LinearGradient(colors: [Color(0xFF8CA9FF), Color(0xFFB4C6FF)]);
  Gradient _gradNavy() =>
      const LinearGradient(colors: [Color(0xFF2D3C59), Color(0xFF415A77)]);
  Gradient _gradGreen() =>
      const LinearGradient(colors: [Color(0xFF94A378), Color(0xFFB7C6A0)]);
  Gradient _gradGold() =>
      const LinearGradient(colors: [Color(0xFFE5BA41), Color(0xFFF1D57A)]);
  Gradient _gradOrange() =>
      const LinearGradient(colors: [Color(0xFFD1855C), Color(0xFFE9A37A)]);
  Gradient _gradTeal() =>
      const LinearGradient(colors: [Color(0xFF5A9CB5), Color(0xFF7FBAD0)]);

}
