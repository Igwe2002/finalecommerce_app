import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/app_user.dart';

// ---------------------------------------------------------------
// PROVIDER 6 : l'utilisateur (FutureProvider, simule un appel API
// pour montrer un état de chargement sur l'écran profil)
// ---------------------------------------------------------------
final userProvider = FutureProvider<AppUser>((ref) async {
  await Future.delayed(const Duration(milliseconds: 700));
  return AppUser(
    name: 'Jean Dupont',
    email: 'jean.dupont@email.com',
    memberSince: DateTime(2023, 3, 15),
    avatarLetter: 'J',
  );
});
