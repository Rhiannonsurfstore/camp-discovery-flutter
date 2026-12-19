import 'package:flutter/material.dart';

void main() {
  runApp(const CampDiscoveryApp());
}

const Color brandColor = Color(0xFF6750A4);
const Color pageBackground = Color(0xFFFFFBFE);
const String lakeImage = 'assets/images/camp_lake.jpg';

class CampDiscoveryApp extends StatelessWidget {
  const CampDiscoveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Camp Discovery',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: brandColor),
        useMaterial3: true,
        scaffoldBackgroundColor: pageBackground,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter layout demo'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            ImageSection(),
            TitleSection(),
            ButtonSection(),
            DescriptionSection(),
          ],
        ),
      ),
    );
  }
}

class ImageSection extends StatelessWidget {
  const ImageSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      lakeImage,
      width: double.infinity,
      height: 270,
      fit: BoxFit.cover,
    );
  }
}

class TitleSection extends StatelessWidget {
  const TitleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Lake Oeschinen Campground',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 7),
                Text(
                  'Kandersteg, Switzerland',
                  style: TextStyle(color: Colors.grey.shade700),
                ),
              ],
            ),
          ),
          const Icon(Icons.star, color: Colors.redAccent),
          const SizedBox(width: 5),
          const Text('41'),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ActionButton(
          icon: Icons.call,
          label: 'CALL',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CallPage()),
          ),
        ),
        ActionButton(
          icon: Icons.near_me,
          label: 'ROUTE',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const RoutePage()),
          ),
        ),
        ActionButton(
          icon: Icons.share,
          label: 'SHARE',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SharePage()),
          ),
        ),
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        child: Column(
          children: [
            Icon(icon, color: brandColor, size: 25),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                color: brandColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DescriptionSection extends StatelessWidget {
  const DescriptionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Text(
        'Lake Oeschinen lies at the foot of the Blüemlisalp in the Bernese Alps. '
        'It is one of the beautiful alpine lakes in Switzerland. The area offers '
        'spectacular mountain views, walking trails, fresh air and a peaceful '
        'place to enjoy nature. Visitors can explore the surroundings, take '
        'photographs and enjoy a memorable camping experience.',
        style: TextStyle(fontSize: 15, height: 1.5),
        textAlign: TextAlign.justify,
      ),
    );
  }
}

class CallPage extends StatelessWidget {
  const CallPage({super.key});

  static const List<Contact> contacts = [
    Contact('Camping Reception', '+41 33 675 11 18', Icons.support_agent),
    Contact('Tourist Information', '+41 33 675 80 80', Icons.info_outline),
    Contact('Mountain Rescue', '+41 144', Icons.health_and_safety),
    Contact('Transport Office', '+41 33 675 12 34', Icons.directions_bus),
    Contact('Camp Manager', '+41 79 555 01 20', Icons.person_outline),
    Contact('Emergency Services', '112', Icons.emergency),
    Contact('Visitor Support', '+41 33 675 22 10', Icons.headset_mic),
    Contact('Activities Desk', '+41 33 675 33 20', Icons.hiking),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact numbers')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: contacts.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) => ContactCard(contact: contacts[index]),
      ),
    );
  }
}

class Contact {
  final String name;
  final String phone;
  final IconData icon;

  const Contact(this.name, this.phone, this.icon);
}

class ContactCard extends StatelessWidget {
  final Contact contact;

  const ContactCard({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: brandColor.withValues(alpha: 0.12),
          child: Icon(contact.icon, color: brandColor),
        ),
        title: Text(
          contact.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(contact.phone),
        trailing: const Icon(Icons.phone_outlined, color: brandColor),
      ),
    );
  }
}

class RoutePage extends StatelessWidget {
  const RoutePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Explore the route')),
      body: ListView(
        children: const [
          ImageSectionForPage(height: 300),
          Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Your journey to Lake Oeschinen',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Text(
              'The lake can be reached from Kandersteg. Visitors can take the '
              'gondola lift and continue on foot along the marked walking path. '
              'Check local transport information and trail conditions before '
              'starting your trip. Enjoy the mountain scenery and follow all '
              'posted safety instructions.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class SharePage extends StatelessWidget {
  const SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Share destination')),
      body: ListView(
        children: const [
          ImageSectionForPage(height: 300),
          Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Share the beauty of nature',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Text(
              'Lake Oeschinen is a wonderful destination for people who love '
              'mountains, fresh air and outdoor adventures. Share this place '
              'with friends and family and encourage them to discover its '
              'beautiful views and peaceful atmosphere.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class ImageSectionForPage extends StatelessWidget {
  final double height;

  const ImageSectionForPage({
    super.key,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      lakeImage,
      width: double.infinity,
      height: height,
      fit: BoxFit.cover,
    );
  }
}
