import 'package:shared_preferences/shared_preferences.dart';

// Save value in shared preferences
Future<void> sharedPrefSave(String name, String value) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setString(name, value);
}

// Retrieve value from shared preferences
Future<String?> getSharedPref(String name) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString(name);
}

// Reset value in shared preferences
Future<void> resetSharedPref(String name) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.remove(name);
}
// Retrieve userId from shared preferences


// Save userId in shared preferences
Future<void> UserIdSave(int userId) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setInt('user_id', userId);  // Save userId as int
}

// Retrieve userId from shared preferences
Future<int?> getUserId() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getInt('user_id');  // Retrieve userId
}


bool recruiter = false;
void setRecruiterStatus(bool isRecruiter) {
  recruiter = isRecruiter;
}

bool getRecruiterStatus() {
  return recruiter;
}

int shouldGoToExperiencePage = 0;

// Set the experience page status
void setExperiencePageStatus(int isExperiencePage) {
  shouldGoToExperiencePage = isExperiencePage;
}

// Get the experience page status
int getExperiencePageStatus() {
  return shouldGoToExperiencePage;
}


Future<void> setExperienceId(int id) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt('selected_experience_id', id);
}

Future<int?> getExperienceId() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getInt('selected_experience_id');
}



int shouldGoToMissionPage = 0;

// Set the experience page status
void setMissionPageStatus(int isExperiencePage) {
  shouldGoToMissionPage = isExperiencePage;
}

// Get the experience page status
int getMissionPageStatus() {
  return shouldGoToMissionPage;
}


Future<void> setMissionId(int id) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt('selected_Mission_id', id);
}

Future<int?> getMissionId() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getInt('selected_Mission_id');
}



Future<void> setMissionIdforhomescreen(int id) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt('selected_Mission_id', id);
}

Future<int?> getMissionIdforhomescreen() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getInt('selected_Mission_id');
}

// Save user plan in SharedPreferences
Future<void> setusermessagesDirects(int messagesDirects) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt('messages_directs', messagesDirects);
}
// Save user plan in SharedPreferences
Future<void> setuserswipes(int swipes) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt('swipes', swipes);
}

Future<Map<String, int>> getusermessagesDirects() async {
  final prefs = await SharedPreferences.getInstance();
  int messagesDirects = prefs.getInt('messages_directs') ?? 0;
  return {'messages_directs': messagesDirects};
}
Future<Map<String, int>> getuserswipes() async {
  final prefs = await SharedPreferences.getInstance();
  int swipes = prefs.getInt('swipes') ?? 0;
  return {'swipes': swipes};
}

Future<void> clearUserPlanData() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('messages_directs');
  await prefs.remove('swipes');
}

int counterOfSwipes = 0;