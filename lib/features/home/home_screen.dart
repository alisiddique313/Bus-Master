import 'package:flutter/material.dart';

import '../../core/theme/game_theme.dart';
import '../game/presentation/level_select_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 46,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _TopBar(),
                    const SizedBox(height: 28),
                    const _HeroArtwork(),
                    const SizedBox(height: 26),
                    Text(
                      'Ready for a ride?',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Sort the passengers. Fill the buses. Clear the station!',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: GameColors.muted, height: 1.45),
                    ),
                    const SizedBox(height: 25),
                    FilledButton(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const LevelSelectScreen(),
                        ),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: GameColors.coral,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(60),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 4,
                        shadowColor: GameColors.coral.withValues(alpha: 0.3),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.play_arrow_rounded, size: 29),
                          SizedBox(width: 8),
                          Text(
                            'PLAY NOW',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 13),
                    Row(
                      children: [
                        Expanded(
                          child: _MenuTile(
                            icon: Icons.map_rounded,
                            label: 'Adventure',
                            color: GameColors.lavender,
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const LevelSelectScreen(),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _MenuTile(
                            icon: Icons.emoji_events_rounded,
                            label: 'Rewards',
                            color: GameColors.yellow,
                            onTap: () => _showComingSoon(context),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    const Center(
                      child: Text(
                        'BUS MASTER  •  VERSION 1.0.0',
                        style: TextStyle(
                          color: GameColors.muted,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'The game is being built. Gameplay arrives in the next stage!',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: GameColors.yellow,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(
            Icons.directions_bus_rounded,
            color: GameColors.ink,
            size: 29,
          ),
        ),
        const SizedBox(width: 11),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'BUS MASTER',
              style: TextStyle(
                color: GameColors.ink,
                fontSize: 17,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.1,
              ),
            ),
            Text(
              'PUZZLE ADVENTURE',
              style: TextStyle(
                color: GameColors.muted,
                fontSize: 9,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        const Spacer(),
        const _CurrencyPill(icon: Icons.monetization_on_rounded, value: '0'),
        const SizedBox(width: 8),
        const _CurrencyPill(icon: Icons.diamond_rounded, value: '0'),
      ],
    );
  }
}

class _CurrencyPill extends StatelessWidget {
  const _CurrencyPill({required this.icon, required this.value});

  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: GameColors.ink.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: GameColors.yellow, size: 17),
          const SizedBox(width: 4),
          Text(
            value,
            style: const TextStyle(
              color: GameColors.ink,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroArtwork extends StatelessWidget {
  const _HeroArtwork();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 245,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [GameColors.sky, Color(0xFFE2F7FF)],
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(top: 22, left: 25, child: _Cloud(width: 72)),
          Positioned(top: 48, right: 28, child: _Cloud(width: 52)),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(height: 55, color: GameColors.mint),
          ),
          Positioned(
            bottom: 36,
            left: 0,
            right: 0,
            child: Container(
              height: 8,
              color: Colors.white.withValues(alpha: 0.7),
            ),
          ),
          const Positioned(left: 30, bottom: 52, child: _BusIllustration()),
          Positioned(
            right: 24,
            bottom: 60,
            child: Column(
              children: const [
                _Passenger(color: GameColors.coral, face: '☺'),
                SizedBox(height: 4),
                _Passenger(color: GameColors.lavender, face: '☺'),
              ],
            ),
          ),
          const Positioned(
            top: 18,
            right: 18,
            child: Icon(Icons.star_rounded, color: GameColors.yellow, size: 34),
          ),
        ],
      ),
    );
  }
}

class _Cloud extends StatelessWidget {
  const _Cloud({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Icon(
      Icons.cloud_rounded,
      color: Colors.white.withValues(alpha: 0.9),
      size: width,
    );
  }
}

class _BusIllustration extends StatelessWidget {
  const _BusIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 205,
      height: 112,
      child: Stack(
        children: [
          Positioned(
            bottom: 17,
            left: 0,
            right: 0,
            child: Container(
              height: 78,
              decoration: BoxDecoration(
                color: GameColors.coral,
                borderRadius: BorderRadius.circular(19),
                border: Border.all(color: GameColors.ink, width: 3),
              ),
            ),
          ),
          Positioned(
            bottom: 50,
            left: 14,
            right: 14,
            child: Row(
              children: List.generate(
                3,
                (index) => Expanded(
                  child: Container(
                    height: 29,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      color: GameColors.sky,
                      border: Border.all(color: GameColors.ink, width: 2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      size: 18,
                      color: GameColors.navy,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            right: 12,
            child: Container(
              width: 28,
              height: 19,
              decoration: BoxDecoration(
                color: GameColors.yellow,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: GameColors.ink, width: 2),
              ),
            ),
          ),
          Positioned(bottom: 2, left: 30, child: _Wheel()),
          Positioned(bottom: 2, right: 30, child: _Wheel()),
        ],
      ),
    );
  }
}

class _Wheel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 29,
      height: 29,
      decoration: BoxDecoration(
        color: GameColors.ink,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 4),
      ),
    );
  }
}

class _Passenger extends StatelessWidget {
  const _Passenger({required this.color, required this.face});

  final Color color;
  final String face;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(
            color: GameColors.ink.withValues(alpha: 0.12),
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Text(
        face,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 23),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: GameColors.ink,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
