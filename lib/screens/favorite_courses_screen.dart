/*import 'package:flutter/material.dart';
import '../utils/styles.dart';

class FavoriteCoursesScreen extends StatefulWidget {
  const FavoriteCoursesScreen({super.key});

  @override
  State<FavoriteCoursesScreen> createState() =>
      _FavoriteCoursesScreenState();
}

class _FavoriteCoursesScreenState extends State<FavoriteCoursesScreen> {
  String? selectedCourse;

  final Map<String, Map<String, String>> courseData = {
    "CS310": {
      "faculty": "FENS",
      "subtitle": "Mobile Application Development",
      "description":
          "The objective of this course is to provide students with the skills needed to build mobile applications.",
      "ects": "6",
      "coreq": "CS310 R",
      "prereq": "CS204",
      "instructor": "saima.gul@sabanciuniv.edu"
    },
    "CS404": {
      "faculty": "FENS",
      "subtitle": "Artificial Intelligence",
      "description":
          "This course introduces the basic concepts of artificial intelligence.",
      "ects": "6",
      "coreq": "-",
      "prereq": "CS300",
      "instructor": "ai.prof@sabanciuniv.edu"
    },
    "CS204": {
      "faculty": "FENS",
      "subtitle": "Advanced Programming",
      "description":
          "Advanced object-oriented programming techniques.",
      "ects": "6",
      "coreq": "CS204L",
      "prereq": "CS201",
      "instructor": "prog.prof@sabanciuniv.edu"
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 0) Navigator.pushReplacementNamed(context, '/home');
          if (index == 1) {}
          if (index == 2) Navigator.pushReplacementNamed(context, '/my_comments');
          if (index == 3) Navigator.pushReplacementNamed(context, '/profile');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border), label: 'Favorites'),
          BottomNavigationBarItem(
              icon: Icon(Icons.comment), label: 'Comment'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// TOP BAR
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.menu),
                  Text(
                    "ConSUlt",
                    style: AppTextStyles.title
                        .copyWith(color: AppColors.primary),
                  ),
                  const CircleAvatar(
                    radius: 18,
                    backgroundImage:
                        AssetImage('assets/images/profile.jpg'),
                    backgroundColor: Colors.transparent,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              /// FILTER
              Container(
                width: 110,
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Center(
                  child: Text("Filter", style: AppTextStyles.body),
                ),
              ),

              const SizedBox(height: 20),

              /// COURSE CARDS (YATAY KAYDIRILABİLİR)
              SizedBox(
                height: 130,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: courseData.keys.map((code) {
                    final c = courseData[code]!;
                    return Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: GestureDetector(
                        onTap: () =>
                            setState(() => selectedCourse = code),
                        child: Container(
                          width: 250,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(12),
                            border:
                                Border.all(color: AppColors.border),
                          ),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(c["faculty"]!,
                                  style: AppTextStyles.caption),
                              const SizedBox(height: 6),
                              Text(code,
                                  style: AppTextStyles.cardTitle),
                              const SizedBox(height: 6),
                              Text(c["subtitle"]!,
                                  style: AppTextStyles.body),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 16),

              /// DETAIL CARD
              if (selectedCourse != null)
                _buildDetailCard(selectedCourse!),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailCard(String code) {
    final c = courseData[code]!;

    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(code, style: AppTextStyles.cardTitle),
          const SizedBox(height: 12),
          Text(
            "Course Description",
            style: AppTextStyles.cardTitle.copyWith(fontSize: 14),
          ),
          const SizedBox(height: 6),
          Text(c["description"]!, style: AppTextStyles.body),

          const SizedBox(height: 16),

          _info("Instructor", c["instructor"]!),
          _info("ECTS", c["ects"]!),
          _info("Corequisites", c["coreq"]!),
          _info("Prerequisites", c["prereq"]!),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                ),
                onPressed: () {},
                child: const Text("See Comments"),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                ),
                onPressed: () {},
                child: const Text("Remove"),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _info(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.caption),
          Text(
            value,
            style:
                AppTextStyles.body.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}*/


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../utils/styles.dart';
import '../services/favorite_course_service.dart';

class FavoriteCoursesScreen extends StatefulWidget {
  const FavoriteCoursesScreen({super.key});

  @override
  State<FavoriteCoursesScreen> createState() =>
      _FavoriteCoursesScreenState();
}

class _FavoriteCoursesScreenState extends State<FavoriteCoursesScreen> {
  final FavoriteCourseService _favoriteService =
      FavoriteCourseService();

  String? selectedCourseId;
  Map<String, dynamic>? selectedCourseData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/home');
          }
          if (index == 1) {}
          if (index == 2) {
            Navigator.pushReplacementNamed(context, '/my_comments');
          }
          if (index == 3) {
            Navigator.pushReplacementNamed(context, '/profile');
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border), label: 'Favorites'),
          BottomNavigationBarItem(
              icon: Icon(Icons.comment), label: 'Comment'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// TOP BAR
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.menu),
                  Text(
                    "ConSUlt",
                    style: AppTextStyles.title
                        .copyWith(color: AppColors.primary),
                  ),
                  const CircleAvatar(
                    radius: 18,
                    backgroundImage:
                        AssetImage('assets/images/profile.jpg'),
                    backgroundColor: Colors.transparent,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// FAVORITE COURSES (REAL-TIME)
              SizedBox(
                height: 130,
                child: StreamBuilder<QuerySnapshot>(
                  stream: _favoriteService.favoritesStream(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(
                          child: CircularProgressIndicator());
                    }

                    if (!snapshot.hasData ||
                        snapshot.data!.docs.isEmpty) {
                      return const Center(
                        child: Text("No favorite courses"),
                      );
                    }

                    final favorites = snapshot.data!.docs;

                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: favorites.length,
                      itemBuilder: (context, index) {
                        final favoriteDoc = favorites[index];
                        final courseId = favoriteDoc['courseId'];

                        /// 🔥 FAVORI → COURSE JOIN (APP LAYER)
                        return StreamBuilder<DocumentSnapshot>(
                          stream: FirebaseFirestore.instance
                              .collection('courses')
                              .doc(courseId)
                              .snapshots(),
                          builder: (context, courseSnapshot) {
                            if (!courseSnapshot.hasData) {
                              return const SizedBox();
                            }

                            final courseData =
                                courseSnapshot.data!.data()
                                    as Map<String, dynamic>;

                            return Padding(
                              padding:
                                  const EdgeInsets.only(right: 16),
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedCourseId = courseId;
                                    selectedCourseData = courseData;
                                  });
                                },
                                child: Container(
                                  width: 250,
                                  padding:
                                      const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius:
                                        BorderRadius.circular(12),
                                    border: Border.all(
                                        color: AppColors.border),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        courseData['faculty'] ?? '',
                                        style:
                                            AppTextStyles.caption,
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        courseId,
                                        style:
                                            AppTextStyles.cardTitle,
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        courseData['courseName'] ??
                                            '',
                                        style:
                                            AppTextStyles.body,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

              /// DETAIL CARD
              if (selectedCourseData != null &&
                  selectedCourseId != null)
                _buildDetailCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailCard() {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            selectedCourseId!,
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(height: 12),

          Text(
            selectedCourseData!['description'] ?? '',
            style: AppTextStyles.body,
          ),

          const SizedBox(height: 16),

          _info("Instructor",
              selectedCourseData!['instructor'] ?? '-'),
          _info("ECTS", selectedCourseData!['ects'] ?? '-'),
          _info("Corequisites",
              selectedCourseData!['coreq'] ?? '-'),
          _info("Prerequisites",
              selectedCourseData!['prereq'] ?? '-'),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                ),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/course_comments',
                    arguments: selectedCourseId,
                  );
                },
                child: const Text("See Comments"),
              ),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                onPressed: () async {
                  await _favoriteService
                      .removeFromFavorites(selectedCourseId!);

                  setState(() {
                    selectedCourseId = null;
                    selectedCourseData = null;
                  });
                },
                child: const Text("Remove"),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _info(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.caption),
          Text(
            value,
            style: AppTextStyles.body
                .copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}


