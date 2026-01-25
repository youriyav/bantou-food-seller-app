import 'package:innov/core/constants/color.dart';
import 'package:innov/core/constants/constant_app.dart';
import 'package:innov/provider/auth.provider.dart';
import 'package:innov/shared/components/dashboard/menu_card.dart';
import 'package:innov/shared/components/project/project_card.dart';
import 'package:innov/shared/components/project/stat_card.dart';
import 'package:innov/shared/components/project/timeline_item.dart';
import 'package:innov/shared/models/user.model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../shared/components/space.dart';
import 'package:provider/provider.dart';



class DashboardView extends StatelessWidget {
  const   DashboardView({super.key});


  @override
  Widget build(BuildContext context) {
    final authProvider = context.read<AuthProvider>();
    final currentUser=authProvider.user;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      drawer: const AppDrawer(),
      appBar: AppBar(
        backgroundColor: primary,
        titleTextStyle: TextStyle(color: Colors.white),
        title: const Text("Vue d'ensemble"),
        elevation: 0,
        actions: [
          // Notification icon
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () {
              // TODO: Navigate to notifications page
            },
          ),

          // User profile avatar
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                // TODO: Navigate to profile page
              },
              child: const CircleAvatar(
                radius: 18,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.person,
                  color: primary,
                ),
              ),
            ),
          ),
        ],
        iconTheme: const IconThemeData(
          color: Colors.white, // 🎨 drawgetBody color
        ),
      ),

      body:getBody(currentUser),
    );
  }

  Widget? getBody(UserModel? currentUser) {
    //print("role : "+currentUser!.role);
    //print(currentUser.toJson());
    if(currentUser?.isAdmin !=null )
      {
        Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Stats
              Row(
                children: const [
                  Expanded(
                    child: StatCard(
                      title: "Gymnases",
                      value: "1",
                      icon: Icons.add_task_rounded,
                      color: Colors.blue,
                      assetSvgIcon: 'assets/icons/gym.svg',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      title: "Revenue",
                      value: "640 000 Fcfa",
                      icon: Icons.apartment,
                      color: Colors.cyan,
                      assetSvgIcon: 'assets/icons/revenue.svg',
                    ),
                  ),
                ],
              ),
              h(8),
              Row(
                children: const [
                  Expanded(
                    child: StatCard(
                      title: "Membres",
                      value: "22",
                      icon: Icons.warning,
                      color: Colors.orange,
                      assetSvgIcon: 'assets/icons/membres.svg',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      title: "Coachs",
                      value: "4",
                      icon: Icons.task_alt_outlined,
                      color: Colors.red,
                      assetSvgIcon: 'assets/icons/coach.svg',
                    ),
                  ),


                ],
              ),
              h(8),
              Row(
                children: const [
                  Expanded(
                    child: StatCard(
                      title: "Managers",
                      value: "2",
                      icon: Icons.apartment_sharp,
                      color: Colors.green,
                      assetSvgIcon: 'assets/icons/staff.svg',

                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      title: "Plans",
                      value: "3",
                      icon: Icons.supervised_user_circle_outlined,
                      color: Colors.green,
                      assetSvgIcon: 'assets/icons/subscription_plan.svg',
                    ),
                  ),

                ],
              ),

              h(10),
              Row(
                children: [
                  const Text(
                    "Activités récentes",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Expanded(child: InkWell(
                    child: Text.rich(TextSpan(
                        text: 'Voir plus ->',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            wordSpacing: 2,
                            color: Colors.blue)
                    ), textAlign: TextAlign.end,),
                  ))
                ],
              ),

              const SizedBox(height: 12),
              Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      TimelineItem(
                        title: "Nouvelle adhésion",
                        date: "28-12-2018 12:34 PM",
                        color: Colors.blue,
                        icon: Icons.currency_rupee,
                      ),
                      TimelineItem(
                        title: "Rechargement compte 25000 Fcfa",
                        date: "26-11-2018 08:47 PM",
                        color: Colors.green,
                        icon: Icons.confirmation_number_outlined,
                      ),
                      TimelineItem(
                        title: "Un membre a fait un paiement",
                        date: "24-11-2018 11:13 PM",
                        color: Colors.red,
                        icon: Icons.confirmation_number_outlined,
                      ),
                      TimelineItem(
                        title: "Astou Diop s'est connectée",
                        date: "31-12-2017 09:22 AM",
                        color: Colors.orange,
                        icon: Icons.login,
                        isLast: true, // No line after this
                      ),
                    ],
                  )

              ),
            ],
          ),
        );
      }
    return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Bonjour, Astou Diop",//${currentUser.firstName}
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Text("Que souhaitez-vous faire aujourd'hui ?", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85, // Adjust this to make cards taller/shorter
                children: [
                  MenuCard(
                    title: "Rechargement",
                    subtitle: "Créditer un compte",
                    icon: Icons.add_card,
                    color: Colors.blue,
                    onTap: () {},
                  ),
                  MenuCard(
                    title: "Ajouter Membre",
                    subtitle: "Nouveau profil",
                    icon: Icons.person_add_alt_1,
                    color: Colors.green,
                    onTap: () {},
                  ),
                  MenuCard(
                    title: "Payer séance",
                    subtitle: "Accès unique",
                    icon: Icons.payments_outlined,
                    color: Colors.orange,
                    onTap: () {},
                  ),
                  MenuCard(
                    title: "Paramètres",
                    subtitle: "Configuration",
                    icon: Icons.settings_suggest_outlined,
                    color: Colors.purple,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  }
}



class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void logout(BuildContext context) {
    context.go('/login'); // Navigate back to login
  }

  @override
  Widget build(BuildContext context) {
    // 1. Access the AuthProvider to get user data
    final auth = context.watch<AuthProvider>();
    final user = auth.user;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero, // Removes default top padding
        children: [
          // 2. Custom User Header
          Center(
            child: UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: primary),
              currentAccountPicture: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(100),
                ),
                padding: const EdgeInsets.all(8),
                // Use the same logo logic from login.dart
                child: Image.asset(
                  "assets/images/logo-bantou-food-clean.png",
                  fit: BoxFit.contain,
                ),
              ),
              // Display User Name
              accountName: Text(
                "${user?.firstName ?? ''} ${user?.lastName ?? 'Utilisateur'}",
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              // Display User Role
              accountEmail: Text(
                user?.role?.toUpperCase() ?? "Membre",
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 13,
                ),
              ),
            ),
          ),
                    // Navigation Items
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text('Dashboard'),
            onTap: () => context.pop(), // Close drawer if already on dashboard
          ),
          ListTile(
            leading: const Icon(Icons.folder),
            title: const Text('Gymnase'),
            onTap: () {
              context.pop(); // Close drawer
              context.go('/projets');
            },
          ),
          const ListTile(leading: Icon(Icons.check_circle), title: Text('Membres')),
          const ListTile(leading: Icon(Icons.people), title: Text('Personnels')),
          const ListTile(leading: Icon(Icons.settings), title: Text('Paramètres')),

          const Divider(), // Visual separator

          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Se déconnecter'),
            titleTextStyle: const TextStyle(color: Colors.red),
            iconColor: Colors.red,
            onTap: () => logout(context),
          ),
        ],
      ),
    );
  }
}

