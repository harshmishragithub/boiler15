import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import '../../../search/presentation/pages/search_screen.dart';
import '../../../../injection_container.dart';
import '../../../search/presentation/bloc/search_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state is HomeError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          } else if (state is HomeDataPosted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Posted: ${state.data.title}')),
            );
          }
        },
        builder: (context, state) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (state is HomeLoading) const CircularProgressIndicator(),
                if (state is HomeDataFetched)
                  Text('Fetched ${state.data.length} items'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<HomeBloc>().add(FetchDataEvent());
                  },
                  child: const Text('Fetch Data'),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<HomeBloc>().add(const PostDataEvent('New Item'));
                  },
                  child: const Text('Post Data'),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider(
                          create: (_) => sl<SearchBloc>(),
                          child: const SearchScreen(),
                        ),
                      ),
                    );
                  },
                  child: const Text('Go to Search Page'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
