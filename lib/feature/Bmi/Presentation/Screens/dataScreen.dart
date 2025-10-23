import 'package:bmiproject/core/colors/AppColors.dart';
import 'package:bmiproject/feature/Bmi/Presentation/Screens/resultScreen.dart';
import 'package:bmiproject/feature/Bmi/Presentation/Widgets/custom_button.dart';
import 'package:bmiproject/feature/Bmi/Presentation/Widgets/gender_widget.dart';
import 'package:bmiproject/feature/Bmi/Presentation/Widgets/textformfield.dart';
import 'package:flutter/material.dart';

class Datascreen extends StatefulWidget {
  const Datascreen({super.key});

  @override
  State<Datascreen> createState() => _DatascreenState();
}

class _DatascreenState extends State<Datascreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _birthController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  String selectedGender = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold_Color,
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey, // 👈 Wrap in a form
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "BMI",
                      style: TextStyle(
                        color: AppColors.bright_Green,
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Name
                  textformfield(
                    Controller: _nameController,
                    title: "Name",
                    Keyboard: TextInputType.name,
                    validator: (value) {
                      if (value == null && value.trim().isEmpty) {
                        return "Please enter your name";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 30),

                  // Birth year
                  textformfield(
                    title: "Year of Birth",
                    Controller: _birthController,
                    Keyboard: TextInputType.number,
                    validator: (value) {
                      if (value == null && value.trim().isEmpty) {
                        return "Enter your birth year";
                      }
                      final year = int.tryParse(value);
                      if (year == null ||
                          year < 1900 ||
                          year > DateTime.now().year) {
                        return "Enter a valid year";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 30),

                  // Gender
                  Text(
                    "Choose Gender",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() => selectedGender = "male");
                        },
                        child: Container(
                          width: 100,
                          decoration: BoxDecoration(
                            color: AppColors.off_wite,
                            borderRadius: BorderRadius.circular(10),
                            border: selectedGender == "male"
                                ? Border.all(
                                    color: AppColors.textform,
                                    width: 2,
                                  )
                                : null,
                          ),
                          child: Gender(
                            text: "male",
                            image: "assets/img/male.svg",
                            ontap: () =>
                                setState(() => selectedGender = "male"),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() => selectedGender = "female");
                        },
                        child: Container(
                          width: 100,
                          decoration: BoxDecoration(
                            color: AppColors.off_wite,
                            borderRadius: BorderRadius.circular(10),
                            border: selectedGender == "female"
                                ? Border.all(
                                    color: AppColors.textform,
                                    width: 2,
                                  )
                                : null,
                          ),
                          child: Gender(
                            text: "female",
                            image: "assets/img/female.svg",
                            ontap: () =>
                                setState(() => selectedGender = "female"),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (selectedGender.isEmpty)
                    const Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: Text(
                        "Please select your gender",
                        style: TextStyle(color: Colors.red, fontSize: 13),
                      ),
                    ),

                  const SizedBox(height: 30),

                  // Height
                  textformfield(
                    title: "Your Height (cm)",
                    Controller: _heightController,
                    Keyboard: TextInputType.number,
                    validator: (value) {
                      if (value == null && value.isEmpty) {
                        return "Enter your height";
                      }
                      final h = double.tryParse(value);
                      if (h == null || h <= 0) {
                        return "Enter a valid height";
                      }
                      return null;
                    },
                    prefix: IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () {
                        setState(() {
                          int value = int.tryParse(_heightController.text) ?? 0;
                          if (value > 0) value -= 1;
                          _heightController.text = value.toString();
                        });
                      },
                    ),
                    suffix: IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        setState(() {
                          int value = int.tryParse(_heightController.text) ?? 0;
                          value += 1;
                          _heightController.text = value.toString();
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Weight
                  textformfield(
                    title: "Your Weight (kg)",
                    Controller: _weightController,
                    Keyboard: TextInputType.number,
                    validator: (value) {
                      if (value == null && value.isEmpty) {
                        return "Enter your weight";
                      }
                      final w = double.tryParse(value);
                      if (w == null || w <= 0) {
                        return "Enter a valid weight";
                      }
                      return null;
                    },
                    prefix: IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () {
                        setState(() {
                          int value = int.tryParse(_weightController.text) ?? 0;
                          if (value > 0) value -= 1;
                          _weightController.text = value.toString();
                        });
                      },
                    ),
                    suffix: IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        setState(() {
                          int value = int.tryParse(_weightController.text) ?? 0;
                          value += 1;
                          _weightController.text = value.toString();
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Button
                  CustomButton(
                    text: "Calculate BMI",
                    onPressed: () {
                      FocusScope.of(context).unfocus();

                      if (_formKey.currentState!.validate() &&
                          selectedGender.isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Resultscreen(
                              name: _nameController.text.trim(),
                              age: _birthController.text.trim(),
                              gander: selectedGender,
                              height: _heightController.text,
                              weight: _weightController.text,
                            ),
                          ),
                        );
                      } else if (selectedGender.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please select your gender."),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
