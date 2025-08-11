import 'package:blogclub/data.dart';
import 'package:blogclub/gen/assets.gen.dart';
import 'package:blogclub/home.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData themeData = Theme.of(context);
    final List<PostData> posts = AppDatabase.posts;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              AppBar(
                // ignore: deprecated_member_use
                backgroundColor: themeData.colorScheme.background.withOpacity(
                  0,
                ),
                elevation: 0,
                title: Text('Profile'),
                actions: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.more_horiz_rounded),
                  ),
                  SizedBox(width: 16),
                ],
              ),
              Stack(
                children: [
                  Container(
                    margin: EdgeInsets.fromLTRB(32, 0, 32, 70),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: themeData.colorScheme.surface,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 20,
                          // ignore: deprecated_member_use
                          color: themeData.colorScheme.onBackground.withOpacity(
                            .1,
                          ),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(32, 32, 32, 24),
                          child: Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(32),
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    colors: [
                                      Color(0xFF376AED),
                                      Color(0xFF49B0E2),
                                      Color(0xFF9CECFB),
                                    ],
                                  ),
                                ),
                                width: 100,
                                height: 100,
                                child: Container(
                                  margin: const EdgeInsets.all(3),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  padding: EdgeInsets.all(4),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(24),
                                    child: Assets.images.stories.story1.image(),
                                  ),
                                ),
                              ),
                              SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '@emiliaa',
                                      style: themeData.textTheme.bodyMedium,
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      'Emilia Gervain',
                                      style: themeData.textTheme.headlineLarge,
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      'UX Designer',
                                      style: themeData.textTheme.headlineLarge!
                                          .copyWith(
                                            fontSize: 20,
                                            color:
                                                themeData.colorScheme.primary,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.fromLTRB(32, 0, 32, 64),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'About me',
                                style: themeData.textTheme.headlineLarge,
                              ),
                              SizedBox(height: 10),
                              Text(
                                'Emilia Gervain is a director of user experience design, with experience managing global teams',
                                style: themeData.textTheme.bodyMedium!.copyWith(
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 24,
                    right: 96,
                    left: 96,
                    child: Container(
                      height: 32,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 30,
                            color: themeData.colorScheme.onSurface.withOpacity(
                              .5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 32,
                    right: 64,
                    left: 64,
                    child: Container(
                      height: 80,
                      decoration: BoxDecoration(
                        color: themeData.colorScheme.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Color(0xff2151CD),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    '52',
                                    style: themeData.textTheme.headlineMedium!
                                        .apply(
                                          color:
                                              themeData.colorScheme.onPrimary,
                                        ),
                                  ),
                                  Text(
                                    'Post',
                                    style: themeData.textTheme.bodyMedium!
                                        .copyWith(
                                          color:
                                              themeData.colorScheme.onPrimary,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '250',
                                  style: themeData.textTheme.headlineMedium!
                                      .apply(
                                        color: themeData.colorScheme.onPrimary,
                                      ),
                                ),
                                Text(
                                  'Following',
                                  style: themeData.textTheme.bodyMedium!
                                      .copyWith(
                                        color: themeData.colorScheme.onPrimary,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '4.5K',
                                  style: themeData.textTheme.headlineMedium!
                                      .apply(
                                        color: themeData.colorScheme.onPrimary,
                                      ),
                                ),
                                Text(
                                  'Followers',
                                  style: themeData.textTheme.bodyMedium!
                                      .copyWith(
                                        color: themeData.colorScheme.onPrimary,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 20,
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(.15),
                    ),
                  ],
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                  color: themeData.colorScheme.surface,
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(32, 32, 32, 0),
                      child: Row(
                        children: [
                          Text(
                            'My Posts',
                            style: themeData.textTheme.headlineMedium,
                          ),
                          Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: Assets.images.icons.grid.svg(),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: Assets.images.icons.table.svg(),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    for (int i = 0; i < posts.length; i++)
                      Post(post: posts[i], textTheme: themeData.textTheme),

                    SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
