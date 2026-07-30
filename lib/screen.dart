import 'package:flutter/material.dart';
import 'package:quoteapp/quote.dart';
import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';

class Screen extends StatefulWidget {
  @override
  State<Screen> createState() => _ScreenState();
}

class _ScreenState extends State<Screen> {
  // Can store either asset path String OR Uint8List image bytes
  List<Map<String, dynamic>> info = [
    {
      "Name": "Rasal",
      "image": "assets/rasal.jpeg",
      "quote":
          "Don't expect people to be there for them.Not everyone has the same heart as you",
    },
    {
      "Name": "Charles Darwin",
      "image": "assets/charlesdarwine.jpeg",
      "quote":
          "Told myself to stop drinking, but I don't listen to alcoholics ",
    },
    {
      "Name": "Chinese Unc",
      "image": "assets/chinese.jpeg",
      "quote": "A wise chinese man once said \n 绝不会放弃你",
    },
    {
      "Name": "Isaac Newton",
      "image": "assets/isaacnewgin.jpeg",
      "quote": "Thought I should quit drinking, so I quit thinking.",
    },
    {
      "Name": "Mbappe",
      "image": "assets/mbappe.png",
      "quote": "No need to pass exams, just pass away",
    },
    {
      "Name": "Socratequila",
      "image": "assets/Socratequila.jpeg",
      "quote":
          "They say alcohol is the enemy, but the bible says to love your enemies",
    },
    {
      "Name": "Master Fawzan",
      "image": "assets/fawzan.jpeg",
      "quote":
          "Don't be ashamed to fart while you urinate...There is no rain without thunder.",
    },
    {
      "Name": "Faeez Sir",
      "image": "assets/faeez.jpeg",
      "quote": "If you ever need any help in English, I'm always hair.",
    },
  ];

  // Helper method: Safely returns MemoryImage for bytes, or AssetImage for assets
  ImageProvider _getImageProvider(dynamic imageData) {
    if (imageData is Uint8List) {
      return MemoryImage(imageData);
    } else if (imageData is String && imageData.startsWith('assets/')) {
      return AssetImage(imageData);
    }
    return const AssetImage("assets/rasal.jpeg");
  }

  void _showQuoteDialog({int? index}) {
    final formKey = GlobalKey<FormState>();
    final isEditing = index != null;

    final nameController = TextEditingController(
      text: isEditing ? info[index!]["Name"] : "",
    );
    final quoteController = TextEditingController(
      text: isEditing ? info[index!]["quote"] : "",
    );

    // Dynamic variable to hold picked image bytes or existing image reference
    dynamic currentImage = isEditing ? info[index!]["image"] : null;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, dialogSetState) {
            return Form(
              key: formKey,
              child: AlertDialog(
                title: Text(isEditing ? "Edit Quote" : "Add Your Quote"),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          final ImagePicker picker = ImagePicker();
                          final XFile? image = await picker.pickImage(
                            source: ImageSource.gallery,
                          );
                          if (image != null) {
                            final bytes = await image.readAsBytes();
                            dialogSetState(() {
                              currentImage = bytes;
                            });
                          }
                        },
                        child: CircleAvatar(
                          radius: 40,
                          backgroundColor: Colors.grey.shade300,
                          backgroundImage: currentImage != null
                              ? _getImageProvider(currentImage)
                              : null,
                          child: currentImage == null
                              ? const Icon(Icons.camera_alt, size: 30)
                              : null,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextButton.icon(
                        onPressed: () async {
                          final ImagePicker picker = ImagePicker();
                          final XFile? image = await picker.pickImage(
                            source: ImageSource.gallery,
                          );
                          if (image != null) {
                            final bytes = await image.readAsBytes();
                            dialogSetState(() {
                              currentImage = bytes;
                            });
                          }
                        },
                        icon: const Icon(Icons.upload),
                        label: const Text("Upload Photo"),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: nameController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Name is Required";
                          }
                          return null;
                        },
                        decoration: const InputDecoration(labelText: "Name"),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: quoteController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Quote is Required";
                          }
                          return null;
                        },
                        decoration: const InputDecoration(labelText: "Quote"),
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        dynamic finalImage =
                            currentImage ?? "assets/rasal.jpeg";

                        setState(() {
                          if (isEditing) {
                            info[index!] = {
                              "Name": nameController.text.trim(),
                              "image": finalImage,
                              "quote": quoteController.text.trim(),
                            };
                          } else {
                            info.add({
                              "Name": nameController.text.trim(),
                              "image": finalImage,
                              "quote": quoteController.text.trim(),
                            });
                          }
                        });
                        Navigator.pop(context);
                      }
                    },
                    child: Text(isEditing ? "Save" : "Add"),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _deleteQuote(int index) {
    setState(() {
      info.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white70,
        onPressed: () => _showQuoteDialog(),
        child: const Icon(Icons.add_outlined, color: Colors.black),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.format_quote, color: Colors.white, size: 35),
                    SizedBox(width: 10),
                    Text(
                      "Quote App",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Quotes",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: info.length,
                  itemBuilder: (context, index) {
                    return Card(
                      elevation: 2,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        onTap: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Quote(
                                name: info[index]["Name"],
                                image: info[index]["image"],
                                quote: info[index]["quote"],
                              ),
                            ),
                          );

                          if (result != null) {
                            if (result['action'] == 'delete') {
                              _deleteQuote(index);
                            } else if (result['action'] == 'edit') {
                              _showQuoteDialog(index: index);
                            }
                          }
                        },
                        leading: CircleAvatar(
                          radius: 23,
                          backgroundImage: _getImageProvider(
                            info[index]["image"],
                          ),
                        ),
                        title: Text(
                          info[index]["Name"],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        trailing: SizedBox(
                          width: 96,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.blue,
                                ),
                                onPressed: () => _showQuoteDialog(index: index),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () => _deleteQuote(index),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
