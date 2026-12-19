import 'package:flutter/material.dart';
import 'package:forgottenlandapp_designsystem/designsystem.dart';

/// Portfolio built from the actual design-system widgets and tokens —
/// nothing here is recreated in another technology. Layout containers
/// (cards, grids, rows) are portfolio scaffolding only; every component
/// shown is the real DS widget, rendered by appTheme().
void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  Brightness _brightness = Brightness.dark;
  String _segment = 'All';
  String _world = 'All worlds';
  final TextEditingController _search = TextEditingController();

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Forgotten Land — Design System',
        theme: appTheme(_brightness),
        home: Scaffold(
          appBar: AppBar(
            title: const Text('Forgotten Land · Design System',
                style: TextStyle(color: AppColors.black87, fontSize: AppTypography.title)),
            actions: <Widget>[
              SizedBox(
                width: 180,
                child: AppSegmentedControl<Brightness>(
                  segments: const <AppSegment<Brightness>>[
                    AppSegment<Brightness>(value: Brightness.light, label: 'Light'),
                    AppSegment<Brightness>(value: Brightness.dark, label: 'Dark'),
                  ],
                  selected: _brightness,
                  onChanged: (Brightness? v) => setState(() => _brightness = v!),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
            ],
          ),
          body: Builder(
            builder: (BuildContext context) => SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: AppBreakpoints.wide),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('One system, two themes.',
                          style: TextStyle(fontSize: AppTypography.heading, color: context.colors.textPrimary)),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                          'Every component below is the real DS widget, not a recreation. '
                          'Buttons, text field, dropdown and segmented control share AppSize.control = 48.',
                          style: TextStyle(color: context.colors.textSecondary)),
                      _section(context, 'AppColors', _colors(context)),
                      _section(context, 'AppThemeTokens (surfaces)', _surfaces(context)),
                      _section(context, 'AppTypography', _typography(context)),
                      _section(context, 'Tokens', _tokens(context)),
                      _section(context, 'Components', _components(context)),
                      _section(context, 'EventStyle', _events(context)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );

  Widget _section(BuildContext context, String title, Widget child) => Padding(
        padding: const EdgeInsets.only(top: AppSpacing.xxxl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SectionHeader(title),
            const SizedBox(height: AppSpacing.md),
            child,
          ],
        ),
      );

  Widget _card(BuildContext context, String title, Widget child) => Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: context.colors.bgPaper,
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(title, style: TextStyle(fontSize: AppTypography.subtitle, color: context.colors.textPrimary)),
            const SizedBox(height: AppSpacing.md),
            child,
          ],
        ),
      );

  Widget _grid(List<Widget> children) => Wrap(
        spacing: AppSpacing.md,
        runSpacing: AppSpacing.md,
        children: children
            .map((Widget c) => SizedBox(width: 300, child: c))
            .toList(),
      );

  Widget _swatch(BuildContext context, String name, Color color) => _card(
        context,
        name,
        Container(
          height: 56,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(AppRadius.row)),
        ),
      );

  Widget _colors(BuildContext context) => _grid(<Widget>[
        _swatch(context, 'primary', AppColors.primary),
        _swatch(context, 'blue', AppColors.blue),
        _swatch(context, 'green', AppColors.green),
        _swatch(context, 'red', AppColors.red),
        _swatch(context, 'yellow', AppColors.yellow),
        _swatch(context, 'lightBlue', AppColors.lightBlue),
        _swatch(context, 'orange', AppColors.orange),
        _swatch(context, 'white', AppColors.white),
        _swatch(context, 'black', AppColors.black),
        _swatch(context, 'black87', AppColors.black87),
      ]);

  Widget _surfaces(BuildContext context) => _grid(<Widget>[
        _swatch(context, 'bgDefault', context.colors.bgDefault),
        _swatch(context, 'bgPaper', context.colors.bgPaper),
        _swatch(context, 'bgHover', context.colors.bgHover),
        _swatch(context, 'textPrimary', context.colors.textPrimary),
        _swatch(context, 'textSecondary', context.colors.textSecondary),
      ]);

  Widget _typography(BuildContext context) => _card(
        context,
        'MartianMono',
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            for (final (String, double) t in <(String, double)>[
              ('small', AppTypography.small),
              ('body', AppTypography.body),
              ('bodyLarge', AppTypography.bodyLarge),
              ('subtitle', AppTypography.subtitle),
              ('title', AppTypography.title),
              ('heading', AppTypography.heading),
            ])
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                child: Text('Rookgaard ${t.$1} · ${t.$2.toInt()}',
                    style: TextStyle(fontSize: t.$2, color: context.colors.textPrimary)),
              ),
          ],
        ),
      );

  Widget _tokens(BuildContext context) => _grid(<Widget>[
        _card(context, 'AppSpacing',
            Text('xxs 2 · xs 4 · sm 8 · md 12 · lg 16 · xl 20 · xxl 24 · xxxl 32\nlegacy3 4 · legacy5 6 · legacy6 8 · legacy10 12',
                style: TextStyle(color: context.colors.textSecondary))),
        _card(context, 'AppRadius',
            Text('card ${AppRadius.card.toInt()} · panel ${AppRadius.panel.toInt()} · row ${AppRadius.row.toInt()} · pill ${AppRadius.pill.toInt()}',
                style: TextStyle(color: context.colors.textSecondary))),
        _card(context, 'AppBreakpoints',
            Text('narrow ${AppBreakpoints.narrow.toInt()} · menu ${AppBreakpoints.menu.toInt()} · sidebar ${AppBreakpoints.sidebar.toInt()} · wide ${AppBreakpoints.wide.toInt()}',
                style: TextStyle(color: context.colors.textSecondary))),
        _card(
            context,
            'AppIconSize · AppSize',
            Row(children: <Widget>[
              Icon(Icons.star, size: AppIconSize.md, color: AppColors.primary),
              const SizedBox(width: AppSpacing.md),
              Icon(Icons.star, size: AppIconSize.lg, color: AppColors.primary),
              const SizedBox(width: AppSpacing.md),
              Text('md 16 · lg 18 · control ${AppSize.control.toInt()}',
                  style: TextStyle(color: context.colors.textSecondary)),
            ])),
      ]);

  Widget _components(BuildContext context) => _grid(<Widget>[
        _card(context, 'PrimaryButton',
            PrimaryButton(text: 'Search', onTap: () {})),
        _card(context, 'SecondaryButton',
            SecondaryButton(text: 'Clear', onTap: () {})),
        _card(context, 'CustomTextField',
            CustomTextField(label: 'Search', controller: _search)),
        _card(
            context,
            'CustomDropdown',
            CustomDropdown<String>(
              labelText: 'World',
              itemList: const <String>['All worlds', 'Antica', 'Refugia'],
              selectedItem: _world,
              onChanged: (String? v) => setState(() => _world = v ?? _world),
            )),
        _card(
            context,
            'AppSegmentedControl',
            AppSegmentedControl<String>(
              segments: const <AppSegment<String>>[
                AppSegment<String>(value: 'All', label: 'All'),
                AppSegment<String>(value: 'Normal', label: 'Normal'),
                AppSegment<String>(value: 'Bosses', label: 'Bosses'),
                AppSegment<String>(value: 'Quest', label: 'Quest'),
              ],
              selected: _segment,
              onChanged: (String? v) => setState(() => _segment = v ?? _segment),
            )),
        _card(
            context,
            'SectionHeader · LiveDot',
            const SectionHeader('Online now', trailing: LiveDot())),
        _card(
            context,
            'LoadingIndicator · ShimmerLoading',
            Shimmer(
              child: Row(children: <Widget>[
                const SizedBox(width: 24, height: 24, child: LoadingIndicator()),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: ShimmerLoading(
                    isLoading: true,
                    child: Container(height: 12, color: context.colors.bgHover),
                  ),
                ),
              ]),
            )),
        _card(context, 'EmptyState', const EmptyState(message: 'No results found')),
        _card(
            context,
            'ClickableContainer',
            ClickableContainer(
              onTap: () {},
              height: AppSize.control,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              alignment: Alignment.centerLeft,
              color: context.colors.bgDefault,
              hoverColor: context.colors.bgHover,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(AppRadius.panel)),
              child: Text('Highscores ›', style: TextStyle(color: context.colors.textPrimary)),
            )),
        _card(context, 'BetterText',
            const BetterText('<b>John Doe<b> reached <primary>level 40<primary>')),
        _card(context, 'ErrorBuilder',
            ErrorBuilder('Something went wrong', onTapReload: () {})),
      ]);

  Widget _events(BuildContext context) => _card(
        context,
        'John Doe',
        Column(
          children: <Widget>[
            _eventRow(context, 'advancement', '+1 level'),
            _eventRow(context, 'regression', '-1 level'),
            _eventRow(context, 'death', 'Death'),
          ],
        ),
      );

  Widget _eventRow(BuildContext context, String type, String value) {
    final EventStyle style = EventStyle.of(type);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: <Widget>[
          Icon(style.icon, size: AppIconSize.lg, color: style.color),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              type == 'death' ? 'John Doe · Died at Level 39 by minotaur.' : 'John Doe · Antica · Today',
              style: TextStyle(color: context.colors.textPrimary),
            ),
          ),
          Text(value, style: TextStyle(color: style.color, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
