import 'package:destinos_app/data/dao/places_dao.dart';
import 'package:destinos_app/ui/feat/places_list/place_card.dart';
import 'package:destinos_app/ui/feat/places_list/places_list_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PlacesList extends StatefulWidget {
  const PlacesList({super.key});

  @override
  State<PlacesList> createState() => _PlacesListState();
}

class _PlacesListState extends State<PlacesList> {
  final FocusNode _searchFocusNode = FocusNode();
  
  bool _isSearching = false;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PlacesListModel(context.read<PlacesDao>()),
      child: Builder(
        builder: (context) {
          return Scaffold(
            body: CustomScrollView(
              slivers: [
                _buildAppBar(context),

                SliverToBoxAdapter(child: SizedBox(height: 10)),

                _buildCategoryList(context),

                SliverToBoxAdapter(child: SizedBox(height: 10)),

                _buildPlacesList(context),
              ],
            ),
          );
        },
      ),
    );
  }

  SliverAppBar _buildAppBar(BuildContext context) {
    return SliverAppBar(
      title: _isSearching
          ? TextField(
              controller: context.read<PlacesListModel>().searchController,
              focusNode: _searchFocusNode,
              decoration: InputDecoration(
                hintText: 'Buscar',
                border: InputBorder.none,
              ),
              onChanged: (value) {
                context.read<PlacesListModel>().searchPlaces(value);
              },
            )
          : Text('Destinos App'),
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      floating: true,
      pinned: true,
      actions: [
        IconButton(
          icon: Icon(_isSearching ? Icons.close : Icons.search),
          onPressed: () {
            setState(() {
              _isSearching = !_isSearching;

              if (_isSearching) {
                _searchFocusNode.requestFocus();
              } else {
                _searchFocusNode.unfocus();
                context.read<PlacesListModel>().getAllPlaces();
              }
            });
          },
        ),
      ],
    );
  }

  Selector<PlacesListModel, LoadState> _buildPlacesList(BuildContext context) {
    return Selector<PlacesListModel, LoadState>(
      selector: (context, model) => model.loadState,
      builder: (context, loadState, child) {
        if (loadState == LoadState.loading) {
          return const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (loadState == LoadState.error) {
          return const SliverFillRemaining(
            child: Center(child: Text('Error al cargar los destinos')),
          );
        }

        if (context.read<PlacesListModel>().places.isEmpty) {
          return const SliverFillRemaining(
            child: Center(child: Text('No hay destinos')),
          );
        }

        return SliverPadding(
          padding: const .symmetric(horizontal: 10),
          sliver: SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: 0.75,
              crossAxisCount: 2,
              mainAxisSpacing: 5,
              crossAxisSpacing: 5,
            ),
            itemCount: context.read<PlacesListModel>().places.length,
            itemBuilder: (context, index) {
              return PlaceCard(
                place: context.read<PlacesListModel>().places[index],
              );
            },
          ),
        );
      },
    );
  }

  Selector<PlacesListModel, LoadState> _buildCategoryList(
    BuildContext context,
  ) {
    return Selector<PlacesListModel, LoadState>(
      selector: (context, model) => model.categoriesLoadState,
      builder: (context, loadState, child) {
        if (loadState == LoadState.loading) {
          return const SliverToBoxAdapter(
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (loadState == LoadState.error) {
          return const SliverToBoxAdapter(
            child: Center(child: Text('Error al cargar las categorías')),
          );
        }

        return SliverToBoxAdapter(
          child: SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const .symmetric(horizontal: 10),
              itemCount: context.read<PlacesListModel>().categories.length,
              itemBuilder: (context, index) {
                final category =
                    context.read<PlacesListModel>().categories[index];

                return Padding(
                  padding: const .symmetric(horizontal: 5),
                  child: Selector<PlacesListModel, String?>(
                    selector: (context, model) => model.selectedCategory,
                    shouldRebuild: (previous, next) => category == next || category == previous,
                    builder: (context, selectedCategory, child) {
                      return ChoiceChip(
                        label: Text(category),
                        selected: selectedCategory == category,
                        onSelected: (value) {
                          if (value) {
                            context
                                .read<PlacesListModel>()
                                .filterByCategory(category);
                          } else {
                            context.read<PlacesListModel>().clearCategoryFilter();
                          }
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _searchFocusNode.dispose();
    super.dispose();
  }
}
