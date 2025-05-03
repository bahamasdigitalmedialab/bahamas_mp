class ApiEnds {
  ApiEnds._();

  static ApiEnds instance = ApiEnds._();

  final imageBaseUrl =
      "https://api-ap-south-mum-1.openstack.acecloudhosting.com:8080/invent-colab-obj-bucket/";

  final login = "app/auth/login";
  final register = "app/auth/sign-up";
  final socialLogin = "";
  final forgotPassword = "app/auth/forget-password";
  final otpVerify = "app/auth/verify-otp";
  final reSendOtpVerify = "app/auth/resend-otp";
  final resetPassword = "app/auth/reset-password";
  final addStudent = "app/students/add";
  final changePassword = "app/user/change-password";
  final getStudentsList = "app/students/list";
  final deleteStudent = "app/students/delete-account";
  final updateParentProfile = "app/user/update-parent-profile";
  final studentCreateUpdateProfile = "app/user/update-profile";
  final occupationApiEndPoint = "app/common/occupation";
  final deleteAccount = "app/user/delete-account";
  final termsContent = "app/content/list-app?slug=";
  final loginProfile = "app/user/get-profile";
  final updateStudentProfile = "app/user/update-profile";
  final occupationGetApi = "app/common/occupation";
  final notificationGetApi = "app/notification/get-list";
  final readNotificationPutApi =
      "app/notification/read-notification?notificationId=";
  final notificationDeleteApi =
      "app/notification/delete-notification?notificationId=";

  // here 101 is the country of india
  final stateGetApi = "app/common/state/101";
  final cityGetApi = "app/common/city/";
  final standardGetApi = "app/common/standard?schoolId=";
  final schoolGetApi = "app/common/schools";
  final streamGetApi = "app/common/stream";
  final sectionGetApi = "app/common/section";
  final uploadImage = "app/common/image-upload";
  final getTamnnaReport = "app/studentsDetail/tammanna";
  final getSocialReport = "app/studentsDetail/socialReport";
  final getPeerReport = "app/studentsDetail/classMateReport";
  final getPCMReport = "app/studentsDetail/pcmReport";
  final getUniversityReport = "app/studentsDetail/universityReport";
  final getHealthReport = "app/studentsDetail/healthReport";
  final getSubjectReport = "app/studentsDetail/subjectReport";
  final getCourseReport = "app/studentsDetail/courseReport";
  final getTeacherReport = "app/studentsDetail/teacherReport";
  final getMCMFReport = "app/studentsDetail/mcmf";
  final mcmfSkills = "app/studentsDetail/mcmf/improve-skill";
  final getDMITReport = "app/studentsDetail/dmit";
  final getPrizeList = "app/prize/list";
  final redeemPrize = "app/prize/redeem";
  final getSubjectList = "app/subject/list";
  final favouriteSubject = "app/subject/like";
  final getMentorClubList = "app/club/list";
  final joinClub = "app/club/join";
  final getUniversity = "app/university/list";
  final getUniversityCourse = "app/university/list";
  final likeUniversity = "app/university/like";
  final getCoursesDegrees = "app/course/list";

  final likeCourses = "app/course/like";
  final universityCourses = "app/course/university";
  final getIndustries = "app/industry/list";
  final likeIndustries = "app/industry/like";
  final getSessions = "app/session/list";
  final getExpert = "app/common/expert-list";
  final getExpertSessions = "app/common/expert-session";
  final enrollWantAgain = "app/session/enroll";
  final joinLive = "app/session/join";
  final sdtReport = "app/studentsDetail/sdt";
  final mbtiReport = "app/studentsDetail/mbti";
  final tour = "app/tour/list";
  final studentInfo = "app/students/info";
  final studentEntityUpdate = "app/students/info";
  final videos = "app/video/list";
  final news = "app/news/list";
  final tourInterest = "app/tour/interest";
  final futureSkills = "app/studentsDetail/futureSkills";
  final financialReport = "app/studentsDetail/financialReport";
  final rankBoardList = "app/studentRank/list";
  final classRankList = "app/studentRank/classRank";
  final videoLike = "app/video/like";
  final event = "app/event/list";
  final eventEnroll = "app/event/like";
  final contactUs = "app/common/contact-us";
  final notificationToggle = "app/user/notification-toggle";
  final meetingQuery = "app/meeting/createMeetingQuery";
  final schoolInvitation = "app/invitation/createSchoolInvitation";
  final inviteFriend = "common/app-links";
  final confirmAssignMeetingDate = "app/meeting/getStudentMeetingAssignDate";
  final newsLikeDislike = "app/news/likeDislike";
  final dashboard = "app/students/dashboard";
  final subjectDescription = "app/subject/description";
  final representative = "app/students/representative-list";
  final mentorChat = "app/club/clubChat";
  final newsCategory = "app/common/news-category-list";
  final videoCategory = "app/common/video-category-list";
  final newsCategoryFilter = "app/news/newsCategory-list";
  final quizSubmission = "app/session/submit-test";
  final socketURL = "http://45.198.13.225:9800";
}
