import 'package:beatsly/screens/screen1.dart';
import 'package:beatsly/screens/screen2.dart';
import 'package:beatsly/screens/screen3.dart';
import 'package:flutter/material.dart';

class Screen4 extends StatelessWidget {
  const Screen4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 20.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header Section
                    Center(
                      child: Column(
                        children: [
                          // Profile Picture
                          const CircleAvatar(
                            radius: 50,
                            backgroundImage: AssetImage(
                              'assets/images/Ayra Starr.jpg',
                            ), // Replace with user image
                          ),
                          SizedBox(height: 10),

                          // User Name
                          Text(
                            'Kinzy',
                            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          // Personalized Greeting
                          Text(
                            'Welcome back!',
                            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                  color: Colors.white70,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Stats Overview
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        // Playlists Stat
                        Column(
                          children: [
                            Text(
                              '14',
                              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                                    color: Colors.orange,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text(
                              'Playlists',
                              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    color: Colors.white,
                                  ),
                            ),
                          ],
                        ),
                        // Liked Songs Stat
                        Column(
                          children: [
                            Text(
                              '125',
                              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                                    color: Colors.orange,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text(
                              'Liked Songs',
                              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    color: Colors.white,
                                  ),
                            ),
                          ],
                        ),
                        // Followers Stat
                        Column(
                          children: [
                            Text(
                              '47',
                              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                                    color: Colors.orange,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text(
                              'Followers',
                              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    color: Colors.white,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Action Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            // Navigate to Edit Profile Screen
                          },
                          child: const Text('Edit Profile', 
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            // Navigate to Settings Screen
                          },
                          child: const Text('Settings',
                          style: TextStyle(
                              color: Colors.white,
                            ),),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            // Share Profile Functionality
                          },
                          child: const Text('Share',
                          style: TextStyle(
                              color: Colors.white,
                            ),),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Scrollable List (User Playlists)
                    Text(
                      'My Playlists',
                      style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 10),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 5, // Number of playlists
                      itemBuilder: (context, index) {
                        final playlists = [
                          'Chill Vibes',
                          'Workout Mix',
                          'Top Hits 2025',
                          'Relax & Unwind',
                          'Party Anthems',
                        ];
                        return ListTile(
                          leading: const CircleAvatar(
                            backgroundImage: AssetImage(
                              'assets/images/Moonlight.jpg',
                            ), // Replace with playlist cover
                          ),
                          title: Text(
                            playlists[index],
                            style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                  color: Colors.white,
                                ),
                          ),
                          onTap: () {
                            // Navigate to Playlist Details Screen
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0, // static for now
        onTap: (index) {
          Widget screen;
          switch (index) {
            case 0:
              screen = const Screen1(); // reload same screen
              break;
            case 1:
              screen = const Screen2(); // replace with AlbumScreen()
              break;
            case 2:
              screen = const Screen3(); // replace with MyMusicScreen()
              break;
            case 3:
              screen = const Screen4(); // replace with ProfileScreen()
              break;
            default:
              screen = const Screen1();
          }

          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        },
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.white.withOpacity(0.6),
        backgroundColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.album), label: 'Albums'),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_music),
            label: 'My Music',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
