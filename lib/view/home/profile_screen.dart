//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../modal/user_modal.dart';
// import '../../view_modal/auth_view_model.dart';
//
// class ProfileView extends ConsumerWidget {
//   const ProfileView({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final authVM = ref.watch(authViewModelProvider);
//
//     // Reload current user when view opens
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       authVM.reloadCurrentUser();
//     });
//
//
//     if (authVM.isLoading) {
//       return const Scaffold(
//         body: Center(
//           child: CircularProgressIndicator(color: Colors.white),
//         ),
//       );
//     }
//
//     final user = authVM.currentUserModel;
//
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         title: const Text(
//           "Profile",
//           style: TextStyle(
//               color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout, color: Colors.white),
//             onPressed: () => _showSignOutDialog(context, ref),
//           ),
//         ],
//       ),
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: SafeArea(
//           child: user == null
//               ? const Center(
//               child: Text(
//                 "No user data available",
//                 style: TextStyle(color: Colors.white),
//               ))
//               : SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(
//                 horizontal: 16, vertical: 20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 _buildProfileCard(user),
//                 const SizedBox(height: 30),
//                 _buildStatsSection(user),
//                 const SizedBox(height: 30),
//                 _buildExtraDetails(user),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildProfileCard(UserModel user) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             Colors.white.withOpacity(0.15),
//             Colors.white.withOpacity(0.05)
//           ],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(28),
//         border: Border.all(color: Colors.white.withOpacity(0.25), width: 1.5),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.25),
//             blurRadius: 20,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           CircleAvatar(
//             radius: 55,
//             backgroundColor: Colors.white,
//             backgroundImage:
//             user.photoUrl != null ? NetworkImage(user.photoUrl!) : null,
//             child: user.photoUrl == null
//                 ? Text(
//               user.displayName[0].toUpperCase(),
//               style: const TextStyle(
//                   fontSize: 36,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.deepPurple),
//             )
//                 : null,
//           ),
//           const SizedBox(height: 16),
//           Text(
//             user.displayName,
//             style: const TextStyle(
//                 fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             user.email,
//             style: const TextStyle(fontSize: 14, color: Colors.white70),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildStatsSection(UserModel user) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         _buildStatCard('Wins', user.wins.toString(), Colors.greenAccent),
//         _buildStatCard('Losses', user.losses.toString(), Colors.redAccent),
//         _buildStatCard('Draws', user.draws.toString(), Colors.orangeAccent),
//       ],
//     );
//   }
//
//   Widget _buildStatCard(String title, String value, Color color) {
//     return Expanded(
//       child: Container(
//         margin: const EdgeInsets.symmetric(horizontal: 6),
//         padding: const EdgeInsets.symmetric(vertical: 20),
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(0.15),
//           borderRadius: BorderRadius.circular(18),
//           border: Border.all(color: Colors.white.withOpacity(0.2)),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.15),
//               blurRadius: 8,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           children: [
//             Text(
//               value,
//               style: TextStyle(
//                   color: color, fontSize: 22, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               title,
//               style: const TextStyle(color: Colors.white70, fontSize: 12),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildExtraDetails(UserModel user) {
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(24),
//         border: Border.all(color: Colors.white.withOpacity(0.2)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Account Details",
//             style: TextStyle(
//                 color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const Divider(color: Colors.white24, thickness: 1.2),
//           _buildDetailRow("User ID", user.id),
//           _buildDetailRow("Created At", _formatDate(user.createdAt)),
//           _buildDetailRow("Last Seen", _formatDate(user.lastSeen)),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildDetailRow(String title, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(title,
//               style: const TextStyle(color: Colors.white70, fontSize: 14)),
//           Text(value,
//               style: const TextStyle(
//                   color: Colors.white, fontWeight: FontWeight.w600)),
//         ],
//       ),
//     );
//   }
//
//   String _formatDate(DateTime dateTime) =>
//       "${dateTime.day}/${dateTime.month}/${dateTime.year}";
//
//   void _showSignOutDialog(BuildContext context, WidgetRef ref) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         backgroundColor: Colors.grey.shade900,
//         title: const Text('Sign Out', style: TextStyle(color: Colors.white)),
//         content: const Text('Are you sure you want to sign out?',
//             style: TextStyle(color: Colors.white70)),
//         actions: [
//           TextButton(
//               onPressed: () => Navigator.pop(context),
//               child:
//               const Text('Cancel', style: TextStyle(color: Colors.white))),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
//             onPressed: () {
//               ref.read(authViewModelProvider).handleSignOut();
//               Navigator.pop(context);
//             },
//             child: const Text(
//               'Sign Out',
//               style: TextStyle(
//                   color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//
//
//


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../modal/user_modal.dart';
import '../../view_modal/auth_view_model.dart';

class ProfileView extends ConsumerStatefulWidget {
  const ProfileView({super.key});

  @override
  ConsumerState<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends ConsumerState<ProfileView> {
  bool _hasLoadedUser = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authVM = ref.read(authViewModelProvider);
      if (!_hasLoadedUser && authVM.currentUserModel == null) {
        authVM.reloadCurrentUser();
        _hasLoadedUser = true; // mark as loaded
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final authVM = ref.watch(authViewModelProvider);

    if (authVM.isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFF6A11CB),
        body: Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      );
    }

    final user = authVM.currentUserModel;

    if (user == null) {
      return Scaffold(
        backgroundColor: const Color(0xFF6A11CB),
        body: Center(
          child: Text(
            authVM.errorMessage ?? "No user data available",
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Profile",
          style: TextStyle(
              color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () => _showSignOutDialog(context),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildProfileCard(user),
                const SizedBox(height: 30),
                _buildStatsSection(user),
                const SizedBox(height: 30),
                _buildExtraDetails(user),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard(UserModel user) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.15),
            Colors.white.withOpacity(0.05)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withOpacity(0.25), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 55,
            backgroundColor: Colors.white,
            backgroundImage:
            user.photoUrl != null ? NetworkImage(user.photoUrl!) : null,
            child: user.photoUrl == null
                ? Text(
              user.displayName.isNotEmpty
                  ? user.displayName[0].toUpperCase()
                  : "?",
              style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple),
            )
                : null,
          ),
          const SizedBox(height: 16),
          Text(
            user.displayName,
            style: const TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            user.email,
            style: const TextStyle(fontSize: 14, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(UserModel user) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatCard('Wins', user.wins.toString(), Colors.greenAccent),
        _buildStatCard('Losses', user.losses.toString(), Colors.redAccent),
        _buildStatCard('Draws', user.draws.toString(), Colors.orangeAccent),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                  color: color, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExtraDetails(UserModel user) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Account Details",
            style: TextStyle(
                color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Divider(color: Colors.white24, thickness: 1.2),
          _buildDetailRow("User ID", user.id),
          _buildDetailRow("Created At", _formatDate(user.createdAt)),
          _buildDetailRow("Last Seen", _formatDate(user.lastSeen)),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(color: Colors.white70, fontSize: 14)),
          Text(value,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  String _formatDate(DateTime dateTime) =>
      "${dateTime.day}/${dateTime.month}/${dateTime.year}";

  void _showSignOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey.shade900,
        title: const Text('Sign Out', style: TextStyle(color: Colors.white)),
        content: const Text('Are you sure you want to sign out?',
            style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.white))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              ref.read(authViewModelProvider).handleSignOut();
              Navigator.pop(context);
            },
            child: const Text(
              'Sign Out',
              style: TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
