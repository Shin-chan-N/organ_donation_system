import 'package:flutter/material.dart';
import 'package:organ_donation_system/screens/admin_dashboard.dart';
import 'package:organ_donation_system/screens/doctor_dashboard.dart';
import 'package:organ_donation_system/screens/donor_dashboard.dart';
import 'package:organ_donation_system/screens/recipient_dashboard.dart';
import 'registration_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // List of user roles for the dropdown
  final List<String> _userRoles = ['Admin', 'Doctor', 'Donor', 'Recipient'];
  String? _selectedRole;

  @override
  void initState() {
    super.initState();
    // Set a default selected role
    _selectedRole = _userRoles.first;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // void _submitForm() {
  //   if (_formKey.currentState!.validate()) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //           content: Text('Processing login for $_selectedRole...')),
  //     );

  //     final email = _emailController.text;
  //     final password = _passwordController.text;

  //     // TODO: Implement role-based authentication and navigation
  //     switch (_selectedRole) {
  //       case 'Admin':
  //         // Call API for admin login
  //         // Navigate to admin dashboard
  //         print('Admin login: Email: $email, Password: $password');
  //         break;
  //       case 'Doctor':
  //         // Call API for doctor login
  //         // Navigate to doctor dashboard
  //         print('Doctor login: Email: $email, Password: $password');
  //         break;
  //       case 'Donor':
  //         // Call API for donor login
  //         // Navigate to donor dashboard
  //         print('Donor login: Email: $email, Password: $password');
  //         break;
  //       case 'Recipient':
  //         // Call API for recipient login
  //         // Navigate to recipient dashboard
  //         print('Recipient login: Email: $email, Password: $password');
  //         break;
  //     }
  //   }
  // }

  // In login_screen.dart

void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // All form fields are valid
      // ... (your existing validation logic)

      // TODO: Implement role-based authentication and navigation
      switch (_selectedRole) {
        case 'Admin':
          // After successful API call, navigate to the Admin Dashboard
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const AdminDashboard()),
          );
          break;
        case 'Doctor':
          // Navigate to the Doctor Dashboard
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const DoctorDashboard()),
          );
          break;
        case 'Donor':
          // Navigate to the Donor Dashboard
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const DonorDashboard()),
          );
          break;
        case 'Recipient':
          // Navigate to the Recipient Dashboard
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const RecipientDashboard()),
          );
          break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const Text(
                  'Welcome Back!',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                // User Type Dropdown
                DropdownButtonFormField<String>(
                  value: _selectedRole,
                  decoration: const InputDecoration(
                    labelText: 'Login as',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  items: _userRoles.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedRole = newValue;
                    });
                  },
                ),
                const SizedBox(height: 20),

                // Email Input Field
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'Enter your email address',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Password Input Field
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    hintText: 'Enter your password',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters long';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Login Button
                ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                  child: const Text('Login'),
                ),

                const SizedBox(height: 10),

                // Registration Link
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const RegistrationScreen()),
                    );
                  },
                  child: const Text(
                    'Don\'t have an account? Register now',
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}