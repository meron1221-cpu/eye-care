import 'package:flutter/material.dart';

class AIDiagnosisScreen extends StatefulWidget {
  const AIDiagnosisScreen({super.key});

  @override
  State<AIDiagnosisScreen> createState() => _AIDiagnosisScreenState();
}

class _AIDiagnosisScreenState extends State<AIDiagnosisScreen> {
  final Map<String, bool> _symptoms = {
    'Blurred Vision': false,
    'Eye Pain': false,
    'Dry Eyes': false,
    'Light Sensitivity': false,
    'Floaters': false,
    'Double Vision': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          'Symptom Checker',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Symptom Checker',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: _symptoms.keys.map((String key) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: Checkbox(
                            value: _symptoms[key],
                            onChanged: (bool? value) {
                              setState(() {
                                _symptoms[key] = value!;
                              });
                            },
                            activeColor: const Color(0xFF007BFF),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(key, style: const TextStyle(fontSize: 18)),
                        // Placeholder for additional text/icons as seen in mockup
                        if (key == 'Blurred Vision') ...[
                          const SizedBox(width: 10),
                          const Text(
                            'Blurred Vision',
                            style: TextStyle(color: Colors.grey),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.remove_red_eye_outlined,
                            color: Color(0xFF007BFF),
                          ),
                        ] else if (key == 'Eye Pain') ...[
                          const SizedBox(width: 10),
                          const Text(
                            'Blurred Vision',
                            style: TextStyle(color: Colors.grey),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.water_drop_outlined,
                            color: Color(0xFF007BFF),
                          ),
                        ] else if (key == 'Dry Eyes') ...[
                          const SizedBox(width: 10),
                          const Text(
                            'Dom Sensitivity',
                            style: TextStyle(color: Colors.grey),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.flare_outlined,
                            color: Color(0xFF007BFF),
                          ),
                        ] else if (key == 'Light Sensitivity') ...[
                          const SizedBox(width: 10),
                          const Text(
                            'Light Senision',
                            style: TextStyle(color: Colors.grey),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.flare_outlined,
                            color: Color(0xFF007BFF),
                          ),
                        ] else if (key == 'Floaters') ...[
                          const SizedBox(width: 10),
                          const Text(
                            '#007BFF',
                            style: TextStyle(color: Colors.grey),
                          ),
                          const Spacer(),
                          const Icon(Icons.blur_on, color: Color(0xFF007BFF)),
                        ],
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Implement preliminary diagnosis logic
                  // ignore: avoid_print
                  print('Get Preliminary Diagnosis pressed');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF007BFF),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Get Preliminary Diagnosis',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.amber.shade100,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.amber.shade300),
              ),
              child: const Row(
                children: [
                  Icon(Icons.warning_amber_outlined, color: Colors.amber),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'WARNING\nThis is not a substitute for professional medical advice.',
                      style: TextStyle(
                        color: Colors.amber,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
