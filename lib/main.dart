
import 'package:blog_post_app/core/service/routes/app_routes.dart';
import 'package:blog_post_app/features/presentation/provider/blog_provider.dart';
import 'package:blog_post_app/features/presentation/screens/user/update_password_screen.dart';
import 'package:blog_post_app/features/presentation/screens/user/update_profile_screen.dart';
import 'package:blog_post_app/features/presentation/screens/user/user_profile_screen.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
void main() {
  runApp ( DevicePreview(
    enabled: !kReleaseMode,
    builder: (context) => MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_ , child) {

    return  MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=> BlogProvider())
      ],
      child: MaterialApp.router(
      
        
         routerConfig: router,
      
        debugShowCheckedModeBanner: false,
        
        
        theme: ThemeData(
          brightness: Brightness.dark,
          primaryColor: Color(0xff292E38)
        ),
        darkTheme: ThemeData(
            brightness: Brightness.dark,
            primaryColor: Color(0xff292E38)
            ),
        // ignore: deprecated_member_use
        useInheritedMediaQuery: true,
        builder: DevicePreview.appBuilder,
        ),
    );
  }
  );
}
}