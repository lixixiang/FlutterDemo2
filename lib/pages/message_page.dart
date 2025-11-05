import 'dart:async';

import 'package:flutter/material.dart';

import 'detail/RecommendDetailPage.dart';

/// 消息页面组件（含顶部搜索和轮播广告）
class MessagePage extends StatefulWidget {
  const MessagePage({super.key});

  @override
  State<StatefulWidget> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  // 1. 网络广告图片集合
  final List<String> bannerImages = [
    'https://picsum.photos/id/292/800/300', // 广告图1
    'https://picsum.photos/id/431/800/300', // 广告图2
    'https://picsum.photos/id/225/800/300', // 广告图3
    'https://picsum.photos/id/488/800/300', // 广告图4
  ];

  // 2. 分类入口数据（图标+文字）
  final List<Map<String, dynamic>> sortItems = [
    {'icon': Icons.fastfood, 'text': '早餐'},
    {'icon': Icons.lunch_dining, 'text': '家常菜'},
    {'icon': Icons.cake, 'text': '甜点'},
    {'icon': Icons.local_drink, 'text': '饮品'},
    {'icon': Icons.restaurant, 'text': '主食'},
    {'icon': Icons.icecream, 'text': '冰品'},
    {'icon': Icons.emoji_food_beverage, 'text': '烘焙'},
    {'icon': Icons.food_bank, 'text': '素食'},
    {'icon': Icons.takeout_dining, 'text': '小吃'},
    {'icon': Icons.more_horiz, 'text': '更多'},
  ];

  // 热门推荐数据
  final List<Map<String, dynamic>> hotRecommendItems = [
    {
      'id': 1,
      'imageUrl': 'https://picsum.photos/id/292/400/300', // 面条图片
      'author': '姜小厨',
      'tag': '老汤',
      'desc': '10分钟搞定的金牌阳春面，小白也能入门。',
    },
    {
      'id': 2,
      'imageUrl': 'https://picsum.photos/id/431/400/300', // 菜品图片
      'author': '黄大厨',
      'tag': '老菜',
      'desc': '一人食，也可以很精致，简单的一人食。',
    },
    {
      'id': 3,
      'imageUrl': 'https://picsum.photos/id/431/400/300', // 菜品图片
      'author': '黄大厨',
      'tag': '老菜',
      'desc': '一人食，也可以很精致，简单的一人食。',
    },
    {
      'id': 4,
      'imageUrl': 'https://picsum.photos/id/431/400/300', // 菜品图片
      'author': '黄大厨',
      'tag': '老菜',
      'desc': '一人食，也可以很精致，简单的一人食。',
    },
    {
      'id': 5,
      'imageUrl': 'https://picsum.photos/id/431/400/300', // 菜品图片
      'author': '黄大厨',
      'tag': '老菜',
      'desc': '一人食，也可以很精致，简单的一人食。',
    },
  ];

  // 3. 轮播控制器
  final PageController _bannerController = PageController(initialPage: 0);
  int _currentBannerIndex = 0; // 当前显示的广告索引
  late Timer _bannerTimer; // 自动轮播定时器

  @override
  void initState() {
    super.initState();
    _startBannerTimer(); // 初始化自动轮播
  }

  // 启动自动轮播定时器（3秒切换一次）
  void _startBannerTimer() {
    _bannerTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (!_bannerController.hasClients) return; // 控制器未就绪不滚动

      // 无缝衔接滚动
      int nextPage = _currentBannerIndex + 1;

      // 如果是最后一页，瞬间跳回第一页（不动画），再动画滑到第二页
      if (nextPage >= bannerImages.length) {
        _bannerController.jumpToPage(0);
        nextPage = 1;
      }

      setState(() {
        _currentBannerIndex = nextPage;
      });

      _bannerController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _bannerTimer.cancel(); // 销毁定时器
    _bannerController.dispose(); // 销毁控制器
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFEEEEEE);
    return Scaffold(
      backgroundColor: primaryColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTopBackground(), // 顶部背景+搜索框
            const SizedBox(height: 8), // 搜索框与广告区间距
            _buildBanner(), // 轮播广告区
            const SizedBox(height: 2),
            _buildSort(),
            // 4️⃣ 热门推荐区域
            _buildHotRecommend(context),
          ],
        ),
      ),
    );
  }

  // 顶部背景区域（包含搜索框）
  Widget _buildTopBackground() {
    return Container(
      color: const Color(0x8CD8ECDD), // 顶部背景色（浅绿透明）
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16, // 适配状态栏
        left: 16,
        right: 16,
        bottom: 8,
      ),
      child: _buildHeader(), // 嵌入搜索框
    );
  }

  // 搜索框组件
  Widget _buildHeader() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        children: [
          SizedBox(width: 12),
          Icon(Icons.search, color: Colors.grey),
          SizedBox(width: 8),
          Text(
            '搜索美食、饮品、甜点等',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
        ],
      ),
    );
  }

  // 轮播广告区域（核心实现）
  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
      child: Column(
        children: [
          // 轮播图片容器
          Container(
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[200], // 加载占位背景
            ),
            child: PageView.builder(
              controller: _bannerController,
              itemCount: bannerImages.length,
              onPageChanged: (index) {
                // 手动滑动时更新索引
                setState(() => _currentBannerIndex = index);
              },
              itemBuilder: (context, index) {
                final realIndex = index % bannerImages.length; // 循环索引
                // 构建单张广告图
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    bannerImages[index],
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    // 加载错误占位
                    errorBuilder: (context, error, stack) => Container(
                      color: Colors.grey[200],
                      child: const Icon(
                        Icons.image_not_supported,
                        color: Colors.grey,
                      ),
                    ),
                    // 加载中占位
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return Container(
                        color: Colors.grey[200],
                        child: const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // 3️⃣ 分类入口（功能按钮网格）
  Widget _buildSort() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
      // top:4 比默认更靠上（可改为0或负数进一步上移）
      child: GridView.count(
        shrinkWrap: true,
        //让GridView自适应内容高度，避免因GridView默认占满父容器导致的布局错乱。
        crossAxisCount: 5,
        //强制每行显示 5 个分类项，符合 “两行五列” 的布局需求。
        mainAxisSpacing: 1,
        crossAxisSpacing: 1,
        physics: const NeverScrollableScrollPhysics(),
        //禁止网格自身滚动（因为外层已有SingleChildScrollView）
        // 禁止网格自身滚动
        childAspectRatio: 1,
        //调整宽高比，确保图标和文字有足够空间展示，不拥挤。
        // 宽高比（控制每个网格项的形状，值越小越“高”）
        children: sortItems.map((item) {
          // 循环渲染每个分类项（图标+文字）
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0x8CD8ECDD),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  item['icon'],
                  color: const Color(0xFF4CAF50),
                  size: 22,
                ),
              ),
              Text(
                item['text'],
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black87,
                  fontWeight: FontWeight.w400,
                ),
                maxLines: 1, // 防止文字过长换行
                overflow: TextOverflow.ellipsis,
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  // 4️⃣ 热门推荐区域
  Widget _buildHotRecommend(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16), // 整体内边距
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '热门推荐',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12), // 标题与卡片间距
          //横向卡片列表（可滑动，适配小屏幕）
          SingleChildScrollView(
            scrollDirection: Axis.horizontal, // 水平滚动
            child: Row(
              children: hotRecommendItems.map((item) {
                return _buildRecommendCard(item, context);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // 单个推荐卡片组件
  Widget _buildRecommendCard(Map<String, dynamic> item, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RecommendDetailPage(item: item),
          ),
        );
      },
      child: Container(
        width: 180, //卡片宽度
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey[200]!, //阴影颜色
              blurRadius: 4, // 阴影模糊度
              offset: const Offset(0, 2), // 阴影偏移（下方向）
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // 内容左对齐
          children: [
            Hero(
              tag: 'recommendImage${item['id']}',
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                // 顶部圆角
                child: Image.network(
                  item['imageUrl'],
                  width: double.infinity,
                  height: 220, // 图片高度
                  fit: BoxFit.cover, // 图片填充方式
                  errorBuilder: (context, error, stack) => Container(
                    color: Colors.grey[200],
                    height: 120,
                    child: const Icon(
                      Icons.image_not_supported,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
            ),
            //卡片图片
            const SizedBox(height: 8), // 图片与文字间距
            // 作者+标签
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Text(
                    item['author'],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0x8CD8ECDD),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      item['tag'],
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF4CAF50),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            // 描述文字
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                item['desc'],
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  height: 1.2, // 行高（紧凑显示）
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 12), //底部
          ],
        ),
      ),
    );
  }
}
