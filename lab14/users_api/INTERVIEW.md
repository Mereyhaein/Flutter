# Practice 15 — Interview Day

## Level 3 — 20 Flutter Interview Questions

**Project:** Users App  
**Course:** Mobile Development  
**University:** KBTU

### 1. What is Flutter?

Flutter is a framework for building mobile and other applications.  
I used Flutter in `lib/main.dart` to create my Users App.  
Flutter uses widgets to build the user interface.

### 2. What is Dart?

Dart is the programming language used in Flutter.  
I used Dart to write the screens, models and repositories in `lib/`.  
Dart supports asynchronous programming and null safety.

### 3. What is a Widget?

A widget is a building block of the Flutter interface.  
I used widgets in `users_screen.dart` to display users.  
Widgets can be combined to create complete screens.

### 4. What is the difference between StatelessWidget and StatefulWidget?

StatelessWidget does not have its own mutable State object, but StatefulWidget does.  
I used StatefulWidget in `profile_screen.dart` to update the profile photo.  
StatefulWidget can call `setState()` to update its interface.

### 5. What is BuildContext?

BuildContext represents a widget's location in the widget tree.  
I used context in `users_screen.dart` to access Provider.  
It also helps widgets access navigation and other inherited data.

### 6. What is Future?

Future represents a result that will be available later.  
I used Future in `api_client.dart` to handle HTTP requests.  
The `await` keyword lets an asynchronous function wait for the result.

### 7. What is a REST API?

A REST API allows applications to communicate with a server using HTTP.  
I used the JSONPlaceholder API in `user_repository.dart` to get users.  
The server sends data in JSON format.

### 8. What is State Management?

State management controls application data and interface updates.  
I used `UsersModel` in `users_model.dart` to manage users and loading states.  
It helps separate application logic from the user interface.

### 9. What is ChangeNotifier?

ChangeNotifier is a class that notifies listeners when data changes.  
I used it in `users_model.dart` to update the users screen.  
The `notifyListeners()` method tells listening widgets about changes.

### 10. What is the difference between watch, read and select?

`watch` listens for changes, `read` gets a value without listening, and `select` listens to a selected part of the state.  
I used `context.watch` in `users_screen.dart` to access UsersModel.  
`select` can help reduce unnecessary widget rebuilds.

### 11. What is the Repository Pattern?

The Repository Pattern separates data access from application logic.  
I used `UserRepository` in `user_repository.dart` to work with user data.  
This makes it easier to change the data source without changing the model.

### 12. What is Dependency Injection?

Dependency Injection means passing dependencies into a class from outside.  
I passed `UserRepository` into `UsersModel` through its constructor.  
This allows me to use a fake repository instead of a real API during testing.

### 13. How do you handle API errors?

API error handling helps the application respond to network and server problems.  
I used `api_exception.dart` and `api_client.dart` to handle errors such as 404 and 500.  
The Users screen can display an error message and a Retry button.

### 14. What is the difference between int and double?

`int` represents whole numbers, while `double` represents numbers with decimal values.  
In `user.dart`, the user ID is an int, while latitude and longitude are doubles.  
Our `Geo.fromJson()` converts coordinate strings into doubles using `double.parse()`.

### 15. What is Null Safety?

Null safety helps prevent errors caused by unexpected null values.  
In `user.dart`, the `website` field is declared as `String?`.  
The question mark means that the value can be null.

### 16. What is a Cache?

A cache stores copies of data so they can be reused later.  
I used `users_cache.dart` to save the users list.  
When the internet is unavailable, the repository can return previously saved users.

### 17. What is SharedPreferences?

SharedPreferences is used to store small pieces of application data.  
I used it in `settings_model.dart` to save Dark Mode and city filter settings.  
These settings can remain available after restarting the application.

### 18. What is Flutter Secure Storage?

Flutter Secure Storage is a package for storing sensitive information.  
I used it through `secure_store.dart` to save the login token.  
Sensitive tokens should be stored more securely than ordinary preferences.

### 19. What is the difference between Unit Test and Widget Test?

A Unit Test checks application logic, while a Widget Test checks interface behavior.  
I used tests in the `test/` folder to check users, repositories and UI states.  
Widget tests can simulate actions such as pressing the Retry button.

### 20. What is the difference between APK and AAB?

APK is a file that can be installed on an Android device, while AAB is used for app distribution through Google Play.  
I configured the Android release in `android/` and the application version in `pubspec.yaml`.  
In Practice 14, we built a signed APK and an Android App Bundle.

---

## Interview Practice

**Questions prepared:** 20

**Questions that took more than 40 seconds:**  
To be filled after practice.

**Five recorded answers:**  
To be filled after recording.

**Two things I want to improve:**  
1. To be filled after listening to my recording.
2. To be filled after listening to my recording.

**Lecture question bank comparison:**  
Pending — original lecture questions were not provided.

# Level 5 — Three Interview Stories

## Story 1 — A Bug I Fixed

During Practice 13, my Flutter Widget Test failed.

At first, I tried using the normal SharedPreferences mock, but it did not solve the problem.

Then I read the error message and Stack Trace. I found that SharedPreferencesAsync needed a different test setup.

I fixed the problem by using an in-memory SharedPreferencesAsync implementation.

After that, the test passed.

**What I learned:** Always read the error message and Stack Trace before changing the code.

## Story 2 — My Design Decision

In my Flutter Users App, I decided to use the Repository Pattern and Provider.

The repository gets data, and UsersModel manages the application state.

I could put HTTP requests directly inside the screen, but that would make testing more difficult.

With FakeUserRepository, I can test the application without internet access.

**What I learned:** Separating responsibilities makes code easier to test and maintain.

## Story 3 — What I Would Change

If I started my Users App again, I would create FakeUserRepository earlier.

At first, we worked with the real API. Later, we added a fake repository and improved the architecture.

Starting with a fake repository would make testing easier from the beginning.

I would also test the application on Android and Chrome earlier to find platform problems.

**What I learned:** Good planning and early testing can save development time.