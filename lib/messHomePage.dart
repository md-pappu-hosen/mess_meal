import 'package:flutter/material.dart';

class MessHomePage extends StatefulWidget {
  const MessHomePage({Key? key}) : super(key: key);

  @override
  State<MessHomePage> createState() => _MessHomePageState();
}

class _MessHomePageState extends State<MessHomePage> {
  int _selectedIndex = 0;
  int _selectedTab = 0;

  final List<double> mealData = [45, 85, 130, 180, 145, 115, 160];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    // Balance Card
                    _buildBalanceCard(),
                    const SizedBox(height: 16),

                    // Mess Name
                    _buildMessName(),
                    const SizedBox(height: 16),

                    // Tab Navigation
                    _buildTabNavigation(),
                    const SizedBox(height: 16),

                    // Action Buttons
                    _buildActionButtons(),
                    const SizedBox(height: 16),

                    // Meal Graph
                    _buildMealGraph(),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {},
      //   backgroundColor: Colors.blue[600],
      //   elevation: 4,
      //   child: Image.asset('assets/icons/Tab Icon.png', width: 28, height: 28),
      // ),
      floatingActionButton: SizedBox(
        width: 80,
        height: 80,
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.blue[600],
          elevation: 4,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/icons/Tab Icon.png', width: 38, height: 38),
              SizedBox(height: 6),
              Text(
                "Create Mess",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 2),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text(
              'DEV',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
            ),
          ),
          Row(
            children: [
              Image.asset(
                'assets/icons/Notification Icon.png',
                width: 26,
                height: 26,
                color: Colors.grey[700],
              ),

              const SizedBox(width: 16),
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.amber[700],
                child: ClipOval(
                  child: Image.asset(
                    'assets/icons/Profile.png',
                    width: 32,
                    height: 32,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue[500]!, Colors.blue[600]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mess Balance',
                        style: TextStyle(color: Colors.blue[100], fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        '10000.00 tk',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Image.asset(
                    'assets/icons/Balance Icon.png',
                    width: 32,
                    height: 32,
                    // color: Colors.white.withOpacity(0.8),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: const BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatItem('Total Deposit', '00.00 tk'),
                  _buildStatItem('Meal Cost', '00.00 tk'),
                  _buildStatItem('Avg Cost', '00.00 tk'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[400], fontSize: 10)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _buildMessName() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: TextSpan(
              style: TextStyle(color: Colors.grey[600], fontSize: 14),
              children: const [
                TextSpan(text: 'Mess Name: '),
                TextSpan(
                  text: 'MessAba',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              shape: BoxShape.circle,
            ),
            child: Image.asset(
              'assets/icons/Dropdown Icon.png',
              width: 20,
              height: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabNavigation() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          _buildTab(
            'Mess',
            Image.asset(
              'assets/icons/Tab Item (5).png',
              width: 18,
              height: 22,
              color: _selectedTab == 0 ? Colors.white : Colors.grey[700],
            ),
            0,
          ),
          const SizedBox(width: 12),
          _buildTab(
            'Bazar',
            Image.asset(
              'assets/icons/Nav Icon (3).png',
              width: 18,
              height: 22,
              color: _selectedTab == 1 ? Colors.white : Colors.grey[700],
            ),
            1,
          ),
          const SizedBox(width: 12),
          _buildTab(
            'Others',
            Image.asset(
              'assets/icons/Nav Icon (2).png',
              width: 18,
              height: 22,
              color: _selectedTab == 2 ? Colors.white : Colors.grey[700],
            ),
            2,
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String title, Widget iconWidget, int index) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue[500] : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.grey[200]!,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: Row(
          children: [
            // Icon এর জায়গায় Image ব্যবহার করুন
            iconWidget,
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: _buildActionButton(
              'Deposit\nMoney',
              'assets/icons/Action Icon.png',
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildActionButton(
              'Other\nCost',
              'assets/icons/Action Icon (2).png',
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildActionButton(
              'Set Other\nCost',
              'assets/icons/Action Icon (2).png',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String title, String imagePath) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[100]!),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.blue[50],
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                imagePath,
                width: 24,
                height: 24,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMealGraph() {
    final maxValue = mealData.reduce((a, b) => a > b ? a : b);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Meal Graph',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  _buildFilterButton('Member: All'),
                  const SizedBox(width: 12),
                  _buildFilterButton('Monthly'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                Text(
                  '0.00tk',
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
                SizedBox(
                  height: 160,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(
                      mealData.length,
                      (index) => Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Container(
                            height: (mealData[index] / maxValue) * 160,
                            decoration: BoxDecoration(
                              color: index == 3
                                  ? Colors.blue[500]
                                  : Colors.blue[300],
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(4),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text(text, style: const TextStyle(fontSize: 12)),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down, size: 16),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return BottomAppBar(
      color: Colors.white,
      surfaceTintColor: Colors.white,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              Image.asset(
                'assets/icons/Tab Item (5).png',
                width: 30,
                height: 30,
                color: _selectedIndex == 0
                    ? Colors.blue[500]
                    : Colors.grey[400],
              ),
              'Home',
              0,
            ),
            _buildNavItem(
              Image.asset(
                'assets/icons/Tab Item (1).png',
                width: 30,
                height: 30,
                color: _selectedIndex == 1
                    ? Colors.blue[500]
                    : Colors.grey[400],
              ),
              'Newsfeed',
              1,
            ),
            const SizedBox(width: 40), // Space for FAB
            _buildNavItem(
              Image.asset(
                'assets/icons/Tab Item (3).png',
                width: 30,
                height: 30,
                color: _selectedIndex == 2
                    ? Colors.blue[500]
                    : Colors.grey[400],
              ),
              'Chat',
              2,
            ),
            _buildNavItem(
              Image.asset(
                'assets/icons/Tab Item (4).png',
                width: 30,
                height: 30,
                color: _selectedIndex == 3
                    ? Colors.blue[500]
                    : Colors.grey[400],
              ),
              'Profile',
              3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(Widget iconWidget, String label, int index) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () => setState(() => _selectedIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon এর জায়গায় iconWidget ব্যবহার
          iconWidget,
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? Colors.blue[500] : Colors.grey[400],
              fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
