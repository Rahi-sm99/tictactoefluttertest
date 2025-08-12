import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart'; // Import the provider package

void main() {
  // Corrected typo here: WidgetsFlutterBinding
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(
    // Wrap the entire app with ChangeNotifierProvider to make AppSettings available
    ChangeNotifierProvider(
      create: (context) => AppSettings(), // Create an instance of our AppSettings
      child: const TicTacToeApp(),
    ),
  );
}

// --- GridColors Class and Predefined Schemes ---
class GridColors {
  final String name;
  final Color lightCellColor;
  final Color lightBorderColor;
  final Color lightWinningCellColor;
  final Color lightWinningBorderColor;
  final Color darkCellColor; // Will now be same as lightCellColor for consistency
  final Color darkBorderColor; // Will now be same as lightBorderColor for consistency
  final Color darkWinningCellColor;
  final Color darkWinningBorderColor;

  const GridColors({
    required this.name,
    required this.lightCellColor,
    required this.lightBorderColor,
    required this.lightWinningCellColor,
    required this.lightWinningBorderColor,
    required this.darkCellColor,
    required this.darkBorderColor,
    required this.darkWinningCellColor,
    required this.darkWinningBorderColor,
  });
}

// List of available grid color schemes
const List<GridColors> availableGridThemes = [
  GridColors(
    name: 'Classic Blue',
    lightCellColor: Color(0xFFE3F2FD), // Blue 50
    lightBorderColor: Colors.blueAccent,
    lightWinningCellColor: Color(0xFFFFEE58), // Yellow 400
    lightWinningBorderColor: Colors.amber,
    // Dark mode colors are now explicitly the same as light mode for consistency
    darkCellColor: Color(0xFFE3F2FD), // Same as lightCellColor
    darkBorderColor: Colors.blueAccent, // Same as lightBorderColor
    darkWinningCellColor: Color(0xFFFDD835), // Yellow 600
    darkWinningBorderColor: Color(0xFFFFB300), // Amber 700
  ),
  GridColors(
    name: 'Forest Green',
    lightCellColor: Color(0xFFC8E6C9), // Green 200
    lightBorderColor: Color(0xFF4CAF50), // Green 500
    lightWinningCellColor: Color(0xFFE6EE9C), // Lime 200
    lightWinningBorderColor: Color(0xFFAFB42B), // Lime 700
    // Dark mode colors are now explicitly the same as light mode for consistency
    darkCellColor: Color(0xFFC8E6C9), // Same as lightCellColor
    darkBorderColor: Color(0xFF4CAF50), // Same as lightBorderColor
    darkWinningCellColor: Color(0xFFC0CA33), // Lime 600
    darkWinningBorderColor: Color(0xFFAFB42B), // Lime 700
  ),
  GridColors(
    name: 'Orange Vibes', // Renamed from 'Sunset Orange'
    lightCellColor: Color(0xFFFFCC80), // Orange 200
    lightBorderColor: Color(0xFFFFB74D), // Orange 400
    lightWinningCellColor: Color(0xFFFFF176), // Yellow 300
    lightWinningBorderColor: Color(0xFFF9A825), // Yellow 800
    // Dark mode colors are now explicitly the same as light mode for consistency
    darkCellColor: Color(0xFFFFCC80), // Same as lightCellColor
    darkBorderColor: Color(0xFFFFB74D), // Same as lightBorderColor
    darkWinningCellColor: Color(0xFFFFD54F), // Amber 300
    darkWinningBorderColor: Color(0xFFFFB300), // Amber 700
  ),
  // --- NEW GRID COLOR OPTIONS ---
  GridColors(
    name: 'Ocean Blue',
    lightCellColor: Color(0xFFBBDEFB), // Light Blue 100
    lightBorderColor: Color(0xFF2196F3), // Blue 500
    lightWinningCellColor: Color(0xFF80D8FF), // Light Blue A200
    lightWinningBorderColor: Color(0xFF00B0FF), // Light Blue A700
    darkCellColor: Color(0xFFBBDEFB), // Same as lightCellColor
    darkBorderColor: Color(0xFF2196F3), // Same as lightBorderColor
    darkWinningCellColor: Color(0xFF80D8FF),
    darkWinningBorderColor: Color(0xFF00B0FF),
  ),
  GridColors(
    name: 'Warm Grey',
    lightCellColor: Color(0xFFF5F5F5), // Grey 100
    lightBorderColor: Color(0xFF9E9E9E), // Grey 500
    lightWinningCellColor: Color(0xFFFFD54F), // Amber 300
    lightWinningBorderColor: Color(0xFFFFB300), // Amber 700
    darkCellColor: Color(0xFFF5F5F5), // Same as lightCellColor
    darkBorderColor: Color(0xFF9E9E9E), // Same as lightBorderColor
    darkWinningCellColor: Color(0xFFFFD54F),
    darkWinningBorderColor: Color(0xFFFFB300),
  ),
  GridColors(
    name: 'Vibrant Purple',
    lightCellColor: Color(0xFFE1BEE7), // Purple 100
    lightBorderColor: Color(0xFF9C27B0), // Purple 500
    lightWinningCellColor: Color(0xFFEA80FC), // Purple A400
    lightWinningBorderColor: Color(0xFFD500F9), // Purple A700
    darkCellColor: Color(0xFFE1BEE7), // Same as lightCellColor
    darkBorderColor: Color(0xFF9C27B0), // Same as lightBorderColor
    darkWinningCellColor: Color(0xFFEA80FC),
    darkWinningBorderColor: Color(0xFFD500F9),
  ),
];

// --- XoColors Class and Predefined Schemes ---
class XoColors {
  final String name;
  final Color xColor;
  final Color oColor;

  const XoColors({
    required this.name,
    required this.xColor,
    required this.oColor,
  });
}

// List of available X and O color schemes
const List<XoColors> availableXoThemes = [
  XoColors(name: 'Red & Green', xColor: Colors.redAccent, oColor: Colors.green),
  XoColors(name: 'Purple & Teal', xColor: Colors.purpleAccent, oColor: Colors.tealAccent),
  XoColors(name: 'Orange & Blue', xColor: Colors.orangeAccent, oColor: Colors.lightBlueAccent),
  XoColors(name: 'Pink & Cyan', xColor: Colors.pinkAccent, oColor: Colors.cyanAccent),
];

// --- AppSettings (Our custom ChangeNotifier for app-wide state) ---
class AppSettings extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light; // App starts in light theme
  GridColors _currentGridScheme = availableGridThemes.first;
  XoColors _currentXoScheme = availableXoThemes.first;

  ThemeMode get themeMode => _themeMode;
  GridColors get currentGridScheme => _currentGridScheme;
  XoColors get currentXoScheme => _currentXoScheme;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners(); // Notify all listening widgets to rebuild
  }

  void setGridColorScheme(GridColors newScheme) {
    _currentGridScheme = newScheme;
    notifyListeners(); // Notify all listening widgets to rebuild
  }

  void setXoColorScheme(XoColors newScheme) {
    _currentXoScheme = newScheme;
    notifyListeners(); // Notify all listening widgets to rebuild
  }
}

// --- TicTacToeApp (Root of the application) ---
class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch AppSettings to react to themeMode changes for MaterialApp
    final appSettings = context.watch<AppSettings>();

    return MaterialApp(
      title: 'Tic Tac Toe',
      debugShowCheckedModeBanner: false, // This line removes the debug banner
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
        visualDensity: VisualDensity.adaptivePlatformDensity, // Corrected here
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFE3F2FD), // Blue 50 equivalent
      ),
      darkTheme: ThemeData(
        primarySwatch: Colors.indigo,
        brightness: Brightness.dark,
        visualDensity: VisualDensity.adaptivePlatformDensity, // Corrected here
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A237E), // Indigo 900 equivalent
          foregroundColor: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFF212121), // Grey 900 equivalent
      ),
      themeMode: appSettings.themeMode, // Use themeMode from AppSettings
      home: const SplashScreen(), // SplashScreen no longer needs to pass callbacks
    );
  }
}

// --- SplashScreen ---
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key}); // Callbacks removed from constructor

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _controller.forward().then((_) {
      Future.delayed(const Duration(milliseconds: 500), () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const TicTacToeHomePage(), // No need to pass callbacks or initial schemes
          ),
        );
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFFDE7), // Yellow 100 equivalent
              Color(0xFFDCEDC8), // Green 200 equivalent
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/tic_tac_logo.png',
                width: 350,
                height: 450,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.gamepad, size: 150, color: Color(0xFFFBC02D)); // Yellow 700 equivalent
                },
              ),
              const SizedBox(height: 50),
              const _AnimatedLoadingIndicator(),
            ],
          ),
        ),
      ),
    );
  }
}

// --- AnimatedLoadingIndicator ---
class _AnimatedLoadingIndicator extends StatefulWidget {
  const _AnimatedLoadingIndicator({super.key});

  @override
  __AnimatedLoadingIndicatorState createState() => __AnimatedLoadingIndicatorState();
}

class __AnimatedLoadingIndicatorState extends State<_AnimatedLoadingIndicator> with SingleTickerProviderStateMixin {
  late AnimationController _xoController;
  late Animation<double> _rotationAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _xoController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    _rotationAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _xoController,
        curve: Curves.easeInOut,
      ),
    );

    _opacityAnimation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(
        parent: _xoController,
        curve: Curves.easeIn,
      ),
    );
  }

  @override
  void dispose() {
    _xoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RotationTransition(
          turns: _rotationAnimation,
          child: AnimatedBuilder(
            animation: _opacityAnimation,
            builder: (context, child) {
              return Opacity(
                opacity: _opacityAnimation.value,
                child: const Text( // Use const if no dynamic values here
                  '✖️', // Only one emoji for the loading animation now
                  style: TextStyle(
                    fontSize: 60, // Adjusted font size here
                    fontWeight: FontWeight.bold,
                    color: Colors.redAccent,
                    shadows: [
                      Shadow(
                        blurRadius: 10.0,
                        color: Color(0x4D000000), // Black with 30% opacity
                        offset: Offset(3.0, 3.0),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: 250,
          height: 12,
          child: LinearProgressIndicator(
            backgroundColor: const Color(0x4DFFFFFF), // White with 30% opacity
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            minHeight: 12,
          ),
        ),
      ],
    );
  }
}

// --- TicTacToeHomePage (Main Game Screen) ---
class TicTacToeHomePage extends StatefulWidget {
  const TicTacToeHomePage({super.key});

  @override
  State<TicTacToeHomePage> createState() => _TicTacToeHomePageState();
}

class _TicTacToeHomePageState extends State<TicTacToeHomePage> {
  List<String> _board = ['', '', '', '', '', '', '', '', ''];
  bool _isPlayerXTurn = true;
  String _statusMessage = 'Player X\'s Turn';
  int _moveCount = 0;
  List<int>? _winningLine;

  @override
  void initState() {
    super.initState();
    _resetGame(initialLoad: true);
  }

  void _resetGame({bool initialLoad = false}) async {
    if (!initialLoad) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext dialogContext) {
          return PopScope(
            canPop: false,
            child: AlertDialog(
              backgroundColor: Colors.transparent,
              elevation: 0,
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0.0, end: 1.0),
                    duration: const Duration(seconds: 1),
                    builder: (context, value, child) {
                      return LinearProgressIndicator(
                        value: value,
                        backgroundColor: Colors.white.withOpacity(0.3),
                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                        minHeight: 10,
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0.0, end: 1.0),
                    duration: const Duration(milliseconds: 500),
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Text(
                          'SETTING UP BOARD...',
                          style: Theme.of(dialogContext).textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.0,
                          ) ?? const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    await Future.delayed(Duration(seconds: initialLoad ? 0 : 2));

    if (!initialLoad) {
      setState(() {
        _board = List.filled(9, '');
      });
      await Future.delayed(const Duration(milliseconds: 300));
    }

    if (!initialLoad) {
      Navigator.of(context).pop();
    }

    setState(() {
      _board = List.filled(9, '');
      _isPlayerXTurn = true;
      _statusMessage = 'Player X\'s Turn';
      _moveCount = 0;
      _winningLine = null;
    });
  }

  void _onCellTap(int index) {
    if (_board[index] == '' && !_isGameOver()) {
      setState(() {
        _board[index] = _isPlayerXTurn ? 'X' : 'O';
        _moveCount++;
        _checkGameStatus();
        if (!_isGameOver()) {
          _isPlayerXTurn = !_isPlayerXTurn;
          _statusMessage = 'Player ${_isPlayerXTurn ? 'X' : 'O'}\'s Turn';
        }
      });
    }
  }

  bool _isGameOver() {
    return _statusMessage.contains('Winner') || _statusMessage.contains('Draw');
  }

  void _checkGameStatus() {
    final List<List<int>> winningPatterns = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8],
      [0, 3, 6], [1, 4, 7], [2, 5, 8],
      [0, 4, 8], [2, 4, 6]
    ];

    for (var pattern in winningPatterns) {
      if (_board[pattern[0]] != '' &&
          _board[pattern[0]] == _board[pattern[1]] &&
          _board[pattern[1]] == _board[pattern[2]]) {
        _statusMessage = 'Player ${_board[pattern[0]]} Winner!';
        _winningLine = pattern;
        _showWinPopup(_board[pattern[0]]!);
        return;
      }
    }

    if (_moveCount == 9) {
      _statusMessage = 'It\'s a Draw!';
      _showDrawPopup();
    }
  }

  void _showWinPopup(String winner) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return WinPopup(
          winner: winner,
          onPlayAgain: () {
            Navigator.of(dialogContext).pop();
            _resetGame();
          },
          onClose: () {
            Navigator.of(dialogContext).pop();
          },
        );
      },
    );
  }

  void _showDrawPopup() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return DrawPopup(
          onPlayAgain: () {
            Navigator.of(dialogContext).pop();
            _resetGame();
          },
          onClose: () {
            Navigator.of(dialogContext).pop();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final appSettings = context.watch<AppSettings>();
    final isDarkMode = appSettings.themeMode == ThemeMode.dark;
    final currentGridColors = appSettings.currentGridScheme;
    final currentXoColors = appSettings.currentXoScheme;

    // Fixed icon color for AppBar items
    const Color appBarIconColor = Colors.orange; // Changed to Deep Orange

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFFDE7), // Yellow 100 equivalent
              Color(0xFFDCEDC8), // Green 200 equivalent
            ],
          ),
        ),
        child: Column(
          children: [
            AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: Center(
                child: Image.asset(
                  'assets/logo.png', // Path to your AppBar logo
                  height: 80, // Increased height for the logo
                  fit: BoxFit.contain,
                ),
              ),
              actions: const [], // Empty actions list
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Grid Color selection Menu
                  PopupMenuButton<GridColors>(
                    icon: const Icon(Icons.grid_on, color: appBarIconColor, size: 36), // Increased size
                    onSelected: (GridColors newScheme) {
                      appSettings.setGridColorScheme(newScheme);
                    },
                    itemBuilder: (BuildContext context) {
                      return availableGridThemes.map((GridColors scheme) {
                        return PopupMenuItem<GridColors>(
                          value: scheme,
                          child: Row(
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: scheme.lightCellColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: scheme.lightBorderColor,
                                    width: 2,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                scheme.name,
                                style: TextStyle(
                                  color: isDarkMode ? Colors.white : Colors.black,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList();
                    },
                  ),
                  // X and O Color selection Menu
                  PopupMenuButton<XoColors>(
                    icon: const Icon(Icons.colorize, color: appBarIconColor, size: 36), // Increased size
                    onSelected: (XoColors newScheme) {
                      appSettings.setXoColorScheme(newScheme);
                    },
                    itemBuilder: (BuildContext context) {
                      return availableXoThemes.map((XoColors scheme) {
                        return PopupMenuItem<XoColors>(
                          value: scheme,
                          child: Row(
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: scheme.xColor,
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  'X',
                                  style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                              ),
                              const SizedBox(width: 5),
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: scheme.oColor,
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  'O',
                                  style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                scheme.name,
                                style: TextStyle(
                                  color: isDarkMode ? Colors.white : Colors.black,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList();
                    },
                  ),
                  // About Us Icon - NEW!
                  IconButton(
                    icon: const Icon(Icons.info_outline, color: appBarIconColor, size: 36), // Increased size
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => const AboutUsScreen()),
                      );
                    },
                    tooltip: 'About Us',
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                _statusMessage,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? const Color(0xFF4FC3F7) : Colors.deepPurple,
                ),
              ),
            ),
            // Added a SizedBox to push the grid down slightly
            const SizedBox(height: 10.0), // Adjust this value to move grid down/up
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(15.0), // Increased padding for larger grid effect
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 15.0, // Increased spacing
                  mainAxisSpacing: 15.0, // Increased spacing
                ),
                itemCount: 9,
                itemBuilder: (context, index) {
                  bool isWinningCell = _winningLine != null && _winningLine!.contains(index);

                  Color cellColor = isWinningCell
                      ? (isDarkMode ? currentGridColors.darkWinningCellColor : currentGridColors.lightWinningCellColor)
                      : (isDarkMode ? currentGridColors.darkCellColor : currentGridColors.lightCellColor);

                  Color borderColor = isWinningCell
                      ? (isDarkMode ? currentGridColors.darkWinningBorderColor : currentGridColors.lightWinningBorderColor)
                      : (isDarkMode ? currentGridColors.darkBorderColor : currentGridColors.lightBorderColor);

                  return GestureDetector(
                    onTap: () => _onCellTap(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: cellColor,
                        borderRadius: BorderRadius.circular(15.0),
                        border: Border.all(
                          color: borderColor,
                          width: isWinningCell ? 4 : 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: isDarkMode ? Colors.black.withOpacity(0.7) : Colors.grey.withOpacity(0.5),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Center(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          transitionBuilder: (Widget child, Animation<double> animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: ScaleTransition(
                                scale: Tween<double>(begin: 0.8, end: 1.0).animate(animation),
                                child: child,
                              ),
                            );
                          },
                          child: Text(
                            _board[index],
                            key: ValueKey(_board[index]),
                            style: TextStyle(
                              fontSize: 60,
                              fontWeight: FontWeight.bold,
                              color: _board[index] == 'X' ? currentXoColors.xColor : currentXoColors.oColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 30.0, top: 20.0),
              child: GestureDetector(
                onTap: _resetGame,
                child: Image.asset(
                  'assets/reset_button_logo.jpg',
                  width: 150,
                  height: 100,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- WinPopup Widget ---
class WinPopup extends StatefulWidget {
  final String winner;
  final VoidCallback onPlayAgain;
  final VoidCallback onClose;

  const WinPopup({
    Key? key,
    required this.winner,
    required this.onPlayAgain,
    required this.onClose,
  }) : super(key: key);

  @override
  _WinPopupState createState() => _WinPopupState();
}

class _WinPopupState extends State<WinPopup> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          backgroundColor: Colors.white.withOpacity(0.9),
          contentPadding: const EdgeInsets.all(24),
          titlePadding: const EdgeInsets.fromLTRB(24, 24, 10, 0),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'PLAYER ${widget.winner} WINS!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                    letterSpacing: 1.0,
                    shadows: [
                      Shadow(
                        blurRadius: 5.0,
                        color: Colors.black38,
                        offset: Offset(2.0, 2.0),
                      ),
                    ],
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.grey),
                onPressed: widget.onClose,
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: widget.onPlayAgain,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 5,
                ),
                child: const Text(
                  'PLAY AGAIN',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- DrawPopup Widget ---
class DrawPopup extends StatefulWidget {
  final VoidCallback onPlayAgain;
  final VoidCallback onClose;

  const DrawPopup({
    Key? key,
    required this.onPlayAgain,
    required this.onClose,
  }) : super(key: key);

  @override
  _DrawPopupState createState() => _DrawPopupState();
}

class _DrawPopupState extends State<DrawPopup> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          backgroundColor: Colors.white.withOpacity(0.9),
          contentPadding: const EdgeInsets.all(24),
          titlePadding: const EdgeInsets.fromLTRB(24, 24, 10, 0),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'IT\'S A DRAW!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey,
                    letterSpacing: 1.0,
                    shadows: [
                      Shadow(
                        blurRadius: 5.0,
                        color: Colors.black38,
                        offset: Offset(2.0, 2.0),
                      ),
                    ],
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.grey),
                onPressed: widget.onClose,
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: widget.onPlayAgain,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 5,
                ),
                child: const Text(
                  'PLAY AGAIN',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- AboutUsScreen (NEW!) ---
class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black), // Ensure back button is visible
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFFDE7), // Yellow 100 equivalent
              Color(0xFFDCEDC8), // Green 200 equivalent
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start, // Align content to the top
            children: [
              // Add a SizedBox for padding at the very top, account for status bar and app bar height
              SizedBox(height: MediaQuery.of(context).padding.top + AppBar().preferredSize.height),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/about_us_heading.jpg', // Path to your About Us heading image
                      height: 150, // Adjust height as needed
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 27),
                    const Text(
                      'WELCOME TO TIC TAC TOE',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'This is a classic Tic Tac Toe game designed with a focus on a clean, professional user experience.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 380),
                    const Text(
                      'Developed with Flutter by Spandan Mondal for an assignment for Digital Guruji.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontStyle: FontStyle.italic,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              // Removed Spacer here, as Column in SingleChildScrollView doesn't need it to fill remaining space
              // and it was causing layout issues. The gradient will naturally fill the rest.
            ],
          ),
        ),
      ),
    );
  }
}
