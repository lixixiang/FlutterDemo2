import 'package:flutter/material.dart';
import 'package:flutterdemo2/pages/detail/DetailPage.dart';

class Home2Page extends StatelessWidget {
  const Home2Page({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFFF7A45);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildSearchBar(),
            _buildCategories(),
            const SizedBox(height: 12),
            _buildHotActivities(primaryColor),
            const SizedBox(height: 20),
            _buildTodayRecommendation(context, primaryColor),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            '美好生活从此开始。',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: const [
            Icon(Icons.search, color: Colors.grey, size: 18),
            SizedBox(width: 8),
            Text(
              '搜索菜谱、食材、用户等',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategories() {
    final List<Map<String, dynamic>> categories = [
      {'icon': Icons.coffee, 'text': '清粥分类'},
      {'icon': Icons.cookie, 'text': '家庭烘焙'},
      {'icon': Icons.breakfast_dining, 'text': '早餐专区'},
      {'icon': Icons.card_giftcard, 'text': '签到领币'},
      {'icon': Icons.fastfood, 'text': '健康餐'},
      {'icon': Icons.lunch_dining, 'text': '家常菜'},
      {'icon': Icons.dinner_dining, 'text': '晚餐推荐'},
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: categories.map((category) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFF0E6),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      category['icon'],
                      color: const Color(0xFFFF7A45),
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    category['text'],
                    style: const TextStyle(fontSize: 12, color: Colors.black87),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildHotActivities(Color primaryColor) {
    const orangeColor = Color(0xFFFF7A45);
    const greenColor = Color(0xFF36D399);
    const cardRadius = 12.0;
    const cardSpacing = 12.0;

    final List<Map<String, dynamic>> activities = [
      {
        'title': '健康饮食日记',
        'subtitle': '吃出好身材',
        'buttonText': '进行中',
        'buttonColor': orangeColor,
        'imageUrl': 'https://picsum.photos/id/292/600/400',
      },
      {
        'title': '大厨私教课',
        'subtitle': '免费体验',
        'buttonText': '立即申请',
        'buttonColor': greenColor,
        'imageUrl': 'https://picsum.photos/id/431/300/200',
      },
      {
        'title': '厨艺首秀',
        'subtitle': '分享有礼',
        'buttonText': '立即申请',
        'buttonColor': greenColor,
        'imageUrl': 'https://picsum.photos/id/493/300/200',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "热门活动",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: cardSpacing),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 4,
                child: _buildLargeCard(activities[0]),
              ),
              const SizedBox(width: cardSpacing),
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    _buildSmallCard(activities[1]),
                    const SizedBox(height: cardSpacing),
                    _buildSmallCard(activities[2]),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLargeCard(Map<String, dynamic> data) {
    return Container(
      height: 240,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              data['imageUrl'],
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrack) {
                return Container(color: Colors.grey[100]);
              },
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [Colors.black26, Colors.black45],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data['title'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  data['subtitle'],
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: data['buttonColor'],
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    data['buttonText'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmallCard(Map<String, dynamic> data) {
    return Container(
      height: 114,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              data['imageUrl'],
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrack) {
                return Container(color: Colors.grey[100]);
              },
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [Colors.black26, Colors.black45],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data['title'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  data['subtitle'],
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: data['buttonColor'],
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    data['buttonText'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodayRecommendation(BuildContext context, Color primaryColor) {
    final List<Map<String, dynamic>> recommendations = [
      {
        'image': 'https://picsum.photos/id/225/300/300',
        'title': '12月20日-今天吃什么',
        'hasSpoon': true,
      },
      {
        'image': 'https://picsum.photos/id/488/300/300',
        'title': '滋阴润肺，居家暖冬必备',
        'hasSpoon': false,
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                '今日推荐',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                '12月20日·今日吃什么',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Column(
            children: recommendations.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildRecommendationCard(
                  imageUrl: item['image'],
                  title: item['title'],
                  hasSpoon: item['hasSpoon'],
                  primaryColor: primaryColor,
                  context: context,
                  list:recommendations,
                ),
              );
            }).toList(),
          )
        ],
      ),
    );
  }

  // 🎯 核心修复：完整的 _buildRecommendationCard 方法
  Widget _buildRecommendationCard({
    required String imageUrl,
    required String title,
    required bool hasSpoon,
    required Color primaryColor,
    required BuildContext context,
    required List<Map<String, dynamic>> list,
  }) {
    return GestureDetector(
      onTap: () {
        // 获取当前标题在列表中的索引
        final initialIndex = list.indexWhere((
            item) => item['title'] == title);

        Navigator.push(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 500), // 动画时长
            reverseTransitionDuration: const Duration(milliseconds: 500),
            pageBuilder: (context, animation, secondaryAnimation) {
              return DetailPage(
                initialTitle: title, // 传入当前点击的标题
                allRecommendations: list, // 传入所有数据用于切换
                initialIndex: initialIndex >= 0 ? initialIndex : 0, // 传入当前索引
              );
            },
            // 禁用页面默认动画，只保留Hero动画
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                  opacity: animation, // 轻微淡入，增强层次感（可选但推荐）
                  child: child, );
            },
          ),
        );
      },
      child: Container(
        width: double.infinity,
        height: 160,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: const Color(0xFFF9F9F9),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Stack(
          children: [
            // 图片部分（无需Hero，仅标题过渡）
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrack) =>
                    Container(color: Colors.grey[100]),
              ),
            ),
            // 半透明遮罩
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [Colors.black12, Colors.black38],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            // 卡片标题的Hero（过渡的源头）
            Positioned(
              left: 16,
              bottom: 16,
              // 关键：包裹SizedBox固定宽高，确保动画起点稳定
              child: SizedBox(
                width: MediaQuery.of(context).size.width - 32, // 减去左右内边距
                child: Hero(
                  tag: 'title_$title', // 唯一标签，与详情页严格一致
                  child: Material(
                    color: Colors.transparent,
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        // 固定文字样式，避免过渡中样式突变
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // 勺子图标（按需显示）
            if (hasSpoon)
              Positioned(
                right: 16,
                bottom: 16,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                      Icons.restaurant_menu, color: Colors.white, size: 18),
                ),
              ),
          ],
        ),
      ),
    );
  }
}