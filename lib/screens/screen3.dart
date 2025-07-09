import 'package:beatsly/screens/screen1.dart';
import 'package:beatsly/screens/screen2.dart';
import 'package:beatsly/screens/screen4.dart';
import 'package:flutter/material.dart';

class Screen3 extends StatefulWidget {
  const Screen3({super.key});

  @override
  State<Screen3> createState() => _Screen3State();
}

class _Screen3State extends State<Screen3> {
  double currentProgress = 60; // Example current time (seconds)
  double totalDuration = 180; // Example total duration (seconds)
  bool isPlaying = false; // Play/Pause state

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Let Me Love You',
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'John Lennon',
              style: Theme.of(
                context,
              ).textTheme.bodySmall!.copyWith(color: Colors.white70),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {
              // Extra options
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),

            // Album Art
            Center(
              child: Container(
                height: 400,
                width: 300,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage('assets/images/Ayra Starr.jpg'),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Song Title
            Text(
              'Last Heartbreak',
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Artist Name
            Text(
              'Ayra Starr',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.copyWith(color: Colors.white70),
            ),

            const SizedBox(height: 5),

            // Progress bar with time on the same row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Text(
                    formatDuration(Duration(seconds: currentProgress.toInt())),
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 2,
                        thumbShape: const RoundSliderThumbShape(
                          enabledThumbRadius: 6,
                        ),
                        overlayShape: const RoundSliderOverlayShape(
                          overlayRadius: 12,
                        ),
                      ),
                      child: Slider(
                        value: currentProgress,
                        min: 0.0,
                        max: totalDuration,
                        activeColor: Colors.orange,
                        inactiveColor: Colors.white24,
                        onChanged: (value) {
                          setState(() {
                            currentProgress = value;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    formatDuration(Duration(seconds: totalDuration.toInt())),
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),

            // Control Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Shuffle Button
                IconButton(
                  icon: const Icon(
                    Icons.shuffle,
                    color: Colors.white,
                    size: 30,
                  ),
                  onPressed: () {
                    // Toggle shuffle mode
                  },
                ),

                const SizedBox(width: 20),

                // Previous Song Button
                IconButton(
                  icon: const Icon(
                    Icons.skip_previous,
                    color: Colors.white,
                    size: 40,
                  ),
                  onPressed: () {
                    // Play previous track
                  },
                ),

                const SizedBox(width: 20),

                // Play/Pause Button
                IconButton(

                  icon: Icon(
                    isPlaying ? Icons.pause : Icons.play_arrow,
                    color: Colors.white,
                    size: 50,
                  ),
                  onPressed: () {
                    setState(() {
                      isPlaying = !isPlaying;
                    });
                  },
                ),

                const SizedBox(width: 20),

                // Next Song Button
                IconButton(
                  icon: const Icon(
                    Icons.skip_next,
                    color: Colors.white,
                    size: 40,
                  ),
                  onPressed: () {
                    // Play next track
                  },
                ),

                const SizedBox(width: 20),

                // Repeat Button
                IconButton(
                  icon: const Icon(Icons.repeat, color: Colors.white, size: 30),
                  onPressed: () {
                    // Toggle repeat mode
                  },
                ),
              ],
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

  // Helper to format seconds to mm:ss
  String formatDuration(Duration duration) {
    String minutes = duration.inMinutes.toString().padLeft(2, '0');
    String seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
