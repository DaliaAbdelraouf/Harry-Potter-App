import 'package:flutter/material.dart';
import 'package:harry_potter_project/features/home/views/widgets/series_custom_widget.dart';
import 'dart:ui';
class SeriesScreen extends StatelessWidget {
  const SeriesScreen({super.key});

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
        
          Image.asset(
            'assets/images/background.jpeg',
            fit: BoxFit.cover,
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(
              color: Colors.black.withOpacity(0.2),
            ),
          ),
           SafeArea(
            child: ListView(
               padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),

              children: [
                 Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
       Image.asset(
                  'assets/images/magic.png',
                  width: 50,
                  height: 50,
                ),
                const SizedBox(height: 24),
            const SeriesCard(
                  imagePath: "assets/images/series1.png",
                  title: "Harry Potter and the Philosopher's Stone",
                  description: "Harry Potter, an eleven-year-old orphan discovers that he is a wizard and is invited to study at Hogwarts. Even as he escapes a dreary life and enters a world of magic, he finds trouble awaiting him.",
                  trailerUrl: "https://youtu.be/nE11U5iBnH0?si=oQUpSeYwrA3ASjhr",
                ),
                const SizedBox(height: 24),
               const  SeriesCard(
                  imagePath: "assets/images/series2.jpg",
                  title: "Harry Potter and the Chamber of Secrets",
                  description: "A house-elf warns Harry against returning to Hogwarts, but he decides to ignore it. When students and creatures at the school begin to get petrified, Harry finds himself surrounded in mystery.",
                  trailerUrl: "https://youtu.be/l91Km49W9qI?si=md2-167N36qB1bDW",
                ),
                    const SizedBox(height: 24),
               const  SeriesCard(
                  imagePath: "assets/images/series3.jpg",
                  title: "Harry Potter and the Prisoner of Azkaban",
                  description: "Harry Potter's third year at Hogwarts turns out to be eventful as he gets tutored by Professor Lupin, a Defence Against the Dark Arts teacher, and tackles Sirius Black, a vengeful fugitive prisoner.",
                  trailerUrl: "https://youtu.be/cK2WNlj6kR0?si=Ma53dUzKZC2ZGmm_",
                ),
                    const SizedBox(height: 24),
               const  SeriesCard(
                  imagePath: "assets/images/series4.jpg",
                  title: "Harry Potter and the Goblet of Fire",
                  description: "In his fourth year at Hogwarts, Harry must reluctantly compete in an ancient wizard tournament after someone mysteriously selects his name, while the Dark Lord secretly conspires something sinister.",
                  trailerUrl: "https://youtu.be/80kuiBq95So?si=tWY22TnNX0VIj6SP",
                ),
                    const SizedBox(height: 24),
               const  SeriesCard(
                  imagePath: "assets/images/series5.jpg",
                  title: "Harry Potter and the Order of the Phoenix",
                  description: "Harry Potter and Dumbledore's warning about the return of Lord Voldemort is not heeded by the wizard authorities who, in turn, look to undermine Dumbledore's authority at Hogwarts and discredit Harry.",
                  trailerUrl: "https://youtu.be/LLAaW1EgyY8?si=vmB-8cz8otgBPVxt",
                ),
                    const SizedBox(height: 24),
               const  SeriesCard(
                  imagePath: "assets/images/series6.jpg",
                  title: "Harry Potter and the Half-Blood Prince",
                  description: "Dumbledore and Harry Potter learn more about Voldemort's past and his rise to power. Meanwhile, Harry stumbles upon an old potions textbook belonging to a person calling himself the Half-Blood Prince.",
                  trailerUrl: "https://youtu.be/tAiy66Xrsz4?si=6qgrmEgaaJf3dN1T",
                ),
                    const SizedBox(height: 24),
               const  SeriesCard(
                  imagePath: "assets/images/series7.jpg",
                  title: "Harry Potter and the Deathly Hallows-1",
                  description: "Harry, Ron and Hermione go into hiding as Voldemort takes over the Ministry of Magic. Later, the trio tries to decipher the clues left to them by Dumbledore to find and destroy Voldemort's Horcruxes.",
                  trailerUrl: "https://youtu.be/Su1LOpjvdZ4?si=6gnapAWqK73O74Eg",
                ),
                    const SizedBox(height: 24),
               const  SeriesCard(
                  imagePath: "assets/images/series8.jpg",
                  title: "Harry Potter and the Deathly Hallows-2",
                  description: "Harry, Ron and Hermione set out on a quest to eliminate the remaining horcruxes. On the other hand, the students and teachers must unite to defend Hogwarts against Lord Voldemort and his minions.",
                  trailerUrl: "https://youtu.be/5NYt1qirBWg?si=X3GO0s-jyPFBB4K7",
                ),
              

             
                          
                
              ],
            ),
          ),
        ],
      ),
    );
  }
}
