import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PostDetailPage extends StatelessWidget {
  final Map<String, dynamic> post;
  final String heroTag;

  const PostDetailPage({super.key, required this.post, required this.heroTag});

  @override
  Widget build(BuildContext context) {
    const double imageHeight = 300;

    final List<Map<String, dynamic>> ingredients = post['ingredientsList'] ?? [
      {'icon': Icons.rice_bowl, 'name': '米饭', 'amount': '1碗'},
      {'icon': Icons.podcasts, 'name': '土豆', 'amount': '1个'},
      {'icon': Icons.apple, 'name': '番茄', 'amount': '1个'},
    ];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        bottomNavigationBar: _buildBottomBar(post),
        body: CustomScrollView(
          slivers: [
            _buildSliverAppBar(post),
            SliverPadding(
              padding: const EdgeInsets.only(bottom: 60),
              sliver: SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildAuthorSection(post),
                      const SizedBox(height: 16),
                      _buildTitleSection(post),
                      const SizedBox(height: 16),
                      _buildTagRow(post),
                      const SizedBox(height: 16),

                      // ✅ 食材清单标题
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            '食材清单',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '加入购物车',
                            style: TextStyle(
                              color: Colors.blue.shade600,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // ✅ 食材列表
                      Column(
                        children: ingredients.map((ingredient) {
                          return _buildIngredientItem(
                            icon: ingredient['icon'],
                            name: ingredient['name'],
                            amount: ingredient['amount'],
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ SliverAppBar 这个是title 移动时显示的位置
  Widget _buildSliverAppBar(Map<String, dynamic> post) {
    const double imageHeight = 300;
    return SliverAppBar(
      pinned: true,
      stretch: true,
      expandedHeight: imageHeight,
      elevation: 0,
      backgroundColor: Colors.white,
      iconTheme: const IconThemeData(color: Colors.black),
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          final double percent =
              ((constraints.maxHeight - kToolbarHeight) /
                      (imageHeight - kToolbarHeight))
                  .clamp(0.0, 1.0);
          final bool isExpanded = percent > 0.4;

          return FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                Hero(
                  tag: heroTag,
                  child: Image.network(
                    post['image'],
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black38, Colors.transparent],
                    ),
                  ),
                ),
              ],
            ),
            titlePadding:
                const EdgeInsetsDirectional.only(start: 46, bottom: 16),
            title: AnimatedOpacity(
              opacity: isExpanded ? 0.0 : 1.0,
              duration: const Duration(milliseconds: 200),
              child: Text(
                post['title'] ?? '',
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ✅ 作者信息部分
  Widget _buildAuthorSection(Map<String, dynamic> post) {
    return Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundImage: NetworkImage(post['avatar']),
        ),
        const SizedBox(width: 10),
        Text(
          post['author'] ?? '佚名',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const Spacer(),
        OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            shape: const StadiumBorder(),
            side: const BorderSide(color: Colors.green),
            padding: const EdgeInsets.symmetric(horizontal: 12),
          ),
          child: const Text(
            '关注',
            style: TextStyle(color: Colors.green),
          ),
        ),
      ],
    );
  }

  // ✅ 标题与描述部分
  Widget _buildTitleSection(Map<String, dynamic> post) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          post['title'] ?? '未知菜谱',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          post['description'] ??
              "美味简单的番茄土豆焖饭，食材简单，分钟搞定，超适合上班族自带便当。",
          style: const TextStyle(color: Colors.black54),
        ),
      ],
    );
  }

  // ✅ 标签按钮行
  Widget _buildTagRow(Map<String, dynamic> post) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.access_time_outlined,
                    color: Colors.green, size: 20),
                const SizedBox(width: 4),
                Text(
                  post['duration'] ?? '10-30min',
                  style: const TextStyle(color: Colors.green, fontSize: 14),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.emoji_events_outlined,
                    color: Colors.green, size: 20),
                const SizedBox(width: 4),
                Text(
                  post['difficulty'] ?? '难度初级',
                  style: const TextStyle(color: Colors.green, fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ✅ 单个食材项
  Widget _buildIngredientItem({
    required IconData icon,
    required String name,
    required String amount,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade100, width: 1),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.grey.shade700, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(name, style: const TextStyle(fontSize: 16)),
          ),
          Text(amount,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
          const SizedBox(width: 16),
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ 底部栏
  Widget _buildBottomBar(Map<String, dynamic> post) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200, width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(20),
              child: Container(
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.centerLeft,
                child: const Text(
                  "留下你的想法",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ),
            ),
          ),
          _buildBottomIcon(Icons.remove_red_eye_outlined,
              post['viewCount'] ?? '4869'),
          _buildBottomIcon(Icons.star_outline, post['favoriteCount'] ?? '9885'),
          _buildBottomIcon(Icons.share, '分享'),
        ],
      ),
    );
  }

  Widget _buildBottomIcon(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.grey[600], size: 20),
          const SizedBox(height: 4),
          Text(text, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        ],
      ),
    );
  }
}
