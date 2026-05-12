import 'package:flutter/material.dart';
import 'package:coffee_lover/widgets/theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CoffeColors.dark,
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 30,
            fontStyle: FontStyle.italic,
          ),
        ),
        elevation: 20,
        shadowColor: CoffeColors.grey.withOpacity(0.5),
        backgroundColor: CoffeColors.dark,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                children: [
                  /// Avatar
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(
                      "https://instagram.fisb9-1.fna.fbcdn.net/v/t51.82787-19/681343891_18087972947263752_6204653301247866390_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby4xMDgwLmMyIn0&_nc_ht=instagram.fisb9-1.fna.fbcdn.net&_nc_cat=100&_nc_oc=Q6cZ2gGIee3aczwi2of18X8hD7gBiRvzCaCEZ5nok9N-NLUtNkmHyb822_wjlcJR6IEu78M&_nc_ohc=WAvMAvg4ntcQ7kNvwGQhpHN&_nc_gid=9jmAJcsTqdSSVXYCHQzQZQ&edm=ALGbJPMBAAAA&ccb=7-5&oh=00_Af6hUf_06I7goAFt4NMmDTkeU1MhDJ0C2BQNHvn-fLDZ2g&oe=6A07C6DB&_nc_sid=7d3ac5",
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// Name
                  const Text(
                    "Muhammad Usama",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  /// Email
                  const Text(
                    "usama@email.com",
                    style: TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 10),

                  /// Edit Button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: CoffeColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "Edit Profile",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: CoffeColors.secondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: Colors.white12,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    _StatItem(title: "Orders", value: "12"),
                    _StatItem(title: "Favorites", value: "8"),
                    _StatItem(title: "Reviews", value: "5"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // MENU OPTIONS
            _buildMenuItem(Icons.person, "Account Settings"),
            _buildMenuItem(Icons.lock, "Privacy"),
            _buildMenuItem(Icons.payment, "Payment Methods"),
            _buildMenuItem(Icons.notifications, "Notifications"),
            _buildMenuItem(Icons.help, "Help & Support"),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                tileColor: Color(0xFFC67C4E),
                leading: const Icon(Icons.logout, color: Colors.white54),
                title: const Text(
                  "Logout",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: CoffeColors.secondary,
                  ),
                ),
                onTap: () {},
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // REUSABLE MENU TILE
  Widget _buildMenuItem(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        tileColor: Colors.white12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        leading: Icon(icon, color: Colors.white),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.white54,
        ),
        onTap: () {},
      ),
    );
  }
}

// STATS WIDGET
class _StatItem extends StatelessWidget {
  final String title;
  final String value;

  const _StatItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(title, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}
