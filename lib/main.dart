import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'core/di/injector.dart';
import 'core/providers/theme_provider.dart';
import 'core/utils/app_theme.dart';
import 'core/providers/connectivity_provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'features/news/domain/use cases/get_top_headlines.dart';
import 'features/news/presentation/controller/news_provider.dart';
import 'features/news/presentation/controller/wishlist_provider.dart';
import 'features/news/presentation/screens/news_list_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await initDependencies();
  final wishlistBox = await Hive.openBox(WishlistProvider.boxName);
  runApp(MyApp(wishlistBox: wishlistBox));
}

class MyApp extends StatelessWidget {
  final Box wishlistBox;
  const MyApp({super.key, required this.wishlistBox});

  @override
  Widget build(BuildContext context) {
    final getTopHeadlines = sl<GetTopHeadlines>();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => NewsProvider(getTopHeadlines: getTopHeadlines),
        ),
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => WishlistProvider(wishlistBox),
        ),
        ChangeNotifierProvider(
          create: (_) => ConnectivityProvider(Connectivity()),
        ),
      ],
      child: Builder(
        builder: (context) => MaterialApp(
          title: 'News App',
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          debugShowCheckedModeBanner: false,
          themeMode: context.watch<ThemeProvider>().mode,
          home: const NewsListScreen(),
        ),
      ),
    );
  }
}
