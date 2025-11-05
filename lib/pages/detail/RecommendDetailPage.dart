import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RecommendDetailPage extends StatefulWidget {
  final Map<String, dynamic> item;

  const RecommendDetailPage({super.key, required this.item});

  @override
  State<RecommendDetailPage> createState() => _RecommendDetailPageState();
}

class _RecommendDetailPageState extends State<RecommendDetailPage> {
  //_isScrolled 就是一个标志位，类似 Android 中 CollapsingToolbarLayout 的 onOffsetChanged 回调，用来判断是否滑动超过一定高度。
  bool _isScrolled = false;
  //2️⃣ 状态管理和状态栏
  void _updateStatusBar({required bool isLight}) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // 透明状态栏
        // Android 图标颜色（始终黑色）
        statusBarIconBrightness: isLight ? Brightness.light : Brightness.dark,
        // iOS 背景亮度（始终对应黑色图标）
        statusBarBrightness: isLight ? Brightness.dark : Brightness.light,
      ),
    );
  }
 //3️⃣ 初始化状态栏
  @override
  void initState() {
    super.initState();
    _updateStatusBar(isLight: true); // 初始即为黑色图标
  }

  @override
  Widget build(BuildContext context) {
    final triggerHeight = 300.0; // AppBar 展开高度
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        //4️⃣ 滑动监听
        body: NotificationListener<ScrollNotification>(
          onNotification: (scrollInfo) {
            // 仅控制是否需要阴影等其他效果，不改变颜色
            if (scrollInfo.metrics.pixels >= triggerHeight && !_isScrolled) {
              setState(() => _isScrolled = true);
            } else if (scrollInfo.metrics.pixels < triggerHeight && _isScrolled) {
              setState(() => _isScrolled = false);
            }
            // 始终保持黑色图标状态栏
            _updateStatusBar(isLight: false);
            return false;
          },
          child: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                ///用SliverAppBar实现，类似 Android 中的CollapsingToolbarLayout + Toolbar + AppBarLayout。
                SliverAppBar(
                  elevation: _isScrolled ? 4 : 0, // 滚动后增加阴影
                  //pinned: true：对应 Android 中app:layout_scrollFlags设置为scroll|exitUntilCollapsed，确保滚动时导航栏保持在顶部。
                  pinned: true,
                  stretch: true,
                  //expandedHeight: 300：展开时的高度（类似 Android 中设置折叠布局的最大高度）。
                  expandedHeight: 300,
                  //backgroundColor: Colors.white：导航栏背景色（对应 Android 中 Toolbar 的background属性）。
                  backgroundColor: Colors.white, // 始终白色背景
                  //左侧IconButton（返回键）和右侧TextButton（关注按钮）：对应 Android 中 Toolbar 的navigationIcon和menu菜单按钮，通过color属性控制图标 / 文字颜色（始终黑色）。
                  leading: IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.black, // 始终黑色图标
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        '关注',
                        style: TextStyle(
                          color: Colors.black, // 始终黑色文字
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                  //Android 中 ImageView + Overlay + TextView 的叠加布局。
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        //SharedElement Transition 用于动画过渡。
                        Hero(
                          tag: 'recommendImage${widget.item['id']}',
                          //背景图片：课程的封面图 (Image.network)。
                          child: Image.network(
                            widget.item['imageUrl'],
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stack) => Container(
                              color: Colors.grey[200],
                              child: const Icon(
                                Icons.image_not_supported,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                        // 调整渐变遮罩，避免顶部文字与白色AppBar冲突
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black38, // 顶部轻微遮罩，增强返回键可见性
                                Colors.transparent,
                                Colors.transparent,
                                Colors.black26,
                              ],
                            ),
                          ),
                        ),
                        // 作者和标签  类似 FrameLayout 中 layout_gravity + margin。
                        Positioned(
                          left: 16,
                          bottom: 16,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.item['author'] ?? '佚名',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.25),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  widget.item['tag'] ?? '美食',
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
                  ),
                ),
              ];
            },

            // 6️⃣ 页面内容
            body: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                children: [
                  // 标题信息
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '10分钟让你学会一道健康料理，小白的入门教程，包教包会',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '时长：1小时30分钟   老师：${widget.item['teacher'] ?? (widget.item['author'] ?? '佚名')}',
                          style: const TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),

                  // Tab栏
                  const TabBar(
                    indicatorColor: Colors.orangeAccent,
                    labelColor: Colors.black,
                    tabs: [
                      Tab(text: '课程介绍'),
                      Tab(text: '老师介绍'),
                      Tab(text: '评价'),
                    ],
                  ),

                  // Tab 内容
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildCourseIntro(),
                        _buildTeacherIntro(),
                        _buildReviews(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // 底部操作栏
        bottomNavigationBar: Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '¥9.90',
                    style: TextStyle(
                      color: Colors.orangeAccent,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // 减小两个文本的间距（通过SizedBox控制）
                  Text(
                    '已有8973人报名',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(left: 100),
                    child: ElevatedButton(
                        onPressed: (){},
                        child: const Text(
                          '立即学习',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[500],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                          // 确保按钮内容居中，不强制占满宽度
                        minimumSize: const Size(double.infinity, 0)
                      )
                    ),
                  )
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Tab1：课程介绍
  static Widget _buildCourseIntro() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: const Text(
        '【课程特色】\n\n简单的处理方式和简单的烹饪方式。世间纷扰不断，但唯有爱与美食不可辜负。'
            '在莫文蔚的专辑《宝贝》中，她的经典歌曲《饮食男女》便有着她当年的狂野与自由感。'
            '这首歌唱出了都市忙乱的生活节奏，也唱出了一段从火热到疏远的恋情故事。\n\n'
            '轻盈的快板作品偏向小品式的餐叙，莫文蔚优雅大方的吐字，在电吉他声中轻松地点破饮食男女的暧昧。'
            '也许，那种爱情的渴望，就如同新鲜的食物一样迟早会变。',
        style: TextStyle(fontSize: 15, height: 1.6, color: Colors.black87),
      ),
    );
  }

  /// Tab2：老师介绍
  Widget _buildTeacherIntro() {
    // 生成一个随机头像 URL
    final avatarUrl = 'https://api.dicebear.com/7.x/adventurer/png?seed=${widget.item['author'] ?? 'teacher'}';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage(avatarUrl),
            onBackgroundImageError: (_, __) {
              debugPrint('头像加载失败');
            },
          ),
          const SizedBox(height: 10),
          Text(
            widget.item['author'] ?? '佚名',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            '高级营养讲师 / 家常菜达人\n10年健康烹饪经验，主讲低油低盐营养餐。',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  /// Tab3：课程评价
  static Widget _buildReviews() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 5,
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://api.dicebear.com/8.x/adventurer/png?seed=${index + 1}',
            ),
          ),
          title: Text('用户${index + 1}'),
          subtitle: const Text('课程讲得很细致，适合新手！'),
          trailing: const Icon(
            Icons.star,
            color: Colors.orangeAccent,
            size: 20,
          ),
        );
      },
    );
  }
}