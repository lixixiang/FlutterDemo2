import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart'; // 需在pubspec.yaml添加依赖

/// 美食食谱类应用首页
/// 包含黄色导航栏、轮播图、分类入口、热门活动、学堂精选等模块
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 轮播图数据
  final List<String> _bannerImages = [
    'https://picsum.photos/id/292/800/300', // 本周人气家常菜轮播图
    'https://picsum.photos/id/431/800/300', // 其他轮播图（示例）
    'https://picsum.photos/id/292/800/300', // 本周人气家常菜轮播图
    'https://picsum.photos/id/431/800/300', // 其他轮播图（示例）
    'https://picsum.photos/id/292/800/300', // 本周人气家常菜轮播图
    'https://picsum.photos/id/431/800/300', // 其他轮播图（示例）
  ];

// 2. 轮播图区域 - 画廊模式
  final CarouselController _controller = CarouselController();
  int _currentIndex = 0;

  // 分类图标数据
  final List<Map<String, dynamic>> _categories = [
    {'icon': Icons.cookie, 'text': '面包', 'color': 0xFFFF9E6D},
    {'icon': Icons.cake, 'text': '甜点', 'color': 0xFFFF6B8B},
    {'icon': Icons.fastfood, 'text': '中式面点', 'color': 0xFF6B9BFF},
    {'icon': Icons.lunch_dining, 'text': '特色小吃', 'color': 0xFF9D6BFF},
    {'icon': Icons.restaurant, 'text': '家常菜', 'color': 0xFF6BCCFF},
    {'icon': Icons.icecream, 'text': '蛋糕', 'color': 0xFFFFD16B},
    {'icon': Icons.local_drink, 'text': '饮品', 'color': 0xFF6BFFA5},
    {
      'icon': Icons.baby_changing_station,
      'text': '宝宝辅食',
      'color': 0xFF6B9BFF
    },
  ];

  // 热门活动数据
  final List<Map<String, dynamic>> _hotActivities = [
    {
      'image': 'https://picsum.photos/id/225/400/200',
      'title': '2020中国家庭料理大赛',
      'status': '进行中'
    },
    {
      'image': 'https://picsum.photos/id/488/400/200',
      'title': '浓情五月，为妈妈做一顿饭',
      'status': '进行中'
    }
  ];

  // 学堂精选数据
  final List<Map<String, dynamic>> _courseList = [
    {
      'image': 'https://picsum.photos/id/291/300/300',
      'title': '6款火爆亚洲的奶油天堂面包（原味/抹茶味...',
      'collect': '1000+',
    },
    {
      'image': 'https://picsum.photos/id/431/300/300',
      'title': '蛋黄酥升级版！4款销量NO.1霸王酥',
      'collect': '1000+',
    },
    {
      'image': 'https://picsum.photos/id/493/300/300',
      'title': '创意儿童餐，简单又营养，学会了宝宝爱吃...',
      'collect': '4.8W',
      'author': '楚妈的厨房',
    },
    {
      'image': 'https://picsum.photos/id/225/300/300',
      'title': '非常好吃的一款饼干，甜度进行了调整，用海藻糖代替...',
      'collect': '4.2W',
      'author': '厨神小云',
    },
    {
      'image': 'https://picsum.photos/id/429/300/300',
      'title': '好像没有比这更简单的饼干做法了吧~ 哈哈。试过总想吃...',
      'collect': '3.7W',
      'author': '宝妹',
    },
    {
      'image': 'https://picsum.photos/id/488/300/300',
      'title': '很多小伙伴是刚接触做饭，做出来的味道可能不太满意...',
      'collect': '3.9W',
      'author': '芬姐',
    },
  ];

  // 学堂标签数据
  final List<String> _courseTags = [
    '精选', '新手', '夏日必做', '网红', '亲子', '易做', '家常'
  ];

  @override
  Widget build(BuildContext context) {
    // 主色调（黄色系，匹配设计图顶部导航）
    const primaryColor = Color(0xFFFFCC00);
    // 辅助色（橙色，用于强调）
    const accentColor = Color(0xFFFF7A45);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. 顶部黄色导航栏
            Container(
              // 高度与原导航栏一致，确保内容对齐
              height: 64,
              color: primaryColor,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  // 汉堡菜单图标
                  const Icon(Icons.menu, color: Colors.black87),
                  const SizedBox(width: 12),
                  // 搜索框 （Expanded使组件占满剩余空间）
                  Expanded(
                    child: Container(
                      height: 36,
                      // 搜索框样式（白色背景+圆角18dp）
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      // 搜索框内边距（左右12dp）
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row( // 搜索框内容（图标+文字横向排列）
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
                  ),
                  const SizedBox(width: 12), // 搜索框与签到图标间距（12dp）
                  // 签到图标
                  const Icon(Icons.card_giftcard, color: Colors.black87),  // 签到图标（礼物图标，黑色87%透明度）
                  const SizedBox(width: 16),  // 签到图标与通知图标间距（16dp）
                  // 通知图标
                  const Icon(Icons.notifications, color: Colors.black87),  // 通知图标（铃铛图标，黑色87%透明度）
                ],
              ),
            ),

            // 2. 轮播图区域（使用CarouselSlider插件实现）
            Padding(
              // 轮播图顶部与导航栏的间距（20dp）
              padding: const EdgeInsets.only(top: 20.0),
              child: CarouselSlider.builder(// 轮播图构建器（通过builder方式高效生成轮播项）
                  itemCount: _bannerImages.length,   // 轮播图数量（与数据源长度一致）
                  options: CarouselOptions(   // 轮播图配置参数
                      height: 160,         // 轮播图高度（160dp）
                      enlargeCenterPage: true, // 中间项放大效果（突出当前显示的轮播图）
                      viewportFraction: 0.7,   // 可见区域比例（0.7表示轮播图占屏幕宽度的70%）
                      autoPlay: true,  // 自动播放
                      autoPlayInterval: const Duration(seconds: 3),  // 自动播放间隔（3秒）
                      onPageChanged: (index, reason) {      // 页面切换时的回调（更新当前索引）
                        setState(() {
                          _currentIndex = index;   // 刷新UI，更新当前轮播索引
                        });
                      }
                  ),
                  itemBuilder: (context, index, realIndex) { // 构建每个轮播项（参数：上下文、当前索引、真实索引）
                    return GestureDetector( // 轮播项点击区域（GestureDetector处理点击事件）
                      onTap: () {}, // 点击事件（此处为空，实际项目可添加跳转逻辑）
                      child: ClipRRect(  // 轮播图圆角处理（ClipRRect裁剪圆角）
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          _bannerImages[index],
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    );
                  }
              ),
            ),

            // 3. 分类图标区域（8个图标，2行4列）- 调整上下间距，更紧凑
            Padding(
              // 内边距（左右8dp，上下16dp，控制网格与其他区域间距）
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
              // 网格布局（GridView.count按列数排列）
              child: GridView.count(
                shrinkWrap: true, // 收缩包裹内容（避免网格高度无限延伸）
                physics: const NeverScrollableScrollPhysics(), // 禁止网格内部滚动（由外层SingleChildScrollView控制）
                crossAxisCount: 4,   // 每行显示4个图标
                childAspectRatio: 1.2,   // 子组件宽高比（1.2表示宽度:高度=1:1.2，纵向稍长）
                crossAxisSpacing: 2,   // 列之间的间距（2dp）
                mainAxisSpacing: 0.5,  // 行之间的间距（0.5dp，紧凑布局）
                children: _categories.map((category) {   // 网格子组件（通过map遍历分类数据生成）
                  return _buildCategoryItem(   // 调用自定义方法构建每个分类图标项
                    icon: category['icon'], // 图标
                    text: category['text'], // 文字
                    color: Color(category['color']),// 颜色
                  );
                }).toList(),
              ),
            ),

            // 4. 热门活动区域
            Padding(
              // 内边距（左右16dp，与屏幕边缘保持距离）
              padding: const EdgeInsets.symmetric(horizontal: 16),
              // 纵向排列活动标题和内容
              child: Column(
                // 子组件左对齐（标题和内容靠左）
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 活动标题栏（标题+更多按钮横向排列）
                  Row(
                    // 两端对齐（标题居左，更多按钮居右）
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      // 活动标题（18dp，粗体）
                      Text(
                        '热门活动',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      // 更多按钮（灰色，14dp）
                      Text(
                        '更多 >',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  // 标题与活动卡片间距（12dp）
                  const SizedBox(height: 12),
                  // 活动卡片列表（2个并排）
                  Row(
                    // 遍历活动数据生成卡片
                    children: _hotActivities.map((activity) {
                      // 每个卡片占一半宽度（Expanded平均分配空间）
                      return Expanded(
                        child: Padding(
                          // 卡片之间的横向间距（左右4dp）
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: _buildActivityCard(
                            imageUrl: activity['image'],// 图片
                            title: activity['title'],// 标题
                            status: activity['status'], // 状态
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 5. 学堂精选区域（修正括号后）
            Padding(
              // 内边距（左右16dp，与屏幕边缘保持距离）
              padding: const EdgeInsets.symmetric(horizontal: 16),
              // 纵向排列学堂标题、顶部课程、标签栏和课程列表
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 学堂标题栏
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        '学堂精选',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '我的课程',
                        style: TextStyle(
                          color: accentColor,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // 学堂标题栏（标题+我的课程按钮横向排列）
                  Row(
                    // 内边距（左右16dp，与屏幕边缘保持距离）
                    children: [
                      // 第一个课程
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: _buildCourseTopCard(
                            imageUrl: _courseList[0]['image'],
                            title: _courseList[0]['title'],
                            collect: _courseList[0]['collect'],
                          ),
                        ),
                      ),
                      // 第二个课程
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: _buildCourseTopCard(
                            imageUrl: _courseList[1]['image'],
                            title: _courseList[1]['title'],
                            collect: _courseList[1]['collect'],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // 核心修改：TabBar + TabBarView 实现标签联动（移除了旧的标签栏代码）
                  DefaultTabController(
                    length: _courseTags.length,
                    child: Column(
                      children: [
                        // 1. 标签栏（TabBar）- 左对齐且可滑动
                        TabBar(
                          tabAlignment: TabAlignment.start, // 关键：标签左对齐
                          isScrollable: true, // 支持横向滚动（必须保留，否则标签会挤压）
                          labelPadding: const EdgeInsets.symmetric(horizontal: 12),
                          // 选中/未选中样式（保持不变）
                          labelStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          unselectedLabelStyle: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                          // 底部指示器（保持不变）
                          indicator: UnderlineTabIndicator(
                            borderSide: BorderSide(
                              color: accentColor,
                              width: 3,
                            ),
                            insets: const EdgeInsets.symmetric(horizontal: 8),
                          ),
                          tabs: _courseTags.map((tag) => Tab(text: tag)).toList(),
                        ),

                        // 2. 内容区域（TabBarView）- 支持左右滑动切换
                        SizedBox(
                          height: 480,
                          child: TabBarView(
                            // 滑动切换时的动画曲线（可选，增强体验）
                            physics: const BouncingScrollPhysics(),
                            children: _courseTags.map((tag) {
                              // 筛选逻辑保持不变
                              List<Map<String, dynamic>> filteredCourses;
                              if (tag == '亲子') {
                                filteredCourses = _courseList.sublist(2).where((course) =>
                                course['title'].contains('儿童') || course['title'].contains('宝宝')
                                ).toList();
                              } else if (tag == '新手') {
                                filteredCourses = _courseList.sublist(2).where((course) =>
                                course['title'].contains('简单') || course['title'].contains('易做')
                                ).toList();
                              } else {
                                filteredCourses = _courseList.sublist(2);
                              }

                              // 课程网格布局（保持不变）
                              return GridView.count(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 16,
                                childAspectRatio: 0.9,
                                children: filteredCourses.map((course) {
                                  return _buildCourseCard(
                                    imageUrl: course['image'],
                                    title: course['title'],
                                    collect: course['collect'],
                                    author: course['author'],
                                  );
                                }).toList(),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

// 构建分类图标项
  Widget _buildCategoryItem({
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Column(
      children: [
        // 圆形图标背景
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(28), // 圆形
          ),
          child: Icon(icon, color: color, size: 26),
        ),
        const SizedBox(height: 8),
        // 分类文字
        Text(
          text,
          style: const TextStyle(fontSize: 12, color: Colors.black87),
        ),
      ],
    );
  }

// 构建热门活动卡片
  Widget _buildActivityCard({
    required String imageUrl,
    required String title,
    required String status,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 活动图片
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            imageUrl,
            width: double.infinity,
            height: 120,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 8),
        // 活动标题
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        // 活动状态
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
          decoration: BoxDecoration(
            color: const Color(0xFFFF7A45).withOpacity(0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            status,
            style: const TextStyle(
              color: Color(0xFFFF7A45),
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

// 构建学堂顶部课程卡片（带播放按钮）
  Widget _buildCourseTopCard({
    required String imageUrl,
    required String title,
    required String collect,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 课程图片（带播放按钮）
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl,
                width: double.infinity,
                height: 140,
                fit: BoxFit.cover,
              ),
            ),
            // 播放按钮
            Positioned(
              right: 8,
              bottom: 8,
              child: Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                    Icons.play_arrow, color: Colors.white, size: 18),
              ),
            ),
            // 收藏数
            Positioned(
              left: 8,
              bottom: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '$collect 收藏',
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // 课程标题
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

// 构建课程标签（已被TabBar替代，保留方法不影响）
  Widget _buildCourseTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.black87,
          fontSize: 14,
        ),
      ),
    );
  }

// 构建课程列表卡片
  Widget _buildCourseCard({
    required String imageUrl,
    required String title,
    required String collect,
    required String author,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 课程图片
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            imageUrl,
            width: double.infinity,
            height: 120,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 8),
        // 课程标题
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        // 作者和收藏数
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              author,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
            Text(
              collect,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }
}