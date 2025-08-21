import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SeriesCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;
  final String trailerUrl;

  const SeriesCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
    required this.trailerUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 135,
      height: 135,
      decoration: const BoxDecoration(
        color: Color.fromARGB(90, 255, 255, 255),
        borderRadius: BorderRadius.all(Radius.circular(25)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              imagePath,
              width: 120,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                ),
                Text(
                  description,
                  style: const TextStyle(fontSize: 10),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: 140,
                  height: 35,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      final Uri url = Uri.parse(trailerUrl);
                      if (await canLaunchUrl(url)) {
                        await launchUrl(url, mode: LaunchMode.externalApplication);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Could not launch trailer')),
                        );
                      }
                    },
                    icon: const Icon(Icons.play_arrow, size: 18, color: Colors.white),
                    label: const Text(
                      "Watch Trailer",
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xffBB8800),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      elevation: 2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}