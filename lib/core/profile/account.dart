import 'package:flutter/material.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  final List<Map<String, dynamic>> _profileItems = [
    {'icon': Icons.shopping_bag_outlined, 'title': 'Orders'},
    {'icon': Icons.badge_outlined, 'title': 'My Details'},
    {'icon': Icons.location_on_outlined, 'title': 'Delivery Address'},
    {'icon': Icons.credit_card_outlined, 'title': 'Payment Methods'},
    {'icon': Icons.confirmation_number_outlined, 'title': 'Promo Cord'},
    {'icon': Icons.notifications_none_outlined, 'title': 'Notifecations'},
    {'icon': Icons.help_outline, 'title': 'Help'},
    {'icon': Icons.info_outline, 'title': 'About'},
  ];

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF53B175); 
    const Color dividerColor = Color(0xFFE2E2E2);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 25),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Container(
                    width: 65,
                    height: 65,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image:AssetImage("assets/images/4.png"),

                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text(
                              'Ahmed essam',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                letterSpacing: 0.2,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(Icons.edit_outlined, color: primaryColor, size: 18),
                          ],
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'ahmed.essam@gmail.com',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            
            const Divider(color: dividerColor, height: 1, thickness: 1),

            Expanded(
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: _profileItems.length + 1, 
                separatorBuilder: (context, index) {
                  if (index < _profileItems.length) {
                    return const Divider(
                      color: dividerColor,
                      height: 1,
                      thickness: 1,
                    );
                  }
                  return const SizedBox.shrink();
                },
                itemBuilder: (context, index) {
                  if (index < _profileItems.length) {
                    final item = _profileItems[index];
                    return _buildProfileOption(
                      item['icon'] as IconData, 
                      item['title'] as String,
                    );
                  }

                  return Padding(
                    padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 30.0, bottom: 30.0),
                    child: Container(
                      height: 65,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F3F2), 
                        borderRadius: BorderRadius.circular(19),
                      ),
                      child: Stack(
                        children: [
                          const Positioned(
                            left: 25,
                            top: 0,
                            bottom: 0,
                            child: Icon(
                              Icons.logout,
                              color: primaryColor,
                              size: 24,
                            ),
                          ),
                          Center(
                            child: Text(
                              'Log Out',
                              style: TextStyle(
                                color: primaryColor,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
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

            Container(
              height: 75,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildBottomNavItem(Icons.storefront, 'Shop', false, primaryColor),
                  _buildBottomNavItem(Icons.search, 'Explore', false, primaryColor),
                  _buildBottomNavItem(Icons.shopping_cart_outlined, 'Cart', false, primaryColor),
                  _buildBottomNavItem(Icons.favorite_border, 'Favourite', false, primaryColor),
                  _buildBottomNavItem(Icons.person_outline, 'Account', true, primaryColor), // العنصر النشط
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  
  Widget _buildProfileOption(IconData icon, String title) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 4),
      leading: Icon(icon, color: Colors.black, size: 24),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.black,
        size: 16,
      ),
      onTap: () {
      },
    );
  }

  Widget _buildBottomNavItem(IconData icon, String label, bool isActive, Color primaryColor) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          color: isActive ? primaryColor : Colors.black,
          size: 26,
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
            color: isActive ? primaryColor : Colors.black,
          ),
        ),
      ],
    );
  }
}