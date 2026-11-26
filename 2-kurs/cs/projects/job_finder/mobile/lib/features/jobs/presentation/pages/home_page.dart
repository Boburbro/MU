import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../favorites/presentation/bloc/favorites_bloc.dart';
import '../bloc/jobs_bloc.dart';
import '../widgets/category_pills.dart';
import '../widgets/featured_carousel.dart';
import '../widgets/filter_sheet.dart';
import '../widgets/home_header.dart';
import '../widgets/job_card.dart';
import '../widgets/search_bar_row.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.extentAfter < 300) context.read<JobsBloc>().add(const JobsEvent.loadMore());
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _openFilters() async {
    final bloc = context.read<JobsBloc>();
    final result = await showJobFilterSheet(context, bloc.state.params);
    if (result == null) return;
    bloc.add(
      JobsEvent.filtersApplied(city: result.city, jobType: result.jobType, salaryMin: result.salaryMin),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<JobsBloc, JobsState>(
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: () async => context.read<JobsBloc>().add(const JobsEvent.refreshed()),
              child: CustomScrollView(
                controller: _scroll,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  const SliverToBoxAdapter(child: HomeHeader()),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  SliverToBoxAdapter(
                    child: SearchBarRow(
                      onChanged: (q) => context.read<JobsBloc>().add(JobsEvent.queryChanged(q)),
                      onFilterTap: _openFilters,
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 12)),
                  SliverToBoxAdapter(
                    child: CategoryPills(
                      categories: state.categories,
                      selectedId: state.params.categoryId,
                      onSelected: (id) => context.read<JobsBloc>().add(JobsEvent.categorySelected(id)),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  ..._content(context, state),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  List<Widget> _content(BuildContext context, JobsState state) {
    if (state.status == JobsStatus.loading && state.items.isEmpty) {
      return const [SliverFillRemaining(hasScrollBody: false, child: LoadingView())];
    }
    if (state.status == JobsStatus.failure && state.items.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: ErrorView(
            message: state.error ?? 'Xatolik',
            onRetry: () => context.read<JobsBloc>().add(const JobsEvent.refreshed()),
          ),
        ),
      ];
    }
    if (state.items.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: EmptyView(
            message: 'Hech narsa topilmadi',
            actionLabel: state.params.hasFilters ? 'Filtrlarni tozalash' : null,
            onAction: () {
              context.read<JobsBloc>()
                ..add(const JobsEvent.categorySelected(null))
                ..add(const JobsEvent.filtersApplied())
                ..add(const JobsEvent.queryChanged(''));
            },
          ),
        ),
      ];
    }

    final showFeatured = !state.params.hasFilters && state.items.length >= 3;
    final favorites = context.watch<FavoritesBloc>().state;
    return [
      if (showFeatured) ...[
        const _SectionTitle('Yangi vakansiyalar'),
        SliverToBoxAdapter(
          child: FeaturedCarousel(
            jobs: state.items.take(5).toList(),
            onTap: (job) => context.push('/job/${job.id}'),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 8)),
      ],
      const _SectionTitle('So\'nggi vakansiyalar'),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        sliver: SliverList.separated(
          itemCount: state.items.length + (state.loadingMore ? 1 : 0),
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, i) {
            if (i >= state.items.length) return const Padding(padding: EdgeInsets.all(16), child: LoadingView());
            final job = state.items[i];
            return JobCard(
              job: job,
              isFavorite: favorites.isFavorite(job.id),
              onTap: () => context.push('/job/${job.id}'),
              onToggleFavorite: () => context.read<FavoritesBloc>().add(FavoritesEvent.toggled(job)),
            );
          },
        ),
      ),
    ];
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);
  final String title;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
        child: Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
      ),
    );
  }
}
