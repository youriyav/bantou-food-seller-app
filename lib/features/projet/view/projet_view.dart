import 'package:flutter/material.dart';
import 'package:innov/core/constants/color.dart';
import 'package:innov/shared/components/project/project_detail_card.dart';
import 'package:go_router/go_router.dart';

class ProjectView extends StatelessWidget {
  const ProjectView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: primary,
        title: const Text(
          'Projects',
          style: TextStyle(color: Colors.white),
        ),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        iconTheme: const IconThemeData(
          color: Colors.white, // 🎨 drawer icon color
        ),
      ),
      body: Container(
        decoration: BoxDecoration(color: Colors.white38),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child:  ListView(
            children: [
              InkWell(
                onTap: (){
                  context.go('/projets/detail');
                },
                child: const ProjectDetailCard(
                  name: 'Residential Complex Adsdhsdh hdshdhs',
                  progress: 0.72,
                  constructions: 12,
                  tasks: 48,
                  reservesOpen: 6,
                  reservesClosed: 18,
                  status: 'En cours',
                  budget: '€1,250,000',
                  providers: 5,
                ),
              ),

              const ProjectDetailCard(
                name: 'Office Building B',
                progress: 0.95,
                constructions: 6,
                tasks: 32,
                reservesOpen: 1,
                reservesClosed: 21,
                status: 'Livré',
                budget: '€780,000',
                providers: 3,
              ),
            ],
          ),
        ),

      )
    );
  }
}


