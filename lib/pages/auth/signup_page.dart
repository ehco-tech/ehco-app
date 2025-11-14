import 'package:ehco_app/models/signup_data.dart';
import 'package:ehco_app/pages/main_screen.dart';
import 'package:ehco_app/services/firebase_service.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  SignupPageState createState() => SignupPageState();
}

class SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final FirebaseService _firebaseService = FirebaseService();

  // Add Firestore instance
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Firebase storage
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Form controllers
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _birthDateController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final TextEditingController _usernameController = TextEditingController();

  // Form focus nodes
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _nameFocusNode = FocusNode();
  final FocusNode _birthDateFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  final FocusNode _confirmPasswordFocusNode = FocusNode();
  final FocusNode _usernameFocusNode = FocusNode();

  // Category selection
  final List<CategoryItem> _categories = [
    CategoryItem(
      id: 'politics',
      name: '정치',
      icon: Icons.gavel,
      backgroundImage: 'assets/images/categories/politics.jpg',
    ),
    CategoryItem(
      id: 'business',
      name: '비즈니스',
      icon: Icons.business,
      backgroundImage: 'assets/images/categories/business.jpg',
    ),
    CategoryItem(
      id: 'economy',
      name: '경제',
      icon: Icons.attach_money,
      backgroundImage: 'assets/images/categories/economy.jpg',
    ),
    CategoryItem(
      id: 'sports',
      name: '스포츠',
      icon: Icons.sports_soccer,
      backgroundImage: 'assets/images/categories/sports.jpg',
    ),
    CategoryItem(
      id: 'entertainment',
      name: '연예',
      icon: Icons.theaters,
      backgroundImage: 'assets/images/categories/entertainment.jpg',
    ),
    CategoryItem(
      id: 'music',
      name: '뮤직',
      icon: Icons.music_note,
      backgroundImage: 'assets/images/categories/music.jpg',
    ),
    CategoryItem(
      id: 'tech',
      name: '테크',
      icon: Icons.computer,
      backgroundImage: 'assets/images/categories/tech.jpg',
    ),
    CategoryItem(
      id: 'gaming',
      name: '게임',
      icon: Icons.gamepad,
      backgroundImage: 'assets/images/categories/gaming.jpg',
    ),
    CategoryItem(
      id: 'movies',
      name: '영화',
      icon: Icons.movie,
      backgroundImage: 'assets/images/categories/movies.jpg',
    ),
  ];

  // State variables
  final Set<String> _selectedCategories = {};
  bool _isLoading = false;
  String? _errorMessage;
  String? _selectedGender;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  // Add username checking state
  bool _isCheckingUsername = false;

  // Terms and conditions
  bool _allTermsChecked = false;
  final Map<String, bool> _termsChecked = {
    'serviceTerms': false,
    'ageVerification': false,
    'personalInfoRequired': false,
    'personalInfoOptional': false,
  };

  // Profile picture
  File? _profileImage;
  final ImagePicker _imagePicker = ImagePicker();
  bool _isUploadingImage = false;

  @override
  void dispose() {
    _emailController.dispose();
    _usernameController.dispose();
    _nameController.dispose();
    _birthDateController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    _emailFocusNode.dispose();
    _usernameFocusNode.dispose();
    _nameFocusNode.dispose();
    _birthDateFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  // Email validation function
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  void _toggleCategory(String categoryId) {
    setState(() {
      if (_selectedCategories.contains(categoryId)) {
        _selectedCategories.remove(categoryId);
      } else {
        _selectedCategories.add(categoryId);
      }
    });
  }

  void _updateAllTermsChecked() {
    setState(() {
      _allTermsChecked = _termsChecked.values.every((checked) => checked);
    });
  }

  void _toggleAllTermsChecked() {
    setState(() {
      _allTermsChecked = !_allTermsChecked;
      _termsChecked.forEach((key, _) {
        _termsChecked[key] = _allTermsChecked;
      });
    });
  }

  void _toggleTerm(String term) {
    setState(() {
      _termsChecked[term] = !_termsChecked[term]!;
      _updateAllTermsChecked();
    });
  }

  // Username validation function
  bool _isValidUsername(String username) {
    final usernameRegex = RegExp(r'^[a-zA-Z0-9_]{3,20}$');
    return usernameRegex.hasMatch(username);
  }

  // Check if username is unique
  Future<bool> _isUsernameUnique(String username) async {
    setState(() {
      _isCheckingUsername = true;
    });

    try {
      final QuerySnapshot result =
          await _firestore
              .collection('users')
              .where('username', isEqualTo: username)
              .limit(1)
              .get();

      setState(() {
        _isCheckingUsername = false;
      });

      return result.docs.isEmpty;
    } catch (e) {
      setState(() {
        _isCheckingUsername = false;
      });
      return false;
    }
  }

  Future<void> _submitSignup() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Check if required terms are accepted
    if (!_termsChecked['serviceTerms']! ||
        !_termsChecked['ageVerification']! ||
        !_termsChecked['personalInfoRequired']!) {
      setState(() {
        _errorMessage = 'You must accept all required terms and conditions';
      });
      return;
    }

    // Check if password matches confirm password
    if (_passwordController.text != _confirmPasswordController.text) {
      setState(() {
        _errorMessage = 'Passwords do not match';
      });
      return;
    }

    // Check if at least one category is selected
    if (_selectedCategories.isEmpty) {
      setState(() {
        _errorMessage = 'Please select at least one category';
      });
      return;
    }

    // Final check for username uniqueness
    final String username = _usernameController.text.trim();
    final bool isUnique = await _isUsernameUnique(username);
    if (!isUnique) {
      setState(() {
        _errorMessage = 'Username is already taken';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Create SignupData object
      final signupData =
          SignupData()
            ..email = _emailController.text.trim()
            ..username = username
            ..name = _nameController.text.trim()
            ..password = _passwordController.text
            ..confirmPassword = _confirmPasswordController.text
            ..gender = _selectedGender
            ..selectedCategories = _selectedCategories.toList()
            ..agreedTerms =
                _termsChecked.entries
                    .where((entry) => entry.value)
                    .map((entry) => entry.key)
                    .toList();

      // Parse birth date
      if (_birthDateController.text.isNotEmpty) {
        final parts = _birthDateController.text.split('.');
        if (parts.length == 3) {
          signupData.birthDate = DateTime(
            int.parse(parts[0]),
            int.parse(parts[1]),
            int.parse(parts[2]),
          );
        }
      }

      // 1. Create Firebase Auth user
      final userCredential = await _firebaseService
          .createUserWithEmailAndPassword(
            signupData.email!,
            signupData.password!,
          );

      // Get the UID from the user credential
      final uid = userCredential.user!.uid;

      // Upload profile image if available
      String? profileImageUrl;
      if (_profileImage != null) {
        profileImageUrl = await _uploadProfileImage(uid);

        // Check if profile image upload failed
        if (profileImageUrl == null &&
            _errorMessage != null &&
            _errorMessage!.contains('Error uploading image')) {
          // Clean up: Delete the auth user since we're not completing the signup
          await userCredential.user?.delete();
          setState(() {
            _isLoading = false;
          });
          return; // Stop the signup process here
        }
      }

      // 2. Create user document in Firestore
      await _firebaseService.createOrUpdateUserData(signupData.email!, {
        'uid': uid,
        'email': signupData.email,
        'name': signupData.name,
        'username': signupData.username,
        'birthDate': signupData.birthDate,
        'gender': signupData.gender,
        'agreedTerms': signupData.agreedTerms,
        'selectedCategories': signupData.selectedCategories,
        'profileImageUrl': profileImageUrl,
        'createdAt': FieldValue.serverTimestamp(),
      });

      // 3. Navigate to main screen
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const MainScreen()),
          (route) => false,
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Error creating account: ${e.toString()}';
      });
    }
  }

  // Pick image from gallery
  Future<void> _pickImage() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 800,
    );

    if (image != null) {
      setState(() {
        _profileImage = File(image.path);
      });
    }
  }

  // Upload image to Firebase Storage and get permanent URL
  Future<String?> _uploadProfileImage(String uid) async {
    if (_profileImage == null) return null;

    setState(() {
      _isUploadingImage = true;
    });

    try {
      final String fileName = 'profile_$uid.jpg';
      final Reference storageRef = _storage.ref().child(
        'profile_images/$fileName',
      ); 

      // Upload the image
      final UploadTask uploadTask = storageRef.putFile(_profileImage!);

      // Wait for upload to complete
      await uploadTask;

      // Get the permanent download URL (this won't expire)
      final String downloadUrl = await storageRef.getDownloadURL();

      setState(() {
        _isUploadingImage = false;
      });

      return downloadUrl;
    } catch (e) {
      setState(() {
        _isUploadingImage = false;
        _errorMessage = 'Error uploading image: ${e.toString()}';
      });
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          elevation: 0,
          title: const Text(
            'EHCO',
            style: TextStyle(
              color: Colors.red,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  const Text(
                    'Create Account',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Please fill in all required information',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  const SizedBox(height: 24),

                  // After the title section and before the Personal Information section
                  // Profile Picture Section
                  const Text(
                    'Profile Picture',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Profile image picker
                  Center(
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade900,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.grey.shade800,
                              width: 2,
                            ),
                          ),
                          child: ClipOval(
                            child:
                                _profileImage != null
                                    ? Image.file(
                                      _profileImage!,
                                      width: 120,
                                      height: 120,
                                      fit: BoxFit.cover,
                                    )
                                    : Icon(
                                      Icons.person,
                                      size: 80,
                                      color: Colors.grey.shade500,
                                    ),
                          ),
                        ),
                        GestureDetector(
                          onTap: _isUploadingImage ? null : _pickImage,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child:
                                _isUploadingImage
                                    ? const SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                    : const Icon(
                                      Icons.camera_alt,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Personal Information Section
                  const Text(
                    'Personal Information',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Email field
                  const Text(
                    'Email',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _emailController,
                    focusNode: _emailFocusNode,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'example@email.com',
                      hintStyle: TextStyle(color: Colors.grey.shade600),
                      filled: true,
                      fillColor: Colors.grey.shade900,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      errorStyle: const TextStyle(color: Colors.redAccent),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted:
                        (_) =>
                            _usernameFocusNode
                                .requestFocus(), // Changed from _nameFocusNode to _usernameFocusNode
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter an email address';
                      }
                      if (!_isValidEmail(value)) {
                        return 'Please enter a valid email address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // After the email field and before the name field
                  // Username field
                  const Text(
                    'Username',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _usernameController,
                    focusNode: _usernameFocusNode,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Choose a unique username',
                      hintStyle: TextStyle(color: Colors.grey.shade600),
                      filled: true,
                      fillColor: Colors.grey.shade900,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      errorStyle: const TextStyle(color: Colors.redAccent),
                      suffixIcon:
                          _isCheckingUsername
                              ? Transform.scale(
                                scale: 0.5,
                                child: const CircularProgressIndicator(
                                  color: Colors.grey,
                                ),
                              )
                              : null,
                    ),
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) => _nameFocusNode.requestFocus(),
                    onChanged: (value) async {
                      if (_isValidUsername(value)) {
                        await _isUsernameUnique(value);
                      }
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a username';
                      }
                      if (!_isValidUsername(value)) {
                        return 'Username must be 3-20 characters (letters, numbers, underscore)';
                      }
                      // Remove the async check here, as it's handled in submitSignup
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // Name field
                  const Text(
                    'Full Name',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _nameController,
                    focusNode: _nameFocusNode,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Enter your full name',
                      hintStyle: TextStyle(color: Colors.grey.shade600),
                      filled: true,
                      fillColor: Colors.grey.shade900,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      errorStyle: const TextStyle(color: Colors.redAccent),
                    ),
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) => _birthDateFocusNode.requestFocus(),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Birth date field
                  const Text(
                    'Birth Date',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _birthDateController,
                    focusNode: _birthDateFocusNode,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'YYYY.MM.DD',
                      hintStyle: TextStyle(color: Colors.grey.shade600),
                      filled: true,
                      fillColor: Colors.grey.shade900,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      suffixIcon: const Icon(
                        Icons.calendar_today,
                        color: Colors.grey,
                      ),
                      errorStyle: const TextStyle(color: Colors.redAccent),
                    ),
                    readOnly: true,
                    onTap: () async {
                      FocusScope.of(context).requestFocus(FocusNode());
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now().subtract(
                          const Duration(days: 365 * 18),
                        ),
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                        builder: (context, child) {
                          return Theme(
                            data: ThemeData.dark().copyWith(
                              colorScheme: const ColorScheme.dark(
                                primary: Colors.red,
                                onPrimary: Colors.white,
                                surface: Colors.grey,
                              ),
                              dialogTheme: DialogThemeData(
                                backgroundColor: Colors.grey[900],
                              ),
                            ),
                            child: child!,
                          );
                        },
                      );

                      if (pickedDate != null) {
                        setState(() {
                          _birthDateController.text =
                              '${pickedDate.year}.${pickedDate.month.toString().padLeft(2, '0')}.${pickedDate.day.toString().padLeft(2, '0')}';
                        });
                      }
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your birth date';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Gender selection
                  const Text(
                    'Gender',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          title: const Text(
                            '여자',
                            style: TextStyle(color: Colors.white),
                          ),
                          value: 'female',
                          groupValue: _selectedGender,
                          onChanged: (String? value) {
                            setState(() {
                              _selectedGender = value;
                            });
                          },
                          activeColor: Colors.red,
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          title: const Text(
                            '남자',
                            style: TextStyle(color: Colors.white),
                          ),
                          value: 'male',
                          groupValue: _selectedGender,
                          onChanged: (String? value) {
                            setState(() {
                              _selectedGender = value;
                            });
                          },
                          activeColor: Colors.red,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Password Section
                  const Text(
                    'Security',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Password field
                  const Text(
                    'Password',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _passwordController,
                    focusNode: _passwordFocusNode,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Create a password',
                      hintStyle: TextStyle(color: Colors.grey.shade600),
                      filled: true,
                      fillColor: Colors.grey.shade900,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      errorStyle: const TextStyle(color: Colors.redAccent),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted:
                        (_) => _confirmPasswordFocusNode.requestFocus(),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please create a password';
                      }
                      if (value.length < 8) {
                        return 'Password must be at least 8 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Confirm Password field
                  const Text(
                    'Confirm Password',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _confirmPasswordController,
                    focusNode: _confirmPasswordFocusNode,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Confirm your password',
                      hintStyle: TextStyle(color: Colors.grey.shade600),
                      filled: true,
                      fillColor: Colors.grey.shade900,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      errorStyle: const TextStyle(color: Colors.redAccent),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureConfirmPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },
                      ),
                    ),
                    obscureText: _obscureConfirmPassword,
                    textInputAction: TextInputAction.done,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      }
                      if (value != _passwordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),

                  // Categories Section
                  const Text(
                    'Interests',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Select categories you are interested in',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  const SizedBox(height: 16),

                  // Category grid
                  GridView.builder(
                    gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 1.0,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      final category = _categories[index];
                      final isSelected = _selectedCategories.contains(
                        category.id,
                      );

                      return GestureDetector(
                        onTap: () => _toggleCategory(category.id),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            // Background image
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                category.backgroundImage,
                                fit: BoxFit.cover,
                                // Use a placeholder color if the image isn't available yet
                                errorBuilder:
                                    (context, error, stackTrace) => Container(
                                      color: Colors.grey[800],
                                      child: Icon(
                                        category.icon,
                                        size: 40,
                                        color: Colors.white,
                                      ),
                                    ),
                              ),
                            ),
                            // Dark overlay
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.black.withValues(alpha: 0.6),
                              ),
                            ),
                            // Selection indicator
                            if (isSelected)
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: Colors.red,
                                    width: 2,
                                  ),
                                  color: Colors.red.withValues(alpha: 0.3),
                                ),
                              ),
                            // Category name
                            Center(
                              child: Text(
                                category.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 24),

                  // Terms and Conditions Section
                  const Text(
                    'Terms and Conditions',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Terms and conditions checkboxes
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        // All agreement checkbox
                        CheckboxListTile(
                          title: const Text(
                            '전체 동의 (선택사항 포함)',
                            style: TextStyle(color: Colors.white),
                          ),
                          value: _allTermsChecked,
                          onChanged: (_) => _toggleAllTermsChecked(),
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.trailing,
                          activeColor: Colors.red,
                        ),
                        const Divider(color: Colors.grey),

                        // Individual terms
                        CheckboxListTile(
                          title: const Text(
                            '이용약관 동의 (필수)',
                            style: TextStyle(color: Colors.white),
                          ),
                          value: _termsChecked['serviceTerms'],
                          onChanged: (_) => _toggleTerm('serviceTerms'),
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.trailing,
                          activeColor: Colors.red,
                        ),
                        CheckboxListTile(
                          title: const Text(
                            '만 14세 이상 확인 (필수)',
                            style: TextStyle(color: Colors.white),
                          ),
                          value: _termsChecked['ageVerification'],
                          onChanged: (_) => _toggleTerm('ageVerification'),
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.trailing,
                          activeColor: Colors.red,
                        ),
                        CheckboxListTile(
                          title: const Text(
                            '개인정보 수집 및 이용동의 (필수)',
                            style: TextStyle(color: Colors.white),
                          ),
                          value: _termsChecked['personalInfoRequired'],
                          onChanged: (_) => _toggleTerm('personalInfoRequired'),
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.trailing,
                          activeColor: Colors.red,
                        ),
                        CheckboxListTile(
                          title: const Text(
                            '개인정보 수집 및 이용동의 (선택)',
                            style: TextStyle(color: Colors.white),
                          ),
                          value: _termsChecked['personalInfoOptional'],
                          onChanged: (_) => _toggleTerm('personalInfoOptional'),
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.trailing,
                          activeColor: Colors.red,
                        ),
                      ],
                    ),
                  ),

                  // Error message display
                  if (_errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 16.0),
                      child: Text(
                        _errorMessage!,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontSize: 14,
                        ),
                      ),
                    ),

                  const SizedBox(height: 24),

                  // Sign up button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _submitSignup,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        disabledBackgroundColor: Colors.grey.shade800,
                      ),
                      child:
                          _isLoading
                              ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                              : const Text(
                                'Create Account',
                                style: TextStyle(fontSize: 16),
                              ),
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CategoryItem {
  final String id;
  final String name;
  final IconData icon;
  final String backgroundImage;

  CategoryItem({
    required this.id,
    required this.name,
    required this.icon,
    required this.backgroundImage,
  });
}
