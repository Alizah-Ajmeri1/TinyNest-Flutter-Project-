import 'package:flutter/material.dart';
class AboutUsScreen extends StatelessWidget {
  AboutUsScreen({super.key});
  final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: primaryPink),
        title: Text(
          "About Us",
          style: TextStyle(
            color: primaryPink,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 10),
              // ================= HERO CARD =================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  gradient: LinearGradient(
                    colors: [
                      primaryPink,
                      const Color(0xffffa6bf),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: primaryPink.withOpacity(0.25),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    )
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      height: 70,
                      width: 70,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.storefront,
                        color: Colors.white,
                        size: 35,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Welcome to TinyNest",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Safe • Soft • Trusted Baby Products",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ================= DESCRIPTION CARD =================
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    )
                  ],
                ),
                child: const Text(
                  "We provide premium quality baby products with love and care. "
                  "Our mission is to make parenting easier by delivering safe, soft, and affordable products at your doorstep. "
                  "We focus on trust, quality, and customer satisfaction.",
                  style: TextStyle(
                    color: Colors.black54,
                    height: 1.6,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 25),

              // ================= FEATURES =================
              Row(
                children: [
                  Expanded(child: featureCard(Icons.verified, "Trusted", Colors.green)),
                  const SizedBox(width: 10),
                  Expanded(child: featureCard(Icons.local_shipping, "Fast Delivery", Colors.blue)),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  Expanded(child: featureCard(Icons.thumb_up, "Quality", Colors.orange)),
                  const SizedBox(width: 10),
                  Expanded(child: featureCard(Icons.support_agent, "Support", Colors.purple)),
                ],
              ),

              const SizedBox(height: 25),

              // ================= CONTACT CARD =================
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    )
                  ],
                ),
                child: Column(
                  children: [
                    infoRow(Icons.location_on, "Karachi, Pakistan"),
                    const Divider(height: 20),
                    infoRow(Icons.email, "support@babyshop.com"),
                    const Divider(height: 20),
                    infoRow(Icons.phone, "03XX-XXXXXXX"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= FEATURE CARD =================
  Widget featureCard(IconData icon, String title, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
          )
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          )
        ],
      ),
    );
  }

  // ================= INFO ROW =================
  Widget infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: primaryPink),
        const SizedBox(width: 12),
        Text(
          text,
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}