import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jurnal ListView + FAB',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFFFF7FC),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> techList = [];

  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController platformController =
      TextEditingController();

  final TextEditingController langController =
      TextEditingController();

  DateTime? selectedDate;

  String selectedColor = 'Blue';

  // Mengubah nama warna menjadi warna Flutter
  Color getColor(String color) {
    switch (color) {
      case 'Red':
        return Colors.red;
      case 'Green':
        return Colors.green;
      case 'Blue':
      default:
        return Colors.blue;
    }
  }

  void showDatePickerDialog(
      BuildContext dialogContext,
      StateSetter setDialogState) async {
    final DateTime? picked = await showDatePicker(
      context: dialogContext,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setDialogState(() {
        selectedDate = picked;
      });
    }
  }

  void saveData(BuildContext dialogContext) {
    if (nameController.text.isEmpty ||
        platformController.text.isEmpty ||
        langController.text.isEmpty ||
        selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap lengkapi semua data!'),
        ),
      );
      return;
    }

    setState(() {
      techList.add({
        'name': nameController.text,
        'platform': platformController.text,
        'lang': langController.text,
        'date': selectedDate,
        'color': selectedColor,
      });
    });

    Navigator.pop(dialogContext);

    nameController.clear();
    platformController.clear();
    langController.clear();
  }

  void showAddDialog() {
    nameController.clear();
    platformController.clear();
    langController.clear();
    selectedDate = null;
    selectedColor = 'Blue';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (dialogContext, setDialogState) {
            return AlertDialog(
              title: const Text(
                'Add New Tech',
                style: TextStyle(fontSize: 18),
              ),

              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Tech Name',
                      ),
                    ),

                    TextField(
                      controller: platformController,
                      decoration: const InputDecoration(
                        labelText: 'Platform',
                      ),
                    ),

                    TextField(
                      controller: langController,
                      decoration: const InputDecoration(
                        labelText: 'Lang',
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          selectedDate == null
                              ? 'No date selected'
                              : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                          style: const TextStyle(fontSize: 12),
                        ),

                        TextButton(
                          onPressed: () {
                            showDatePickerDialog(
                              dialogContext,
                              setDialogState,
                            );
                          },
                          child: const Text('Select Date'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    DropdownButtonFormField<String>(
                      value: selectedColor,
                      decoration: const InputDecoration(
                        labelText: 'Choose Color',
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'Blue',
                          child: Text('Blue'),
                        ),
                        DropdownMenuItem(
                          value: 'Red',
                          child: Text('Red'),
                        ),
                        DropdownMenuItem(
                          value: 'Green',
                          child: Text('Green'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            selectedColor = value;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),

              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Cancel'),
                ),

                TextButton(
                  onPressed: () {
                    saveData(dialogContext);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void showMySnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('FAB Clicked'),
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: 'Add',
          textColor: Colors.white,
          onPressed: () {
            showAddDialog();
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    platformController.dispose();
    langController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Jurnal ListView + FAB',
          style: TextStyle(fontSize: 16),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.black87,
      ),

      body: ListView.builder(
        itemCount: techList.length,
        itemBuilder: (context, index) {
          final tech = techList[index];

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 2,
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: getColor(tech['color']),
                radius: 10,
              ),

              title: Text(
                tech['name'],
                style: const TextStyle(fontSize: 14),
              ),

              subtitle: Text(
                'Platform: ${tech['platform']} - ${tech['lang']}\n'
                'Date: ${tech['date'].day}/${tech['date'].month}/${tech['date'].year}',
                style: const TextStyle(fontSize: 11),
              ),

              isThreeLine: true,
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFE9DFFF),
        foregroundColor: Colors.deepPurple,
        onPressed: () {
          showMySnackBar();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
