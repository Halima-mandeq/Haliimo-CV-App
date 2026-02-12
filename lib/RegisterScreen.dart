import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  String dobText = "Select date of birth";

  bool web = false;
  bool mobile = false;
  bool data = false;

  Future<void> pickDob() async {
    DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      initialDate: DateTime(2005),
    );

    if (picked != null) {
      setState(() {
        dobText = "${picked.year}-${picked.month}-${picked.day}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            const Text("Full Name" , style: TextStyle(color: Colors.blue),),
            const SizedBox(height: 6),
            const TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter full name",
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 12),

            const Text("Gmail", style: TextStyle(color: Colors.blue)),
            const SizedBox(height: 6),
            const TextField(
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "example@gmail.com",
                prefixIcon: Icon(Icons.email),
              ),
            ),

            const SizedBox(height: 12),

            const Text("Date of Birth" ,style: TextStyle(color: Colors.blue)),
            const SizedBox(height: 6),
            InkWell(
              onTap: pickDob,
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_month),
                    const SizedBox(width: 10),
                    Text(dobText),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            const Text("Select your skills" ,style: TextStyle(color: Colors.blue)),
            CheckboxListTile(
              value: web,
              onChanged: (v) => setState(() => web = v!),
              title: const Text("Web Development" , style: TextStyle(color: Colors.blue)),
              controlAffinity: ListTileControlAffinity.leading,
            ),

            CheckboxListTile(
              value: mobile,
              onChanged: (v) => setState(() => mobile = v!),
              title: const Text("Mobile Development" ,  style: TextStyle(color: Colors.blue)),
              controlAffinity: ListTileControlAffinity.leading,
            ),

            CheckboxListTile(
              value: data,
              onChanged: (v) => setState(() => data = v!),
              title: const Text("Data Science" , style: TextStyle(color: Colors.blue)),
              controlAffinity: ListTileControlAffinity.leading,
            ),


            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Registered ✅")),
                );
              },
              child: const Text("Register" , style: TextStyle(color: Colors.blue)),
            ),

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Already have an account? Login"),
            ),
          ],
        ),
      ),
    );
  }
}
