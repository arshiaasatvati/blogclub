import 'package:blogclub/article.dart';
import 'package:blogclub/gen/assets.gen.dart';
import 'package:blogclub/gen/fonts.gen.dart';
import 'package:blogclub/home.dart';
import 'package:blogclub/profile.dart';
import 'package:blogclub/search.dart';
import 'package:blogclub/splash.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final primaryTextColor = Color(0xff0D253C);
    final secondaryTextColor = Color(0xff2D4379);
    final primaryColor = Color(0xff376AED);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        snackBarTheme: SnackBarThemeData(
          backgroundColor: primaryColor,
          contentTextStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
        appBarTheme: AppBarTheme(
          titleSpacing: 32,
          color: Colors.white,
          foregroundColor: primaryTextColor,
        ),
        colorScheme: ColorScheme.light(
          primary: primaryColor,
          onPrimary: Colors.white,
          surface: Colors.white,
          onSurface: primaryTextColor,
          // ignore: deprecated_member_use
          background: Color(0xfffbfcff),
          // ignore: deprecated_member_use
          onBackground: primaryTextColor,
        ),
        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            textStyle: WidgetStatePropertyAll(
              TextStyle(
                fontFamily: FontFamily.avenir,
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ),
        ),

        textTheme: TextTheme(
          titleLarge: TextStyle(
            fontSize: 18,
            fontFamily: FontFamily.avenir,
            fontWeight: FontWeight.w200,
            color: secondaryTextColor,
          ),
          labelSmall: TextStyle(
            fontSize: 12,
            fontFamily: FontFamily.avenir,
            fontWeight: FontWeight.w700,
            color: Color(0xff7b8bb2),
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            fontFamily: FontFamily.avenir,
            color: primaryTextColor,
          ),
          headlineLarge: TextStyle(
            fontSize: 21,
            fontFamily: FontFamily.avenir,
            fontWeight: FontWeight.w700,
            color: primaryTextColor,
          ),

          headlineMedium: TextStyle(
            fontSize: 26,
            fontFamily: FontFamily.avenir,
            fontWeight: FontWeight.w700,
            color: primaryTextColor,
          ),
        ),
      ),
      home: Stack(
        alignment: Alignment.bottomCenter,
        children: [Positioned.fill(child: SplashScreen())],
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

int homeIndex = 0;
int articleIndex = 1;
int searchIndex = 2;
int menuIndex = 3;

class _MainScreenState extends State<MainScreen> {
  int selectedScreenIndex = homeIndex;

  List<int> _history = [];

  GlobalKey<NavigatorState> _homeKey = GlobalKey();
  GlobalKey<NavigatorState> _articleKey = GlobalKey();
  GlobalKey<NavigatorState> _searchKey = GlobalKey();
  GlobalKey<NavigatorState> _menuKey = GlobalKey();

  late final map = {
    homeIndex: _homeKey,
    articleIndex: _articleKey,
    searchIndex: _searchKey,
    menuIndex: _menuKey,
  };

  Future<bool> _onWillPop() async {
    final NavigatorState currentSelectedTabNavigatorState =
        map[selectedScreenIndex]!.currentState!;

    if (currentSelectedTabNavigatorState.canPop()) {
      currentSelectedTabNavigatorState.pop();
      return false;
    } else if (_history.isNotEmpty) {
      setState(() {
        selectedScreenIndex = _history.last;
        _history.removeLast();
      });
      return false;
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: _onWillPop,

      child: Scaffold(
        bottomNavigationBar: _BottomNavigation(
          selectedIndex: selectedScreenIndex,
          onTap: (int index) {
            setState(() {
              _history.remove(selectedScreenIndex);
              _history.add(selectedScreenIndex);
              selectedScreenIndex = index;
            });
          },
        ),
        body: IndexedStack(
          index: selectedScreenIndex,
          children: [
            _navigator(key: _homeKey, index: homeIndex, screen: HomeScreen()),
            _navigator(
              key: _articleKey,
              index: articleIndex,
              screen: ArticleScreen(),
            ),
            _navigator(
              key: _searchKey,
              index: searchIndex,
              screen: SearchScreen(),
            ),
            _navigator(
              key: _menuKey,
              index: menuIndex,
              screen: ProfileScreen(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navigator({
    required GlobalKey key,
    required int index,
    required Widget screen,
  }) {
    return key.currentState == null && selectedScreenIndex != index
        ? Container()
        : Navigator(
            key: key,
            onGenerateRoute: (settings) => MaterialPageRoute(
              builder: (context) => Offstage(
                offstage: selectedScreenIndex != index,
                child: screen,
              ),
            ),
          );
  }
}

class _BottomNavigation extends StatelessWidget {
  final Function(int index) onTap;
  final int selectedIndex;

  const _BottomNavigation({required this.onTap, required this.selectedIndex});
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = TextTheme.of(context);
    return SizedBox(
      height: 85,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 65,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 20,
                    // ignore: deprecated_member_use
                    color: Color(0xff9b8487).withOpacity(0.4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _BottomNavigationItem(
                    icon: CupertinoIcons.home,
                    title: 'Home',
                    isActive: selectedIndex == homeIndex,
                    onTap: () {
                      onTap(homeIndex);
                    },
                    textTheme: textTheme,
                  ),
                  _BottomNavigationItem(
                    icon: CupertinoIcons.book,

                    title: 'Articles',
                    isActive: selectedIndex == articleIndex,

                    onTap: () {
                      onTap(articleIndex);
                    },
                    textTheme: textTheme,
                  ),
                  Expanded(child: Container()),
                  _BottomNavigationItem(
                    icon: CupertinoIcons.search,

                    title: 'Search',
                    isActive: selectedIndex == searchIndex,

                    onTap: () {
                      onTap(searchIndex);
                    },
                    textTheme: textTheme,
                  ),
                  _BottomNavigationItem(
                    icon: CupertinoIcons.slider_horizontal_3,

                    title: 'Menu',
                    isActive: selectedIndex == menuIndex,

                    onTap: () {
                      onTap(menuIndex);
                    },
                    textTheme: textTheme,
                  ),
                ],
              ),
            ),
          ),
          Center(
            child: Container(
              alignment: Alignment.topCenter,
              width: 65,
              height: 85,

              child: Container(
                width: 65,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 4),
                  color: Color(0xff376AED),
                  borderRadius: BorderRadius.circular(32.5),
                ),
                child: Assets.images.icons.plus.image(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNavigationItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final TextTheme textTheme;
  final bool isActive;
  final Function() onTap;

  const _BottomNavigationItem({
    required this.title,
    required this.textTheme,
    required this.onTap,
    required this.isActive,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isActive
                  ? Theme.of(context).colorScheme.primary
                  : textTheme.bodyMedium!.color,
            ),
            SizedBox(height: 8),
            Text(
              title,
              style: textTheme.labelSmall!.apply(
                color: isActive ? Theme.of(context).colorScheme.primary : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
