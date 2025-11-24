import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:jollyapp/theme/color.dart';
import 'package:jollyapp/viewmodels/connectivity_viewmodel.dart';
import 'package:jollyapp/viewmodels/login_viewmodel.dart';
import 'package:jollyapp/viewmodels/podcast_list_viewmodel.dart';
import 'package:jollyapp/viewmodels/episode_viewmodel.dart';
import 'package:jollyapp/viewmodels/player_viewmodel.dart';
import 'package:jollyapp/viewmodels/newest_episodes_viewmodel.dart';
import 'package:jollyapp/widgets/connectivity_banner.dart';
import 'package:jollyapp/ui/onboarding/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light
      ),
    );

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ConnectivityViewModel()),
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => PodcastListViewModel()),
        ChangeNotifierProvider(create: (_) => EpisodeViewModel()),
        ChangeNotifierProvider(create: (_) => PlayerViewModel()),
        ChangeNotifierProvider(create: (_) => NewestEpisodesViewModel()),
      ],
      child: MaterialApp(
        title: 'Jolly Podcast',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
          useMaterial3: true,
          fontFamily: 'Nunito',
        ),
        builder: (context, child) {
          return ConnectivityBanner(child: child!);
        },
        home: const SplashScreen(),
      ),
    );
  }
}
