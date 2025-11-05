import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutterdemo2/pages/detail/PostDetailPage.dart';

/// 分类页面示例：显示一个简单的 GridView（模拟分类入口）
class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<CategoryPage> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  // 选中颜色：#34C759
  final Color activeGreen = const Color(0xFF34C759);
  final Color inactiveGray = const Color(0xFF9B9B9B);

  // 分类入口（使用 Flutter Icon）
  final List<Map<String, dynamic>> _categories = [
    {'icon': Icons.card_travel, 'text': '秀旅行'},
    {'icon': Icons.photo_camera, 'text': '秀好物'},
    {'icon': Icons.restaurant, 'text': '秀三餐'},
  ];

  // 热门话题数据（示例）
  final List<String> _topics = ['下午茶时光', '煮饭小技巧', '轻食大作战', '甜品会上头'];

  // 瀑布流数据（示例）
  final List<Map<String, dynamic>> _posts = List.generate(10, (index) {
    return {
      'image': 'https://picsum.photos/seed/${index + 1}/400/300',
      'title': index % 2 == 0 ? '吃货的下午茶，甜食的诱惑无法阻挡' : '一个人食，也可以很精致，简单的一人餐让人满足',
      'author': index % 3 == 0 ? '三层花枝' : '青蔬食味',
      'likes': 120 + index * 3,
    };
  });

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // 切换 Page（点击 Tab 时）
  void _onTapTab(int idx) {
    setState(() => _currentIndex = idx);
    _pageController.animateToPage(
      idx,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  // PageView 滑动时更新 Tab
  void _onPageChanged(int idx) {
    setState(() => _currentIndex = idx);
  }

  @override
  Widget build(BuildContext context) {
    // 全页内边距
    const double horizontalPadding = 16;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // 顶部 Tab 行（左侧 Tab，右侧发布按钮）
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 12,
              ),
              child: Row(
                children: [
                  // Tabs (left aligned)
                  GestureDetector(
                    onTap: () => _onTapTab(0),
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 220),
                      style: TextStyle(
                        fontSize: _currentIndex == 0 ? 18 : 14,
                        color: _currentIndex == 0 ? activeGreen : inactiveGray,
                        fontWeight: _currentIndex == 0
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                      child: const Text('精选'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () => _onTapTab(1),
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 220),
                      style: TextStyle(
                        fontSize: _currentIndex == 1 ? 18 : 14,
                        color: _currentIndex == 1 ? activeGreen : inactiveGray,
                        fontWeight: _currentIndex == 1
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                      child: const Text('最新'),
                    ),
                  ),

                  const Spacer(),

                  // 发布按钮（右侧）
                  GestureDetector(
                    onTap: () {
                      // TODO: 发布逻辑
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(const SnackBar(content: Text('点击发布')));
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.grey.shade300),
                        color: Colors.white,
                      ),
                      child: const Text('发布', style: TextStyle(fontSize: 14)),
                    ),
                  ),
                ],
              ),
            ),

            // 分割线
            Container(height: 1, color: Colors.grey.shade100),

            // PageView 区域
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                children: [
                  _buildTabContent(
                    horizontalPadding,
                    context,
                    isFeatured: true,
                  ),
                  _buildTabContent(
                    horizontalPadding,
                    context,
                    isFeatured: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 每个 Tab 的内容页（复用）
  Widget _buildTabContent(
    double pad,
    BuildContext context, {
    required bool isFeatured,
  }) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: pad, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 三个入口按钮（秀旅行 / 秀好物 / 秀三餐）
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _categories.map((cat) {
                return Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 20,
                          child: Icon(cat['icon'], color: activeGreen),
                        ),
                        const SizedBox(height: 8),
                        Text(cat['text'], style: const TextStyle(fontSize: 13)),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 18),

            // 热门话题 标题
            const Text(
              '热门话题',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // 话题 Wrap 卡片
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _topics.map((t) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade100),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.tag, size: 16, color: Colors.grey.shade600),
                      const SizedBox(width: 6),
                      Text('#$t', style: const TextStyle(fontSize: 13)),
                    ],
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 18),

            // 瀑布流标题（可自定义）
            const Text(
              '推荐内容',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Masonry 瀑布流（2 列）
            MasonryGridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              itemCount: _posts.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final post = _posts[index];
                return _buildPostCard(context, post, index);
              },
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // 单张卡片（瀑布流项）
  Widget _buildPostCard(
    BuildContext context,
    Map<String, dynamic> post,
    int index,
  ) {
    // 用唯一 tag（推荐使用 id 或 index）
    final heroTag = 'postImage_$index';
    // 点击跳转到详情页，并传入 post 与 heroTag
  post['avatar'] = 'https://picsum.photos/seed/a${post['author']}/40/40';

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => PostDetailPage(post: post, heroTag: heroTag),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ 图片部分（增加默认背景和加载失败处理）
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Hero(
                tag: heroTag,
                child: Image.network(
                  post['image'],
                  width: double.infinity,
                  height: (100 + (post['title'].length % 3) * 40).toDouble(),
                  fit: BoxFit.cover,
                  // 👇 增加加载占位符和错误时的默认背景
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      height: (100 + (post['title'].length % 3) * 40)
                          .toDouble(),
                      color: Colors.grey.shade200,
                      child: const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: (100 + (post['title'].length % 3) * 40)
                          .toDouble(),
                      color: Colors.grey.shade300,
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported,
                          color: Colors.grey,
                          size: 40,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post['title'],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 12,
                        backgroundImage: NetworkImage(
                         post['avatar'],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          post['author'],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(
                            Icons.favorite_border,
                            size: 16,
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${post['likes']}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
