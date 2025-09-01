import 'package:dating_app/Home/dating_details.dart';

import 'package:dating_app/start_app.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(routes: [
  GoRoute(path: "/",builder: (context,state)=> StartApp()),
  GoRoute(path: "/profileDetails",builder: (context,state)=> DatingDetails())
]);
