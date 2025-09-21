import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MPINLoginScreen extends StatefulWidget {
  const MPINLoginScreen({super.key});

  @override
  _MPINLoginScreenState createState() => _MPINLoginScreenState();
}

class _MPINLoginScreenState extends State<MPINLoginScreen> {
  final List<TextEditingController> _controllers = List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());
  String enteredMPIN = '';
  String? savedMPIN;
  String userName = '';

  @override
  void initState() {
    super.initState();
    _loadMPIN();
    _loadUserName();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Set initial focus after the widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(_focusNodes[0]);
    });
  }

  void _loadMPIN() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      savedMPIN = prefs.getString('mpin');
    });
  }

  void _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('userName') ?? 'User';
    });
  }

  void _handleMPINLogin() {
    if (enteredMPIN == savedMPIN) {
      // Successful MPIN login
      Navigator.pushReplacementNamed(context, '/home_screen');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid MPIN. Please try again.')),
      );

      // Clear all fields
      for (var controller in _controllers) {
        controller.clear();
      }
      _focusNodes[0].requestFocus();
      setState(() {
        enteredMPIN = '';
      });
    }
  }

  void _updateMPIN() {
    setState(() {
      enteredMPIN = _controllers.map((controller) => controller.text).join();
    });

    // Auto-submit when all digits are entered
    if (enteredMPIN.length == 4) {
      _handleMPINLogin();
    }
  }

  void _handleDigitEntry(int index, String value) {
    if (value.isNotEmpty) {
      // If a digit is entered, move to next field
      if (index < 3) {
        // Clear the field first to avoid issues with maxLength
        _controllers[index].text = value[value.length - 1];
        FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
      } else {
        // For the last field, just update the value
        _controllers[index].text = value[value.length - 1];
        _focusNodes[index].unfocus();
      }
    } else if (value.isEmpty && index > 0) {
      // Move to previous field on backspace
      FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
    }

    _updateMPIN();
  }

  void _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    Navigator.pushReplacementNamed(context, '/login_screen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enter MPIN'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - MediaQuery.of(context).padding.top - kToolbarHeight,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.lock_outline,
                    size: 80,
                    color: Colors.orange,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Welcome back, $userName!',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Enter your 4-digit MPIN to continue',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 30),

                  // MPIN Input Fields
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(4, (index) {
                      return SizedBox(
                        width: 60,
                        child: TextField(
                          controller: _controllers[index],
                          focusNode: _focusNodes[index],
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          obscureText: true,
                          style: const TextStyle(fontSize: 24, letterSpacing: 2),
                          decoration: InputDecoration(
                            counterText: '',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            contentPadding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                          onChanged: (value) {
                            if (value.isNotEmpty) {
                              _handleDigitEntry(index, value);
                            }
                          },
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 30),
                  TextButton(
                    onPressed: _logout,
                    child: const Text(
                      'Use different account',
                      style: TextStyle(color: Colors.orange),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    // Clean up controllers and focus nodes
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }
}