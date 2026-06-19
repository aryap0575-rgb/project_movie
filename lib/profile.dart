import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  final List<TeamMember> members = const [
    TeamMember(
      name: 'Qolby Zakin Sephiana',
      role: 'Project Manager',
      id: '2311090',
    ),
    TeamMember(
      name: 'Gifari Al Farizi',
      role: 'UI/UX Designer',
      id: '2311083',
    ),
    TeamMember(
      name: 'Arya Putra Pratama',
      role: 'Frontend Developer',
      id: '2311076',
    ),
    TeamMember(
      name: 'Muhammad Andika',
      role: 'Backend Developer',
      id: '2311073',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF09082B),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF09082B),
              Color(0xFF11103A),
              Color(0xFF0B092D),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.movie_creation_outlined,
                                color: Color(0xFFE6B5FF),
                                size: 18,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'CinePremium',
                                style: TextStyle(
                                  color: Color(0xFFE6B5FF),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                          IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: const Icon(
                              Icons.arrow_back_rounded,
                              color: Color(0xFFE6D8FF),
                              size: 22,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 26),
                      const Text(
                        'Our Team',
                        style: TextStyle(
                          color: Color(0xFFE8E2FF),
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF312A58),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: RichText(
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: 'DEPARTMENT  ',
                                style: TextStyle(
                                  color: Color(0xFFAFA6C9),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.8,
                                ),
                              ),
                              TextSpan(
                                text: 'Informatics',
                                style: TextStyle(
                                  color: Color(0xFFE7D5FF),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 26),
                      Column(
                        children: members.map((member) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: TeamCard(member: member),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        width: double.infinity,
                        height: 1,
                        color: const Color(0xFF24204B),
                      ),
                      const SizedBox(height: 26),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.18),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.school_outlined,
                              color: Color(0xFFDAB4FF),
                              size: 26,
                            ),
                            SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'MULIA UNIVERSITY',
                                  style: TextStyle(
                                    color: Color(0xFFD7C9EF),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 3,
                                  ),
                                ),
                                Text(
                                  'BALIKPAPAN',
                                  style: TextStyle(
                                    color: Color(0xFFD7C9EF),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 54),
                    ],
                  ),
                ),
              ),
              const ProfileBottomNavigation(),
            ],
          ),
        ),
      ),
    );
  }
}

class TeamCard extends StatelessWidget {
  final TeamMember member;

  const TeamCard({
    super.key,
    required this.member,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 78,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF181640).withOpacity(0.92),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFF2A2556),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          ProfileAvatar(
            name: member.name,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFE8E2FF),
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  member.role,
                  style: const TextStyle(
                    color: Color(0xFFCDA9FF),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'ID: ${member.id}',
                  style: const TextStyle(
                    color: Color(0xFFDCD3F2),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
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

class ProfileAvatar extends StatelessWidget {
  final String name;

  const ProfileAvatar({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    final String initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return Container(
      width: 54,
      height: 54,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFFD9B5FF),
          width: 2,
        ),
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1A183E),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            initial,
            style: const TextStyle(
              color: Color(0xFFE6B5FF),
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileBottomNavigation extends StatelessWidget {
  const ProfileBottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: const BoxDecoration(
        color: Color(0xFF171548),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          ProfileNavButton(
            icon: Icons.home_outlined,
            isActive: false,
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ProfileNavButton(
            icon: Icons.favorite_border_rounded,
            isActive: false,
            onTap: () {},
          ),
          ProfileNavButton(
            icon: Icons.person_rounded,
            isActive: true,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class ProfileNavButton extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const ProfileNavButton({
    super.key,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(
        icon,
        color: isActive ? const Color(0xFFF0A7FF) : const Color(0xFFAAA2C8),
        size: 23,
      ),
    );
  }
}

class TeamMember {
  final String name;
  final String role;
  final String id;

  const TeamMember({
    required this.name,
    required this.role,
    required this.id,
  });
}