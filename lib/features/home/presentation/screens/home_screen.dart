import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:reckit_flutter_task/core/config/enums.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';
import 'package:reckit_flutter_task/core/theme/utils/app_colors.dart';
import 'package:reckit_flutter_task/core/theme/utils/typography.dart';
import 'package:reckit_flutter_task/core/utils/gen/assets.gen.dart';
import 'package:reckit_flutter_task/core/utils/riverpod_framework.dart';
import 'package:reckit_flutter_task/features/home/domain/entities/trip_entity.dart';
import 'package:reckit_flutter_task/features/home/presentation/providers/home_provider.dart';
import 'package:reckit_flutter_task/features/home/presentation/widgets/custom_mobile_app_bar.dart';
import 'package:reckit_flutter_task/features/home/presentation/widgets/custom_web_app_bar.dart';
import 'package:reckit_flutter_task/features/home/presentation/widgets/responsive_trips_grid_view.dart';
import 'package:reckit_flutter_task/widgets/buttons/custom_elevated_button.dart';
import 'package:reckit_flutter_task/widgets/state_renderer/error_state.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:skeletonizer/skeletonizer.dart';

final homeScaffoldKey = GlobalKey<ScaffoldState>();

class HomeScreen extends StatefulWidget {
  static const path = '/HomeRoute';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 🔹 Manage selected index using useState
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        key: homeScaffoldKey,
        backgroundColor: MyAppColors.background,
        extendBody: true,
        appBar: MediaQuery.sizeOf(context).width < 1023
            ? CustomMobileAppBar(
                userImage: Assets.png.userAvatar.path,
                appLogo: Assets.png.appLogo.path,
                onProfileTap: () {
                  // Show profile menu
                },
                primaryColor: MyAppColors.primary,
                backgroundColor: MyAppColors.background,
              )
            : CustomWebAppBar(
                userName: 'John Doe',
                userImage: Assets.png.userAvatar.path,
                appLogo: Assets.png.appLogo.path,
                navItems: const [
                  'Items',
                  'Pricing',
                  'Info',
                  'Tasks',
                  'Analytics',
                ],
                selectedIndex: selectedIndex,
                onNavItemSelected: (index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                onProfileTap: () {
                  // Show profile menu
                },
                primaryColor: MyAppColors.primary,
                backgroundColor: MyAppColors.background,
              ),
        body: const TripsView(), // 👈 Only one scrollable
        floatingActionButton:
            (ResponsiveBreakpoints.of(context).equals('SMALL_PHONE') ||
                ResponsiveBreakpoints.of(context).equals('MEDIUM_PHONE') ||
                ResponsiveBreakpoints.of(context).isMobile ||
                ResponsiveBreakpoints.of(context).isPhone)
            ? Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.paddingOf(context).bottom,
                ),
                child: CustomElevatedButton(
                  onPressed: () {},
                  buttonColor: MyAppColors.primary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: Sizes.s24,
                    vertical: Sizes.s16,
                  ),
                  constraints: const BoxConstraints(
                    maxWidth: 177,
                    maxHeight: 48,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.add,
                        color: MyAppColors.black,
                        size: Sizes.s16,
                      ),
                      const SizedBox(width: Sizes.s6),
                      Text(
                        'Add a New Item',
                        style: AppTextStyle.subHeadline.copyWith(
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : null,
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      ),
    );
  }
}

class TripsView extends HookConsumerWidget {
  const TripsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeNotifier = ref.read(homeProviderProvider.notifier);
    final tripsAsync = ref.watch(homeProviderProvider);

    useEffect(() {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        homeNotifier.getAllTrips();
      });
      return null;
    }, []);

    return tripsAsync.when(
      loading: () => const TripsLoadingBody(),
      error: (e, _) => Center(
        child: ErrorStateWidget(
          message: e.toString(),
          onTap: () => homeNotifier.getAllTrips(),
        ),
      ),
      data: (option) => option.match(() => const SizedBox(), (tripsProvider) {
        final tripsList = tripsProvider.data ?? [];
        return RefreshIndicator.adaptive(
          onRefresh: () async => homeNotifier.getAllTrips(),
          child: ResponsiveTripsGridView(tripsList: tripsList),
        );
      }),
    );
  }
}

class TripsLoadingBody extends StatelessWidget {
  const TripsLoadingBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: ResponsiveTripsGridView(
        tripsList: List.generate(
          10,
          (index) => const TripEntity(
            id: '1',
            status: TripStatus.proposalSent,
            title: 'Banff National Park Adventure',
            dates: TripDates(start: '16-01-2024', end: '20-01-2024'),
            participants: [
              Participant(
                name: 'Emily Clarke',
                avatarUrl: 'https://randomuser.me/photos/1.jpg',
              ),
              Participant(
                name: 'Emily Clarke',
                avatarUrl: 'https://randomuser.me/photos/1.jpg',
              ),
              Participant(
                name: 'Emily Clarke',
                avatarUrl: 'https://randomuser.me/photos/1.jpg',
              ),
              Participant(
                name: 'Emily Clarke',
                avatarUrl: 'https://randomuser.me/photos/1.jpg',
              ),
              Participant(
                name: 'Emily Clarke',
                avatarUrl: 'https://randomuser.me/photos/1.jpg',
              ),
            ],
            unfinishedTasks: 4,
            coverImage:
                'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80',
          ),
        ),
      ),
    );
  }
}
