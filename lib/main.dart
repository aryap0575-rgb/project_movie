import 'package:flutter/material.dart';
import 'profile.dart';

void main() {
  runApp(const FlickViewApp());
}

class FlickViewApp extends StatelessWidget {
  const FlickViewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FlickView',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

// =======================
// LOGIN PAGE
// =======================

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool obscurePassword = true;

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void login() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomePage(),
      ),
    );
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF070A2D),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF070A2D),
              Color(0xFF100D38),
              Color(0xFF18092F),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top -
                    MediaQuery.of(context).padding.bottom,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  children: [
                    const SizedBox(height: 58),
                    const BigFilmLogo(),
                    const SizedBox(height: 16),
                    ShaderMask(
                      shaderCallback: (bounds) {
                        return const LinearGradient(
                          colors: [
                            Color(0xFFE9A7FF),
                            Color(0xFFB174FF),
                          ],
                        ).createShader(bounds);
                      },
                      child: const Text(
                        'FlickView',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 38,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(26, 28, 26, 44),
                      decoration: BoxDecoration(
                        color: const Color(0xFF17143F).withOpacity(0.78),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFF322C68),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            'Welcome Back',
                            style: TextStyle(
                              color: Color(0xFFE7E3FF),
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Stream your favorite masterpieces',
                            style: TextStyle(
                              color: Color(0xFFA7A0C6),
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 22),
                          LoginTextField(
                            controller: usernameController,
                            hintText: 'Username',
                            icon: Icons.person_outline_rounded,
                          ),
                          const SizedBox(height: 10),
                          LoginTextField(
                            controller: passwordController,
                            hintText: 'Password',
                            icon: Icons.lock_outline_rounded,
                            obscureText: obscurePassword,
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  obscurePassword = !obscurePassword;
                                });
                              },
                              icon: Icon(
                                obscurePassword
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: const Color(0xFFC9C3EC),
                                size: 19,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            height: 45,
                            child: ElevatedButton(
                              onPressed: login,
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.zero,
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                              ),
                              child: Ink(
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFC020F0),
                                      Color(0xFFB329F5),
                                      Color(0xFFC22DF2),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: const Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Login',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      SizedBox(width: 6),
                                      Icon(
                                        Icons.arrow_forward_rounded,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 92),
                    const Text(
                      '© 2024 CINEPREMIUM STUDIOS. ALL RIGHTS RESERVED.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF565073),
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class LoginTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData icon;
  final bool obscureText;
  final Widget? suffixIcon;

  const LoginTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.icon,
    this.obscureText = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: const Color(0xFF0F0D30),
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: const Color(0xFF272155),
          width: 1,
        ),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
        ),
        cursorColor: const Color(0xFFC020F0),
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: const EdgeInsets.only(top: 11),
          prefixIcon: Icon(
            icon,
            color: const Color(0xFFC9C3EC),
            size: 18,
          ),
          suffixIcon: suffixIcon,
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Color(0xFF6F688B),
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class BigFilmLogo extends StatelessWidget {
  const BigFilmLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64,
      height: 64,
      child: CustomPaint(
        painter: BigFilmLogoPainter(),
      ),
    );
  }
}

class BigFilmLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint bodyPaint = Paint()
      ..color = const Color(0xFFA978FF)
      ..style = PaintingStyle.fill;

    final Paint cutPaint = Paint()
      ..color = const Color(0xFF070A2D)
      ..style = PaintingStyle.fill;

    final RRect body = RRect.fromRectAndRadius(
      Rect.fromLTWH(4, 4, size.width - 8, size.height - 8),
      const Radius.circular(5),
    );

    canvas.drawRRect(body, bodyPaint);

    for (double y = 11; y <= 47; y += 9) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(9, y, 5, 5),
          const Radius.circular(1),
        ),
        cutPaint,
      );

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(size.width - 14, y, 5, 5),
          const Radius.circular(1),
        ),
        cutPaint,
      );
    }

    final Path playPath = Path()
      ..moveTo(24, 19)
      ..lineTo(46, 27)
      ..lineTo(24, 35)
      ..close();

    canvas.drawPath(playPath, cutPaint);

    final Path bottomPath = Path()
      ..moveTo(24, 35)
      ..lineTo(46, 43)
      ..lineTo(24, 43)
      ..close();

    canvas.drawPath(bottomPath, cutPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// =======================
// HOME PAGE
// =======================

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedCategory = 0;

  final TextEditingController searchController = TextEditingController();

  final List<String> categories = [
    'All',
    'Action',
    'Sci-Fi',
    'Drama',
    'Thriller',
  ];

  final List<MovieData> movies = const [
    MovieData(
      title: 'Neon Horizon',
      rating: '8.4',
      year: '2024',
      genre: 'Sci-Fi',
      imageUrl:
          'https://images.unsplash.com/photo-1519608487953-e999c86e7455?auto=format&fit=crop&w=600&q=80',
    ),
    MovieData(
      title: 'Beyond The Void',
      rating: '7.9',
      year: '2023',
      genre: 'Sci-Fi',
      imageUrl:
          'https://images.unsplash.com/photo-1534447677768-be436bb09401?auto=format&fit=crop&w=600&q=80',
    ),
    MovieData(
      title: 'Silent Encore',
      rating: '9.1',
      year: '2024',
      genre: 'Drama',
      imageUrl:
          'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?auto=format&fit=crop&w=600&q=80',
    ),
    MovieData(
      title: 'Protocol Zero',
      rating: '8.2',
      year: '2024',
      genre: 'Action',
      imageUrl:
          'https://images.unsplash.com/photo-1535223289827-42f1e9919769?auto=format&fit=crop&w=600&q=80',
    ),
  ];

  List<MovieData> get filteredMovies {
    final keyword = searchController.text.toLowerCase().trim();

    if (keyword.isEmpty) {
      return movies;
    }

    return movies.where((movie) {
      return movie.title.toLowerCase().contains(keyword);
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<MovieData> displayedMovies = filteredMovies;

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
              Color(0xFF080727),
              Color(0xFF120D38),
              Color(0xFF09082B),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          FlickViewHeaderLogo(),
                          Icon(
                            Icons.dark_mode_outlined,
                            color: Color(0xFFE9D5FF),
                            size: 22,
                          ),
                        ],
                      ),
                      const SizedBox(height: 34),
                      SearchMovieField(
                        controller: searchController,
                        hintText: 'Search movies...',
                        onChanged: (value) {
                          setState(() {});
                        },
                        onClear: () {
                          searchController.clear();
                          setState(() {});
                        },
                      ),
                      const SizedBox(height: 28),
                      SizedBox(
                        height: 34,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: categories.length,
                          separatorBuilder: (context, index) {
                            return const SizedBox(width: 10);
                          },
                          itemBuilder: (context, index) {
                            return MovieCategoryChip(
                              title: categories[index],
                              isActive: selectedCategory == index,
                              onTap: () {
                                setState(() {
                                  selectedCategory = index;
                                });
                              },
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                      if (displayedMovies.isEmpty)
                        const EmptyMovieResult()
                      else
                        GridView.builder(
                          itemCount: displayedMovies.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 20,
                            childAspectRatio: 0.68,
                          ),
                          itemBuilder: (context, index) {
                            final movie = displayedMovies[index];

                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        MovieDetailPage(movie: movie),
                                  ),
                                );
                              },
                              child: MovieGridCard(movie: movie),
                            );
                          },
                        ),
                      const SizedBox(height: 36),
                    ],
                  ),
                ),
              ),
              const HomeBottomNavigation(),
            ],
          ),
        ),
      ),
    );
  }
}

class FlickViewHeaderLogo extends StatelessWidget {
  const FlickViewHeaderLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        SmallFilmLogo(),
        SizedBox(width: 7),
        Text(
          'FlickView',
          style: TextStyle(
            color: Color(0xFFEFC2FF),
            fontSize: 15,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.4,
          ),
        ),
      ],
    );
  }
}

class SmallFilmLogo extends StatelessWidget {
  const SmallFilmLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 23,
      height: 28,
      decoration: BoxDecoration(
        color: const Color(0xFFB57CFF),
        borderRadius: BorderRadius.circular(2),
      ),
      child: CustomPaint(
        painter: SmallFilmLogoPainter(),
      ),
    );
  }
}

class SmallFilmLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint cutPaint = Paint()
      ..color = const Color(0xFF09082B)
      ..style = PaintingStyle.fill;

    for (double y = 4; y <= 21; y += 6) {
      canvas.drawRect(
        Rect.fromLTWH(2, y, 3, 3),
        cutPaint,
      );

      canvas.drawRect(
        Rect.fromLTWH(size.width - 5, y, 3, 3),
        cutPaint,
      );
    }

    final Path playPath = Path()
      ..moveTo(8, 7)
      ..lineTo(17, 13)
      ..lineTo(8, 19)
      ..close();

    canvas.drawPath(playPath, cutPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SearchMovieField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const SearchMovieField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        color: const Color(0xFF18103B).withOpacity(0.72),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: const Color(0xFFE5B6FF),
          width: 1.6,
        ),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
        ),
        cursorColor: const Color(0xFFE5B6FF),
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: const EdgeInsets.only(top: 16),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: Color(0xFFC5A6DE),
            size: 24,
          ),
          suffixIcon: IconButton(
            onPressed: onClear,
            icon: const Icon(
              Icons.close_rounded,
              color: Color(0xFFC5A6DE),
              size: 22,
            ),
          ),
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Color(0xFF82749C),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class EmptyMovieResult extends StatelessWidget {
  const EmptyMovieResult({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 40,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF171548).withOpacity(0.85),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF332763),
          width: 1,
        ),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.search_off_rounded,
            color: Color(0xFFE5B6FF),
            size: 42,
          ),
          SizedBox(height: 12),
          Text(
            'Film tidak ditemukan',
            style: TextStyle(
              color: Color(0xFFF2E7FF),
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Coba cari judul film yang lain',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFB9A9D3),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class MovieCategoryChip extends StatelessWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const MovieCategoryChip({
    super.key,
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFE9B0FF) : const Color(0xFF211B45),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive ? Colors.transparent : const Color(0xFF30295D),
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color:
                  isActive ? const Color(0xFF3D1A57) : const Color(0xFFE2D7F6),
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}

class MovieGridCard extends StatelessWidget {
  final MovieData movie;

  const MovieGridCard({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF171548),
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: const Color(0xFF332763),
          width: 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              movie.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF20154D),
                        Color(0xFF0E0B2E),
                      ],
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.movie_creation_outlined,
                      color: Color(0xFFE6B5FF),
                      size: 38,
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.15),
                    const Color(0xFF0B092D).withOpacity(0.86),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 10,
            right: 10,
            bottom: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFF2E7FF),
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF241B4C),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        movie.rating,
                        style: const TextStyle(
                          color: Color(0xFFEFC2FF),
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      movie.year,
                      style: const TextStyle(
                        color: Color(0xFFB9A9D3),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =======================
// DETAIL PAGE
// =======================

class MovieDetailPage extends StatelessWidget {
  final MovieData movie;

  const MovieDetailPage({
    super.key,
    required this.movie,
  });

  void goToHome(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const HomePage(),
      ),
      (route) => false,
    );
  }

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
              Color(0xFF080727),
              Color(0xFF11103A),
              Color(0xFF09082B),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const FlickViewHeaderLogo(),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  icon: const Icon(
                                    Icons.arrow_back_rounded,
                                    color: Color(0xFFE9D5FF),
                                    size: 21,
                                  ),
                                ),
                                const Icon(
                                  Icons.dark_mode_outlined,
                                  color: Color(0xFFE9D5FF),
                                  size: 22,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 320,
                        width: double.infinity,
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: Image.network(
                                movie.imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    decoration: const BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Color(0xFF251750),
                                          Color(0xFF09082B),
                                        ],
                                      ),
                                    ),
                                    child: const Center(
                                      child: Icon(
                                        Icons.movie_creation_outlined,
                                        color: Color(0xFFE6B5FF),
                                        size: 60,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      const Color(0xFF09082B).withOpacity(0.25),
                                      const Color(0xFF09082B),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 76,
                                    height: 76,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFFC020F0),
                                          Color(0xFFB329F5),
                                        ],
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFFC020F0)
                                              .withOpacity(0.35),
                                          blurRadius: 18,
                                          offset: const Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.play_arrow_rounded,
                                      color: Colors.white,
                                      size: 44,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  const Text(
                                    'WATCH TRAILER',
                                    style: TextStyle(
                                      color: Color(0xFFE6B5FF),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 0.8,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              right: 22,
                              bottom: 38,
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF28214F),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.share_outlined,
                                  color: Color(0xFFE5B6FF),
                                  size: 22,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              movie.title,
                              style: const TextStyle(
                                color: Color(0xFFF2E7FF),
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star_rounded,
                                  color: Color(0xFFFFD54F),
                                  size: 17,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  movie.rating,
                                  style: const TextStyle(
                                    color: Color(0xFFFFD54F),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                DetailBadge(text: movie.genre),
                                const SizedBox(width: 8),
                                DetailBadge(text: movie.year),
                              ],
                            ),
                            const SizedBox(height: 22),
                            Text(
                              movie.description,
                              style: const TextStyle(
                                color: Color(0xFFC9BEDF),
                                fontSize: 13,
                                height: 1.55,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 28),
                            GridView.count(
                              crossAxisCount: 2,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 2.35,
                              children: [
                                DetailInfoBox(
                                  title: 'Director',
                                  value: movie.director,
                                ),
                                DetailInfoBox(
                                  title: 'Runtime',
                                  value: movie.runtime,
                                ),
                                DetailInfoBox(
                                  title: 'Language',
                                  value: movie.language,
                                ),
                                DetailInfoBox(
                                  title: 'Maturity',
                                  value: movie.maturity,
                                ),
                              ],
                            ),
                            const SizedBox(height: 28),
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: OutlinedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          WishlistPage(movie: movie),
                                    ),
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                    color: Color(0xFFE5B6FF),
                                    width: 1.3,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(28),
                                  ),
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.add_rounded,
                                      color: Color(0xFFE5B6FF),
                                      size: 20,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'Add to Watchlist',
                                      style: TextStyle(
                                        color: Color(0xFFF2E7FF),
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 26),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              DetailBottomNavigation(
                onHomeTap: () {
                  goToHome(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailBadge extends StatelessWidget {
  final String text;

  const DetailBadge({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF241B4C),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFEFC2FF),
          fontSize: 9,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class DetailInfoBox extends StatelessWidget {
  final String title;
  final String value;

  const DetailInfoBox({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF171548),
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: const Color(0xFF30295D),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFB9A9D3),
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFFF2E7FF),
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// =======================
// FAVORITE PAGE
// =======================

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  bool showSearch = false;

  final TextEditingController favoriteSearchController =
      TextEditingController();

  final List<MovieData> favoriteMovies = const [
    MovieData(
      title: 'Neon Shadows',
      rating: '4.9',
      year: '2024',
      genre: 'Sci-Fi',
      imageUrl:
          'https://images.unsplash.com/photo-1519608487953-e999c86e7455?auto=format&fit=crop&w=600&q=80',
    ),
    MovieData(
      title: 'The Last Waltz',
      rating: '4.7',
      year: '2023',
      genre: 'Drama',
      imageUrl:
          'https://images.unsplash.com/photo-1519671482749-fd09be7ccebf?auto=format&fit=crop&w=600&q=80',
    ),
    MovieData(
      title: 'Midnight Run',
      rating: '4.5',
      year: '2024',
      genre: 'Thriller',
      imageUrl:
          'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=600&q=80',
    ),
    MovieData(
      title: 'Frost & Fire',
      rating: '4.8',
      year: '2024',
      genre: 'Fantasy',
      imageUrl:
          'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?auto=format&fit=crop&w=600&q=80',
    ),
    MovieData(
      title: 'The Watcher',
      rating: '4.2',
      year: '2023',
      genre: 'Horror',
      imageUrl:
          'https://images.unsplash.com/photo-1495567720989-cebdbdd97913?auto=format&fit=crop&w=600&q=80',
    ),
    MovieData(
      title: 'Velocity',
      rating: '4.6',
      year: '2024',
      genre: 'Action',
      imageUrl:
          'https://images.unsplash.com/photo-1503376780353-7e6692767b70?auto=format&fit=crop&w=600&q=80',
    ),
    MovieData(
      title: 'Crystal Echo',
      rating: '4.4',
      year: '2024',
      genre: 'Fantasy',
      imageUrl:
          'https://images.unsplash.com/photo-1534447677768-be436bb09401?auto=format&fit=crop&w=600&q=80',
    ),
    MovieData(
      title: 'Shadow Pact',
      rating: '4.3',
      year: '2023',
      genre: 'Action',
      imageUrl:
          'https://images.unsplash.com/photo-1505686994434-e3cc5abf1330?auto=format&fit=crop&w=600&q=80',
    ),
  ];

  List<MovieData> get filteredFavorites {
    final keyword = favoriteSearchController.text.toLowerCase().trim();

    if (keyword.isEmpty) {
      return favoriteMovies;
    }

    return favoriteMovies.where((movie) {
      return movie.title.toLowerCase().contains(keyword);
    }).toList();
  }

  @override
  void dispose() {
    favoriteSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayedFavorites = filteredFavorites;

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
              Color(0xFF080727),
              Color(0xFF120D38),
              Color(0xFF09082B),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const FlickViewHeaderLogo(),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    showSearch = !showSearch;
                                  });
                                },
                                icon: const Icon(
                                  Icons.search_rounded,
                                  color: Color(0xFFE9D5FF),
                                  size: 21,
                                ),
                              ),
                              const Icon(
                                Icons.dark_mode_outlined,
                                color: Color(0xFFE9D5FF),
                                size: 21,
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      const Text(
                        'My Favorites',
                        style: TextStyle(
                          color: Color(0xFFF2E7FF),
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'You have ${favoriteMovies.length} movies saved to your collection.',
                        style: const TextStyle(
                          color: Color(0xFFB9A9D3),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (showSearch) ...[
                        const SizedBox(height: 16),
                        SearchMovieField(
                          controller: favoriteSearchController,
                          hintText: 'Search favorites...',
                          onChanged: (value) {
                            setState(() {});
                          },
                          onClear: () {
                            favoriteSearchController.clear();
                            setState(() {});
                          },
                        ),
                      ],
                      const SizedBox(height: 18),
                      if (displayedFavorites.isEmpty)
                        const EmptyMovieResult()
                      else
                        GridView.builder(
                          itemCount: displayedFavorites.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 16,
                            childAspectRatio: 0.68,
                          ),
                          itemBuilder: (context, index) {
                            final movie = displayedFavorites[index];

                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        MovieDetailPage(movie: movie),
                                  ),
                                );
                              },
                              child: FavoriteMovieCard(movie: movie),
                            );
                          },
                        ),
                      const SizedBox(height: 36),
                    ],
                  ),
                ),
              ),
              const FavoriteBottomNavigation(),
            ],
          ),
        ),
      ),
    );
  }
}

class FavoriteMovieCard extends StatelessWidget {
  final MovieData movie;

  const FavoriteMovieCard({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return MoviePosterStyleCard(
      movie: movie,
      topIcon: Icons.favorite_rounded,
    );
  }
}

// =======================
// WISHLIST PAGE
// =======================

class WishlistPage extends StatefulWidget {
  final MovieData? movie;

  const WishlistPage({
    super.key,
    this.movie,
  });

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  final TextEditingController wishlistSearchController =
      TextEditingController();

  late final List<MovieData> wishlistMovies;

  @override
  void initState() {
    super.initState();

    wishlistMovies = [
      if (widget.movie != null) widget.movie!,
      const MovieData(
        title: 'Golden Era Chronicles',
        rating: '4.6',
        year: '2024',
        genre: 'Drama',
        imageUrl:
            'https://images.unsplash.com/photo-1518676590629-3dcbd9c5a5c9?auto=format&fit=crop&w=600&q=80',
      ),
      const MovieData(
        title: 'The Nebula Paradox',
        rating: '8.9',
        year: '2024',
        genre: 'Sci-Fi',
        imageUrl:
            'https://images.unsplash.com/photo-1519608487953-e999c86e7455?auto=format&fit=crop&w=600&q=80',
      ),
      const MovieData(
        title: 'Dream Walker',
        rating: '4.4',
        year: '2023',
        genre: 'Fantasy',
        imageUrl:
            'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?auto=format&fit=crop&w=600&q=80',
      ),
    ];
  }

  List<MovieData> get filteredWishlist {
    final keyword = wishlistSearchController.text.toLowerCase().trim();

    if (keyword.isEmpty) {
      return wishlistMovies;
    }

    return wishlistMovies.where((movie) {
      return movie.title.toLowerCase().contains(keyword);
    }).toList();
  }

  @override
  void dispose() {
    wishlistSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayedWishlist = filteredWishlist;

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
              Color(0xFF080727),
              Color(0xFF120D38),
              Color(0xFF09082B),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const FlickViewHeaderLogo(),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon: const Icon(
                                  Icons.arrow_back_rounded,
                                  color: Color(0xFFE9D5FF),
                                  size: 22,
                                ),
                              ),
                              const Icon(
                                Icons.dark_mode_outlined,
                                color: Color(0xFFE9D5FF),
                                size: 21,
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      const Text(
                        'My Wishlist',
                        style: TextStyle(
                          color: Color(0xFFF2E7FF),
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'You have ${wishlistMovies.length} movies added to watchlist.',
                        style: const TextStyle(
                          color: Color(0xFFB9A9D3),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 18),
                      SearchMovieField(
                        controller: wishlistSearchController,
                        hintText: 'Search wishlist...',
                        onChanged: (value) {
                          setState(() {});
                        },
                        onClear: () {
                          wishlistSearchController.clear();
                          setState(() {});
                        },
                      ),
                      const SizedBox(height: 20),
                      if (displayedWishlist.isEmpty)
                        const EmptyMovieResult()
                      else
                        GridView.builder(
                          itemCount: displayedWishlist.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 16,
                            childAspectRatio: 0.66,
                          ),
                          itemBuilder: (context, index) {
                            final movie = displayedWishlist[index];

                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        MovieDetailPage(movie: movie),
                                  ),
                                );
                              },
                              child: MoviePosterStyleCard(
                                movie: movie,
                                topIcon: Icons.bookmark_rounded,
                              ),
                            );
                          },
                        ),
                      const SizedBox(height: 36),
                    ],
                  ),
                ),
              ),
              const WishlistBottomNavigation(),
            ],
          ),
        ),
      ),
    );
  }
}

class MoviePosterStyleCard extends StatelessWidget {
  final MovieData movie;
  final IconData topIcon;

  const MoviePosterStyleCard({
    super.key,
    required this.movie,
    required this.topIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF171548),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFF332763),
          width: 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              movie.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF20154D),
                        Color(0xFF0E0B2E),
                      ],
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.movie_creation_outlined,
                      color: Color(0xFFE6B5FF),
                      size: 38,
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.20),
                    const Color(0xFF0B092D).withOpacity(0.92),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 9,
            right: 9,
            child: Container(
              width: 31,
              height: 31,
              decoration: BoxDecoration(
                color: const Color(0xFF211B45).withOpacity(0.92),
                shape: BoxShape.circle,
              ),
              child: Icon(
                topIcon,
                color: const Color(0xFFEBA7FF),
                size: 18,
              ),
            ),
          ),
          Positioned(
            left: 10,
            right: 10,
            bottom: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.genre.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFEBA7FF),
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  movie.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFF2E7FF),
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: Color(0xFFFFD54F),
                      size: 13,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      movie.rating,
                      style: const TextStyle(
                        color: Color(0xFFDCD3F2),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =======================
// BOTTOM NAVIGATION
// =======================

class HomeBottomNavigation extends StatelessWidget {
  const HomeBottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      decoration: const BoxDecoration(
        color: Color(0xFF11103A),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BottomNavButton(
            icon: Icons.home_outlined,
            isActive: true,
            onTap: () {},
          ),
          BottomNavButton(
            icon: Icons.favorite_border_rounded,
            isActive: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritePage(),
                ),
              );
            },
          ),
          BottomNavButton(
            icon: Icons.person_outline_rounded,
            isActive: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfilePage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class FavoriteBottomNavigation extends StatelessWidget {
  const FavoriteBottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      decoration: const BoxDecoration(
        color: Color(0xFF11103A),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BottomNavButton(
            icon: Icons.home_outlined,
            isActive: false,
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const HomePage(),
                ),
              );
            },
          ),
          BottomNavButton(
            icon: Icons.favorite_rounded,
            isActive: true,
            onTap: () {},
          ),
          BottomNavButton(
            icon: Icons.person_outline_rounded,
            isActive: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfilePage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class WishlistBottomNavigation extends StatelessWidget {
  const WishlistBottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      decoration: const BoxDecoration(
        color: Color(0xFF11103A),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BottomNavButton(
            icon: Icons.home_outlined,
            isActive: false,
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const HomePage(),
                ),
                (route) => false,
              );
            },
          ),
          BottomNavButton(
            icon: Icons.bookmark_rounded,
            isActive: true,
            onTap: () {},
          ),
          BottomNavButton(
            icon: Icons.person_outline_rounded,
            isActive: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfilePage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class DetailBottomNavigation extends StatelessWidget {
  final VoidCallback onHomeTap;

  const DetailBottomNavigation({
    super.key,
    required this.onHomeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      decoration: const BoxDecoration(
        color: Color(0xFF11103A),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(12),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BottomNavButton(
            icon: Icons.home_outlined,
            isActive: false,
            onTap: onHomeTap,
          ),
          BottomNavButton(
            icon: Icons.favorite_border_rounded,
            isActive: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritePage(),
                ),
              );
            },
          ),
          BottomNavButton(
            icon: Icons.person_outline_rounded,
            isActive: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfilePage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class BottomNavButton extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const BottomNavButton({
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
        color: isActive ? const Color(0xFFF0A7FF) : const Color(0xFFB7A9CE),
        size: 23,
      ),
    );
  }
}

// =======================
// MODEL
// =======================

class MovieData {
  final String title;
  final String rating;
  final String year;
  final String imageUrl;
  final String genre;
  final String description;
  final String director;
  final String runtime;
  final String language;
  final String maturity;

  const MovieData({
    required this.title,
    required this.rating,
    required this.year,
    required this.imageUrl,
    this.genre = 'Sci-Fi',
    this.description =
        'In a future where light itself can be synthesized, a renegade physicist discovers a dark energy rift threatening to consume reality. As the boundaries of time and space begin to blur, a diverse crew must navigate the nebula paradox before time as we know it ceases to exist.',
    this.director = 'Eliena Varkas',
    this.runtime = '2h 45m',
    this.language = 'English (7.1)',
    this.maturity = 'PG-13',
  });
}
