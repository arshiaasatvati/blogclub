import 'package:blogclub/article.dart';
import 'package:blogclub/carousel/carousel_slider.dart';
import 'package:blogclub/data.dart';
import 'package:blogclub/gen/assets.gen.dart';
import 'package:blogclub/gen/fonts.gen.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = TextTheme.of(context);
    final stories = AppDatabase.stories;
    final categories = AppDatabase.categories;
    final posts = AppDatabase.posts;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(32, 16, 32, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Hi, jonathan!', style: textTheme.titleLarge),
                    Assets.images.icons.notification.image(
                      width: 32,
                      height: 32,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(32, 0, 0, 16),
                child: Text(
                  'Explore Today\'s',
                  style: textTheme.headlineMedium,
                ),
              ),
              _StoryList(stories: stories, textTheme: textTheme),
              SizedBox(height: 16),
              _CategoryList(categories: categories, textTheme: textTheme),
              Padding(
                padding: const EdgeInsets.only(left: 32, right: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Latest News', style: textTheme.headlineLarge),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'More',
                        style: TextStyle(color: Color(0xff376AED)),
                      ),
                    ),
                  ],
                ),
              ),
              _PostList(posts: posts, textTheme: textTheme),
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryList extends StatelessWidget {
  const _CategoryList({required this.categories, required this.textTheme});

  final List<Category> categories;
  final TextTheme textTheme;
  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemCount: categories.length,
      itemBuilder: (context, index, realIndex) {
        return _Category(
          category: categories[realIndex],
          textTheme: textTheme,
          left: realIndex == 0 ? 32 : 8,
          right: realIndex == categories.length - 1 ? 32 : 8,
        );
      },
      options: CarouselOptions(
        scrollPhysics: BouncingScrollPhysics(),
        padEnds: false,
        aspectRatio: 1.2,
        viewportFraction: .8,
        disableCenter: true,
        initialPage: 0,
        scrollDirection: Axis.horizontal,
        enableInfiniteScroll: false,
        enlargeCenterPage: true,
        enlargeStrategy: CenterPageEnlargeStrategy.height,
      ),
    );
  }
}

class _Category extends StatelessWidget {
  final Category category;
  final double left;
  final double right;
  final TextTheme textTheme;
  const _Category({
    required this.category,
    required this.textTheme,
    required this.left,
    required this.right,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(left, 0, right, 0),
      child: Stack(
        children: [
          Positioned.fill(
            top: 100,
            left: 64,
            right: 64,
            bottom: 20,
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(blurRadius: 17, color: Color(0xaa0D253C)),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              margin: EdgeInsets.fromLTRB(0, 0, 0, 16),
              foregroundDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,

                  colors: [Color(0xff0D253C), Colors.transparent],
                ),
              ),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(32),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: Image.asset(
                  'assets/images/posts/large/${category.imageFileName}',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 48,
            left: 42,
            child: Text(
              category.title,
              style: textTheme.headlineLarge!.apply(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class _StoryList extends StatelessWidget {
  const _StoryList({required this.stories, required this.textTheme});

  final List<StoryData> stories;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: 100,
      child: ListView.builder(
        padding: EdgeInsets.fromLTRB(32, 0, 32, 0),
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: stories.length,
        itemBuilder: (context, index) {
          final story = stories[index];
          return _Story(story: story, textTheme: textTheme);
        },
      ),
    );
  }
}

class _Story extends StatelessWidget {
  const _Story({required this.story, required this.textTheme});

  final StoryData story;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(5, 2, 5, 2),
      child: Column(
        children: [
          Stack(
            children: [
              story.isViewed ? _viewedStory() : _useenStory(),
              Positioned(
                bottom: -4,
                right: -4,
                child: Image.asset(
                  'assets/images/icons/${story.iconFileName}',
                  width: 32,
                  height: 32,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(story.name, style: textTheme.bodyMedium),
        ],
      ),
    );
  }

  Widget _viewedStory() {
    return SizedBox(
      width: 68,
      height: 68,
      child: Container(
        margin: EdgeInsets.all(1),
        child: DottedBorder(
          options: RoundedRectDottedBorderOptions(
            strokeWidth: 2.5,
            dashPattern: [6, 3],
            radius: Radius.circular(24),
            color: Color(0xFF7B8BB2),
          ),

          child: Padding(
            padding: const EdgeInsets.all(3),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(21),
              child: _profileImage(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _useenStory() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          colors: [Color(0xFF376AED), Color(0xFF49B0E2), Color(0xFF9CECFB)],
        ),
      ),
      width: 68,
      height: 68,
      child: Container(
        margin: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: EdgeInsets.all(4),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: _profileImage(),
        ),
      ),
    );
  }

  Widget _profileImage() {
    return Image.asset('assets/images/stories/${story.imageFileName}');
  }
}

// ignore: must_be_immutable
class _PostList extends StatelessWidget {
  List<PostData> posts;
  TextTheme textTheme;
  _PostList({required this.posts, required this.textTheme});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemExtent: 149,
      physics: ClampingScrollPhysics(),
      shrinkWrap: true,
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return Post(post: post, textTheme: textTheme);
      },
    );
  }
}

class Post extends StatelessWidget {
  const Post({super.key, required this.post, required this.textTheme});

  final PostData post;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ArticleScreen()),
        );
      },
      child: Container(
        margin: EdgeInsets.fromLTRB(32, 8, 32, 8),
        height: 149,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: [BoxShadow(blurRadius: 16, color: Color(0x1a5282ff))],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                'assets/images/posts/small/${post.imageFileName}',
                width: 130,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.caption,
                      style: TextStyle(
                        color: Color(0xff376AED),
                        fontSize: 14,
                        fontFamily: FontFamily.avenir,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(post.title, style: textTheme.bodyMedium),
                    SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          CupertinoIcons.hand_thumbsup,
                          size: 16,
                          color: textTheme.bodyMedium!.color,
                        ),
                        SizedBox(width: 4),
                        Text(post.likes, style: textTheme.bodyMedium),
                        SizedBox(width: 16),
                        Icon(
                          CupertinoIcons.clock,
                          size: 16,
                          color: textTheme.bodyMedium!.color,
                        ),
                        SizedBox(width: 4),
                        Text(post.time, style: textTheme.bodyMedium),
                        Expanded(
                          child: Container(
                            alignment: Alignment.centerRight,
                            child: Icon(
                              post.isBookmarked
                                  ? CupertinoIcons.bookmark_fill
                                  : CupertinoIcons.bookmark,
                              size: 16,
                              color: Color(0xff376AED),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
