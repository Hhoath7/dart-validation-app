import 'package:flutter/material.dart';
import 'course_dashboard.dart';

// --- MODELS & ENUMS ---
// Requirements: Use enums for categorical data 
enum Gender { male, female, other }

class Subject {
  final String name;
  final String description;
  final String schedule;
  final String imageUrl;

  Subject(this.name, this.description, this.schedule, this.imageUrl);
}

// --- VALIDATOR LAYER ---
// Requirements: Custom Validator Class to separate logic from UI 
class AppValidator {
  static String? validateRequired(String? value) {
    if (value == null || value.isEmpty) return 'This field is required ';
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || !value.contains('@')) return 'Enter a valid email ';
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.length < 6) return 'Minimum 6 characters ';
    if (!value.contains(RegExp(r'[A-Z]'))) return 'At least 1 uppercase letter ';
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) return 'At least 1 special character';
    return null;
  }
}

void main() {
  runApp(const FlutterChallengeApp());
}

class FlutterChallengeApp extends StatelessWidget {
  const FlutterChallengeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Multi-Screen App ',
      initialRoute: '/',
      routes: {
        '/': (context) => const RegistrationScreen(),
        '/login': (context) => const LoginScreen(),
        '/dashboard': (context) =>  DashboardScreen(),
      },
    );
  }
}

// --- 1. REGISTRATION SCREEN ---
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passController = TextEditingController();
  Gender? selectedGender;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register ')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Full Name '),
                validator: AppValidator.validateRequired,
              ),
              const SizedBox(height: 10),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Email '),
                validator: AppValidator.validateEmail,
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<Gender>(
                decoration: const InputDecoration(labelText: 'Gender '),
                items: Gender.values.map((g) => DropdownMenuItem(value: g, child: Text(g.name))).toList(),
                onChanged: (val) => setState(() => selectedGender = val),
                validator: (val) => val == null ? 'Select gender' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _passController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
                validator: AppValidator.validatePassword,
              ),
              const SizedBox(height: 10),
              TextFormField(
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Re-type Password '),
                validator: (val) => val != _passController.text ? 'Passwords do not match [cite: 19]' : null,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pushNamed(context, '/login'); // 
                  }
                },
                child: const Text('SIGN UP '),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 2. LOGIN SCREEN ---
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isObscure = true;
  bool _rememberMe = false;
  final _loginFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _loginFormKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Email'),
                validator: AppValidator.validateEmail,
              ),
              TextFormField(
                obscureText: _isObscure,
                decoration: InputDecoration(
                  labelText: 'Password',
                  suffixIcon: IconButton(
                    icon: Icon(_isObscure ? Icons.visibility : Icons.visibility_off),
                    onPressed: () => setState(() => _isObscure = !_isObscure), // 
                  ),
                ),
              ),
              CheckboxListTile(
                title: const Text('Remember Me'),
                value: _rememberMe,
                onChanged: (val) => setState(() => _rememberMe = val!), // 
              ),
              ElevatedButton(
                onPressed: () {
                  if (_loginFormKey.currentState!.validate()) {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => CourseDashboard()));
                  }
                },
                child: const Text('LOGIN'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 3. DASHBOARD SCREEN ---
class DashboardScreen extends StatelessWidget {
   DashboardScreen({super.key});

  final List<Subject> subjects = [
    Subject('Mobile App Development', 'Learn Flutter and Dart.', 'Mon 10:00 AM', 'https://placeholder.com/150'),
    Subject('Software Re-engineering', 'Modernizing legacy code.', 'Tue 02:00 PM', 'https://placeholder.com/150'),
    Subject('MIS', 'Management Information Systems.', 'Wed 09:00 AM', 'https://placeholder.com/150'),
  ]; // 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'), // 
          )
        ],
      ),
      body: Column(
        children: [
          const ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)), // 
            title: Text('Welcome, User! '),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: subjects.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(subjects[index].name),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(subject: subjects[index]), // [cite: 33, 35]
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// --- 4. DETAIL SCREEN ---
class DetailScreen extends StatelessWidget {
  final Subject subject;
  const DetailScreen({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(subject.name)), // [cite: 38, 39]
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.blueGrey,
            child: const Center(child: Text('Banner Image ')),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Description ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text(subject.description), // [cite: 45]
                const SizedBox(height: 20),
                const Text('Schedule ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text(subject.schedule), // [cite: 48]
              ],
            ),
          ),
        ],
      ),
    );
  }
}