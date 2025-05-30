import 'package:flutter/material.dart';
import '../styles/themes/colors.dart';
import '../styles/themes/Typography.dart';
import '../components/tag.dart'; // Ensure this Tag component supports icon display

class SocialMediaAdder extends StatefulWidget {
  final String title;

  const SocialMediaAdder({super.key, this.title = 'Ajouter Une Compétence'});

  @override
  _SocialMediaAdderState createState() => _SocialMediaAdderState();
}

class _SocialMediaAdderState extends State<SocialMediaAdder> {
  final TextEditingController _linkController = TextEditingController();
  final List<Map<String, dynamic>> _socialMediaLinks = [];
  String _selectedPlatform = 'LinkedIn'; // Default platform
  final Map<String, IconData> _platformIcons = {
    'LinkedIn': Icons.linked_camera, // Replace with actual icons
    'Instagram': Icons.camera_alt, // Replace with actual icons
    'Facebook': Icons.facebook, // Replace with actual icons
    'YouTube': Icons.video_call, // Replace with actual icons
    // Add more platforms as needed
  };

  void _addSocialMediaLink() {
    if (_linkController.text.isNotEmpty) {
      setState(() {
        _socialMediaLinks.add({
          'platform': _selectedPlatform,
          'url': _linkController.text,
        });
        _linkController.clear();
        _selectedPlatform = 'LinkedIn'; // Reset to default
      });
    }
  }

  void _removeSocialMediaLink(int index) {
    setState(() {
      _socialMediaLinks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.dark,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              flex: 5,
              child: TextField(
                controller: _linkController,
                decoration: InputDecoration(
                  hintText: 'Entrez un lien',
                  filled: true,
                  fillColor: AppColors.light,
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: AppColors.dark,
                      width: 2.0,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: AppColors.dark,
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: DropdownButtonFormField<String>(
                value: _selectedPlatform,
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedPlatform = newValue!;
                  });
                },
                items: _platformIcons.keys
                    .map((platform) => DropdownMenuItem<String>(
                          value: platform,
                          child: Icon(_platformIcons[platform],
                              color: AppColors.dark),
                        ))
                    .toList(),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.light,
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: AppColors.dark,
                      width: 2.0,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: AppColors.dark,
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: _addSocialMediaLink,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.dark,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Icon(Icons.add, color: AppColors.light),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.lightGray,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppColors.gray,
              width: 2.0,
            ),
          ),
          child: SizedBox(
            height: 100,
            width: double.infinity,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Wrap(
                spacing: 8.0,
                runSpacing: 4.0,
                children: _socialMediaLinks
                    .map(
                      (link) => GestureDetector(
                        onLongPress: () => _removeSocialMediaLink(
                            _socialMediaLinks.indexOf(link)),
                        child:
                            Tag(text: link['platform'], color: AppColors.dark),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
