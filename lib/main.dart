import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const LrisFaqApp());
}

class LrisFaqApp extends StatelessWidget {
  const LrisFaqApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LRIS FAQ',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF131315),
        dialogBackgroundColor: const Color(0xFF201f21),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFc0c1ff),
          onPrimary: Color(0xFF1000a9),
          surface: Color(0xFF131315),
          onSurface: Color(0xFFe5e1e4),
          surfaceContainerHighest: Color(0xFF353437),
          surfaceContainerHigh: Color(0xFF2a2a2c),
          surfaceContainer: Color(0xFF201f21),
          surfaceContainerLow: Color(0xFF1b1b1d),
          onSurfaceVariant: Color(0xFFc7c4d7),
          outline: Color(0xFF908fa0),
          outlineVariant: Color(0xFF464554),
          tertiaryContainer: Color(0xFFd97721),
          secondary: Color(0xFF89ceff),
          error: Color(0xFFffb4ab),
        ),
        fontFamily: 'Manrope',
        useMaterial3: true,
      ),
      home: const FaqScreen(),
    );
  }
}

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  static const platform = MethodChannel('com.lris.faq/temi');
  bool _isOnTemi = false;
  String _searchQuery = "";

  final Map<String, Map<String, dynamic>> categories = {
    "Robotics Basics": {
      "icon": Icons.precision_manufacturing,
      "color": const Color(0xFFd97721), // tertiary-container
      "items": [
        {
          "question": "What is LRIS?",
          "answer": "LRIS (Laurier Robotics Innovation Student Society) is Wilfrid Laurier University's robotics club. We build competitive robots, learn engineering skills, and work on real problems together."
        },
        {
          "question": "What will I actually learn here?",
          "answer": "Members get hands-on training in Hardware (assembly, maintenance), Programming (C++, Python), CAD, Competition strategy, and Soft skills."
        },
        {
          "question": "What programming languages do you use?",
          "answer": "We primarily use C++ for programming VEX V5 robots, and Python for scripting, automation, and prototyping. You don't need to be fluent in either — we'll help you get up to speed."
        },
        {
          "question": "What hardware do you work with?",
          "answer": "We work with VEX Robotics components — motors, sensors, structural parts, and the VEX V5 brain."
        },
        {
          "question": "What tools and software does the club use?",
          "answer": "VEXcode Pro / PROS for programming VEX V5 robots, V5.vex.com for cloud coding, CAD software for designing custom parts, Discord for team communication, and Engineering notebooks & logs."
        },
        {
          "question": "What is the Quick Reference Checklist (QRC)?",
          "answer": "The QRC is a handy checklist for members: Find your group, check your materials, assign roles, actively participate, log your progress, take pictures, include brief technical details, and make the log look good."
        },
      ],
    },
    "Competitions & Teams": {
      "icon": Icons.groups,
      "color": const Color(0xFF89ceff), // secondary
      "items": [
        {
          "question": "Do I need experience to join?",
          "answer": "Nope! We welcome complete beginners. All you need is curiosity and a willingness to learn. We have senior members who are happy to mentor you."
        },
        {
          "question": "How do I officially join?",
          "answer": "Two steps: 1) Participate in one of our workshops or events, and 2) Fill out our Google Form to officially register as a member."
        },
        {
          "question": "What competitions do you participate in?",
          "answer": "We compete in VEX Robotics competitions, including qualifying events and elimination rounds. The whole team works together — builders, coders, strategists, and drivers all have a role."
        },
        {
          "question": "What's the club culture like?",
          "answer": "Think: collaborative, experimental, and supportive. You'll see people actively building and testing prototypes, and a lot of trial and error (which is normal and expected!). We celebrate wins and use failures to learn."
        },
        {
          "question": "Can I contribute without being a programmer or builder?",
          "answer": "Yes! Roles in the club include hardware builders, coders, CAD designers, competition strategists, and documentation/logistics roles."
        },
      ],
    },
    "Events & Logistics": {
      "icon": Icons.event,
      "color": const Color(0xFFffb4ab), // error
      "items": [
        {
          "question": "When and where do meetings happen?",
          "answer": "TBD. Check our Instagram or Discord for the latest schedule updates and any room changes."
        },
        {
          "question": "Is there a membership fee?",
          "answer": "No fee. If you're unsure, reach out to us on Discord or Instagram and we'll sort you out."
        },
        {
          "question": "How do I stay updated on club news and events?",
          "answer": "Follow us and join our community! Instagram: @lris.society | Discord: discord.gg/CxYkSgSmvP | TikTok: @robotics.club1"
        },
        {
          "question": "I have a question that isn't answered here — who do I talk to?",
          "answer": "The best place to reach us is on Discord or Instagram. You can also walk up to any club member at this table and ask away. We love talking about what we do!"
        },
      ]
    }
  };

  @override
  void initState() {
    super.initState();
    _checkTemi();
  }

  Future<void> _checkTemi() async {
    try {
      final bool result = await platform.invokeMethod('isOnTemi');
      setState(() {
        _isOnTemi = result;
      });
    } catch (e) {
      // Not on Temi
    }
  }

  Future<void> _speak(String text) async {
    if (!_isOnTemi) return;
    try {
      await platform.invokeMethod('speak', {'text': text});
    } catch (e) {
      // Ignored
    }
  }

  Future<void> _cancelTts() async {
    if (!_isOnTemi) return;
    try {
      await platform.invokeMethod('cancelTts');
    } catch (e) {
      // Ignored
    }
  }

  void _showAnswerDialog(String question, String answer) {
    _speak(answer);
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: Color(0xFF353437), width: 1), // surface-container-highest
          ),
          backgroundColor: const Color(0xFF201f21), // surface-container
          elevation: 24,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 672), // max-w-2xl
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Modal Header
                Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: Color(0xFF353437))),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          question,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.01,
                            height: 1.3,
                            color: Color(0xFFe5e1e4),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Color(0xFF464554)),
                        hoverColor: const Color(0xFF353437),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
                // Modal Body
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        answer,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.6,
                          color: Color(0xFFc7c4d7),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Pro Tip box
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1b1b1d), // surface-container-low
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFF353437)),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.lightbulb, color: Color(0xFF89ceff), size: 20),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    "Pro Tip",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.05,
                                      color: Color(0xFFe5e1e4),
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    "Ask any club member at the table right now for more specific details!",
                                    style: TextStyle(fontSize: 14, color: Color(0xFFc7c4d7)),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Modal Footer
                Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: const BoxDecoration(
                    color: Color(0xFF1b1b1d),
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
                    border: Border(top: BorderSide(color: Color(0xFF353437))),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Text(
                            "Was this helpful?",
                            style: TextStyle(fontSize: 14, color: Color(0xFFc7c4d7)),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(Icons.thumb_up, size: 20, color: Color(0xFFc7c4d7)),
                            onPressed: () {},
                          ),
                          IconButton(
                            icon: const Icon(Icons.thumb_down, size: 20, color: Color(0xFFc7c4d7)),
                            onPressed: () {},
                          ),
                        ],
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF353437),
                          foregroundColor: const Color(0xFFe5e1e4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Close', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    ).then((_) {
      _cancelTts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131315),
      appBar: AppBar(
        backgroundColor: const Color(0xCC09090B),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        flexibleSpace: ClipRect(
          child: Container(
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFF27272A))),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Row(
                  children: const [
                    Text(
                      'Laurier Robotics Innovation Student Society',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -0.5,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Section
            Padding(
              padding: const EdgeInsets.only(top: 80.0, bottom: 80.0, left: 32, right: 32),
              child: Column(
                children: [
                  const Text(
                    'Let Me Answer Your Questions!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.02,
                      height: 1.2,
                      color: Color(0xFFe5e1e4),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Search or select any question you may have below',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFFc7c4d7),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Search box
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 672),
                      child: TextField(
                        onChanged: (val) {
                          setState(() {
                            _searchQuery = val.toLowerCase();
                          });
                        },
                        style: const TextStyle(fontSize: 18, color: Color(0xFFe5e1e4)),
                        decoration: InputDecoration(
                          hintText: 'Search for answers...',
                          hintStyle: const TextStyle(color: Color(0xFF464554)),
                          prefixIcon: const Icon(Icons.search, color: Color(0xFF464554)),
                          filled: true,
                          fillColor: const Color(0xFF2a2a2c),
                          contentPadding: const EdgeInsets.symmetric(vertical: 16),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(999),
                            borderSide: const BorderSide(color: Color(0xFF353437)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(999),
                            borderSide: const BorderSide(color: Color(0xFF353437)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(999),
                            borderSide: const BorderSide(color: Color(0xFFc0c1ff), width: 2),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Categories Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 32.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1280),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    bool isMobile = constraints.maxWidth < 768;
                    return Wrap(
                      spacing: 24,
                      runSpacing: 32,
                      children: categories.entries.map((entry) {
                        String categoryTitle = entry.key;
                        var categoryData = entry.value;
                        List<Map<String, String>> items = categoryData["items"];
                        
                        // Filter items by search query
                        List<Map<String, String>> filteredItems = items.where((item) {
                          return item["question"]!.toLowerCase().contains(_searchQuery) || 
                                 item["answer"]!.toLowerCase().contains(_searchQuery);
                        }).toList();

                        if (filteredItems.isEmpty && _searchQuery.isNotEmpty) {
                          return const SizedBox.shrink();
                        }

                        return SizedBox(
                          width: isMobile ? constraints.maxWidth : (constraints.maxWidth - 48) / 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(categoryData["icon"], color: categoryData["color"]),
                                  const SizedBox(width: 8),
                                  Text(
                                    categoryTitle,
                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFFe5e1e4),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              ...filteredItems.map((faq) => Padding(
                                padding: const EdgeInsets.only(bottom: 12.0),
                                child: InkWell(
                                  onTap: () => _showAnswerDialog(faq['question']!, faq['answer']!),
                                  borderRadius: BorderRadius.circular(8),
                                  child: Ink(
                                    padding: const EdgeInsets.all(24),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF1b1b1d),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: const Color(0xFF353437)),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          faq['question']!,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFFe5e1e4),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          faq['answer']!,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            color: Color(0xFFc7c4d7),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )).toList()
                            ],
                          ),
                        );
                      }).toList(),
                    );
                  }
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
