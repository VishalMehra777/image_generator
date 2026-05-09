import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:imagegenerator/providers/theme_provider.dart';
import 'package:imagegenerator/feature/prompt/ui/create_prompt_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _laserController;
  late AnimationController _textController;
  late AnimationController _glowController;
  
  late Animation<double> _laserAnimation;
  late Animation<double> _textAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    
    // Laser beam animation
    _laserController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _laserAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _laserController, curve: Curves.easeInOut),
    );
    
    // Text fade-in animation
    _textController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _textAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOut),
    );
    
    // Glow effect animation
    _glowController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _glowAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    // Start animations
    _startAnimations();
  }

  void _startAnimations() async {
    // Start laser animation
    _laserController.forward();
    
    // Start text animation after delay
    await Future.delayed(const Duration(milliseconds: 500));
    _textController.forward();
    
    // Start glow animation
    _glowController.repeat(reverse: true);
    
    // Navigate to main screen after 4 seconds
    await Future.delayed(const Duration(seconds: 4));
    if (mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const CreatePromptScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      );
    }
  }

  @override
  void dispose() {
    _laserController.dispose();
    _textController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;
    
    // Responsive sizing
    final laserWidth = screenWidth * 0.8;
    final iconSize = screenWidth * 0.2;
    final fontSize = screenWidth * 0.12;
    final subtitleFontSize = screenWidth * 0.045;
    final loadingFontSize = screenWidth * 0.035;
    
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0A0A0A) : const Color(0xFFF8F9FA),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.5,
            colors: isDark
                ? [
                    const Color(0xFF0A0A0A),
                    const Color(0xFF1A0A2E),
                    const Color(0xFF16213E),
                  ]
                : [
                    const Color(0xFFF8F9FA),
                    const Color(0xFFE9ECEF),
                    const Color(0xFFDEE2E6),
                  ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.05,
                vertical: screenHeight * 0.02,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: screenHeight * 0.1),
                  
                  // Laser beam animation
                  AnimatedBuilder(
                    animation: _laserAnimation,
                    builder: (context, child) {
                      return Container(
                        width: laserWidth,
                        height: 4,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Colors.deepPurple.withOpacity(_laserAnimation.value),
                              Colors.purple.withOpacity(_laserAnimation.value),
                              Colors.deepPurple.withOpacity(_laserAnimation.value),
                              Colors.transparent,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.deepPurple.withOpacity(_laserAnimation.value * 0.8),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        transform: Matrix4.identity()
                          ..scale(_laserAnimation.value, 1.0),
                      );
                    },
                  ),
                  
                  SizedBox(height: screenHeight * 0.08),
                  
                  // Main logo with glow effect
                  AnimatedBuilder(
                    animation: _glowAnimation,
                    builder: (context, child) {
                      return Container(
                        padding: EdgeInsets.all(screenWidth * 0.08),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              Colors.deepPurple.withOpacity(_glowAnimation.value * 0.3),
                              Colors.purple.withOpacity(_glowAnimation.value * 0.2),
                              Colors.transparent,
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.deepPurple.withOpacity(_glowAnimation.value * 0.5),
                              blurRadius: 30,
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.auto_awesome,
                          size: iconSize,
                          color: Colors.deepPurple,
                        ),
                      );
                    },
                  ),
                  
                  SizedBox(height: screenHeight * 0.05),
                  
                  // "Laser Presents" text with animation
                  AnimatedBuilder(
                    animation: _textAnimation,
                    builder: (context, child) {
                      return Opacity(
                        opacity: _textAnimation.value,
                        child: Transform.translate(
                          offset: Offset(0, 30 * (1 - _textAnimation.value)),
                          child: Column(
                            children: [
                              ShaderMask(
                                shaderCallback: (bounds) => const LinearGradient(
                                  colors: [
                                    Colors.deepPurple,
                                    Colors.purple,
                                    Colors.deepPurple,
                                  ],
                                ).createShader(bounds),
                                child: Text(
                                  'LASER',
                                  style: TextStyle(
                                    fontSize: fontSize.clamp(32, 60),
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: screenWidth * 0.02,
                                  ),
                                ),
                              ),
                              SizedBox(height: screenHeight * 0.01),
                              Text(
                                'PRESENTS',
                                style: TextStyle(
                                  fontSize: subtitleFontSize.clamp(14, 24),
                                  fontWeight: FontWeight.w300,
                                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                                  letterSpacing: screenWidth * 0.01,
                                ),
                              ),
                              SizedBox(height: screenHeight * 0.025),
                              Container(
                                width: screenWidth * 0.5,
                                height: 2,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.transparent,
                                      Colors.deepPurple.withOpacity(_textAnimation.value),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  
                  SizedBox(height: screenHeight * 0.08),
                  
                  // Loading indicator
                  AnimatedBuilder(
                    animation: _textAnimation,
                    builder: (context, child) {
                      return Opacity(
                        opacity: _textAnimation.value,
                        child: Column(
                          children: [
                            SizedBox(
                              width: screenWidth * 0.08,
                              height: screenWidth * 0.08,
                              child: CircularProgressIndicator(
                                strokeWidth: 3,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.deepPurple.withOpacity(_textAnimation.value),
                                ),
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.02),
                            Text(
                              'Initializing AI Engine...',
                              style: TextStyle(
                                fontSize: loadingFontSize.clamp(12, 18),
                                color: isDark ? Colors.grey[400] : Colors.grey[600],
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  
                  SizedBox(height: screenHeight * 0.1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
