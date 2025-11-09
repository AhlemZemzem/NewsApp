import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/home/bloc/cubit/home_cubit.dart';
import 'package:news_app/home/widget/Home_body.dart';
import 'package:news_app/home/widget/template_categories_title.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (contextB) => HomeCubit(
        context: context,
      ),
      child: Builder(builder: (context) {
        return Scaffold(
          appBar: AppBar(
            elevation: 5,
            backgroundColor: const Color.fromARGB(255, 51, 65, 72),
            title: Center(
              child: Column(
                children: [
                  Text(
                    'News App',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'US',
                    style: TextStyle(
                        fontSize: 18,
                        color: const Color.fromARGB(255, 165, 207, 229),
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: BottomAppBar(
            shape: CircularNotchedRectangle(),
            notchMargin: 20,
            color: const Color.fromARGB(255, 51, 65, 72),
            child: BlocBuilder<HomeCubit, HomeState>(
              buildWhen: (previous ,current) =>
              previous.selectedPage !=current.selectedPage,
            builder: (context, state) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    TemplateCategoriesTitle(
                      iconData: Icons.music_note_outlined,
                      title: 'Music',
                      isSelected: state.selectedPage == 0,
                      onTap: () => context.read<HomeCubit>().onTapTitlebottomBar(0),
                    ),
                    TemplateCategoriesTitle(
                        iconData: Icons.sports_basketball,
                        title: 'Sport',
                      isSelected: state.selectedPage == 1,
                        onTap: () => context.read<HomeCubit>().onTapTitlebottomBar(1),
),
                  ],
                );
              },
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          floatingActionButton: Container(
            height: 47,
            width: 47,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: Offset(0, 3),
                )
              ],
            ),
            child: FloatingActionButton(
              backgroundColor: const Color.fromARGB(255, 51, 65, 72),
              onPressed: () => context.read<HomeCubit>().onTapSearch(),
              child: Icon(Icons.search, color: Colors.white, size: 28),
            ),
            
          ),
          body: const HomeBody(),
        );
      }),
    );
  }
}
