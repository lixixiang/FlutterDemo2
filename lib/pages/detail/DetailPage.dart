import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  final String initialTitle;
  final List<Map<String, dynamic>> allRecommendations;
  final int initialIndex;

  const DetailPage({
    super.key,
    required this.initialTitle,
    required this.allRecommendations,
    required this.initialIndex,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late PageController _pageController;
  late int _currentIndex;

  // 底部交互状态（可选：用于点赞/收藏状态切换）
  bool _isLiked = false;
  bool _isCollected = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(
      0,
      widget.allRecommendations.length - 1,
    );
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 设计图中的顶部描述文字
    const topDescText = "俗话说“冬吃萝卜夏吃姜,不用医生开药方”,富贵人家吃人参，我们平常老百姓也能摄取到有益于身体健康的物质。";
    final List<Map<String, dynamic>> recommendations = [
      {
        'title': '暖心番茄牛腩',
        'image': 'https://picsum.photos/id/225/400/300',
        'desc': '冬季暖身必备，番茄的酸甜与牛腩的醇厚完美融合。',
        'rating': 5,
      },
      {
        'title': '黄金蛋炒饭',
        'image': 'https://picsum.photos/id/488/400/300',
        'desc': '金黄诱人，粒粒分明，简单快手又美味。',
        'rating': 4,
      },
      {
        'title': '清炒时蔬',
        'image': 'https://picsum.photos/id/429/400/300',
        'desc': '低脂健康，口感爽脆，绿色生活首选。',
        'rating': 4,
      },
      {
        'title': '蜜汁烤鸡翅',
        'image': 'https://picsum.photos/id/1080/400/300',
        'desc': '外酥里嫩，甜咸适中，小孩最爱！',
        'rating': 5,
      },
      {
        'title': '香菇滑鸡煲仔饭',
        'image': 'https://picsum.photos/id/1070/400/300',
        'desc': '香气扑鼻，锅巴酥脆，家常又满足。',
        'rating': 5,
      },
      {
        'title': '酸辣土豆丝',
        'image': 'https://picsum.photos/id/612/400/300',
        'desc': '酸辣开胃，下饭神器，清爽不腻。',
        'rating': 4,
      },
      {
        'title': '红烧排骨',
        'image': 'https://picsum.photos/id/823/400/300',
        'desc': '色泽红亮，入口即化，是家庭聚餐的不二之选。',
        'rating': 5,
      },
      {
        'title': '葱油拌面',
        'image': 'https://picsum.photos/id/459/400/300',
        'desc': '香气扑鼻的葱油与筋道的面条交织出家的味道。',
        'rating': 4,
      },
      {
        'title': '麻婆豆腐',
        'image': 'https://picsum.photos/id/201/400/300',
        'desc': '麻辣鲜香，滑嫩爽口，四川经典之作。',
        'rating': 5,
      },
      {
        'title': '三杯鸡',
        'image': 'https://picsum.photos/id/411/400/300',
        'desc': '酱香浓郁，甜中带咸，是下饭的绝佳搭配。',
        'rating': 4,
      },
      {
        'title': '鱼香茄子',
        'image': 'https://picsum.photos/id/417/400/300',
        'desc': '酸甜开胃，茄香四溢，一口下去满嘴留香。',
        'rating': 5,
      },
      {
        'title': '宫保鸡丁',
        'image': 'https://picsum.photos/id/435/400/300',
        'desc': '甜中带辣，花生脆香，经典川菜代表之一。',
        'rating': 5,
      },
      {
        'title': '蒜蓉西兰花',
        'image': 'https://picsum.photos/id/432/400/300',
        'desc': '翠绿爽脆，蒜香浓郁，健康又美味。',
        'rating': 4,
      },
      {
        'title': '可乐鸡翅',
        'image': 'https://picsum.photos/id/1027/400/300',
        'desc': '甜咸可口，皮滑肉嫩，深受年轻人喜爱。',
        'rating': 5,
      },
      {
        'title': '干煸四季豆',
        'image': 'https://picsum.photos/id/839/400/300',
        'desc': '香脆入味，回味无穷，是一道百吃不厌的家常菜。',
        'rating': 4,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context), // 返回时触发反向动画
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: ClipOval(
              child: Image.network(
                'https://picsum.photos/id/64/100/100',
                width: 36,
                height: 36,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      // 页面主体内容
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //1.日期标签（绿色背景，匹配设计图“11月21日样式”）
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(color: const Color(0xFF4CAF50)),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                '11月21日',
                style: TextStyle(
                  color: const Color(0xFF4CAF50),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // 2. 大标题“今日吃什么”（与上个页面title通过Hero动画关联）
            Hero(
              tag: 'title_${widget.allRecommendations[_currentIndex]['title']}',
              child: Material(
                color: Colors.transparent,
                child: Text(
                  widget.allRecommendations[_currentIndex]['title'],
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),

            // 3. 描述文字
            const Text(
              topDescText,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 24),
            //4.横向滚动卡片区域（核心新）
            SizedBox(
              height: 280,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(vertical: 8),
                separatorBuilder: (context, index) => const SizedBox(width: 16),
                // 卡片间距
                itemCount: recommendations.length,
                // 卡片数量=本地recommendations的长度（15条）
                itemBuilder: (context, index) {
                  // 从本地recommendations中获取当前卡片数据
                  final dish = recommendations[index];
                  final imageUrl = dish['image'] ?? '';
                  final title = dish['title'] ?? '未知菜品';
                  final rating = dish['rating'] ?? 4;
                  final desc = dish['desc'] ?? '简单烹饪，健康生活';

                  return Container(
                    width: 200,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 菜品图片
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                          child: Image.network(
                            imageUrl,
                            width: double.infinity,
                            height: 140,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stack) => Container(
                              width: double.infinity,
                              height: 140,
                              color: Colors.grey[100],
                              child: const Icon(
                                Icons.food_bank,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),

                        // 卡片内容
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 8),
                              _buildRatingStars(rating), // 星级评分
                              const SizedBox(height: 8),
                              Text(
                                desc,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                  height: 1.4,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Container(
                height: 36,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xfff5f5f5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "写下你的想法",
                  style: TextStyle(color: Colors.black45, fontSize: 13),
                ),
              ),
            ),
            const SizedBox(width: 20),
            //转发
            _buildIconText(Icons.autorenew, '4507'),
            const SizedBox(width: 20),
            //点赞
            _buildIconText(Icons.thumb_up_alt_outlined, '5685'),
            const SizedBox(width: 20),
            //收藏
            _buildIconText(Icons.star_border, '3578'),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }

  // 星级评分组件
  Widget _buildRatingStars(int rating) {
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          index < rating ? Icons.star : Icons.star_border,
          color: const Color(0xFFFFB800),
          size: 16,
        );
      }),
    );
  }

  Widget _buildIconText(IconData icon, String count) {
    return Column(
      mainAxisSize: MainAxisSize.min, // 只占自身内容高度
      children: [
        Icon(icon, size: 20, color: Colors.black54),
        Text(
          count,
          style: const TextStyle(
              fontSize: 10,
              color: Colors.black54,  // 字体颜色略深
              fontWeight: FontWeight.w400, // 细字体
              fontFamily: 'Roboto',
              letterSpacing: 0.2, // 微调字距
          ),
        ),
      ],
    );
  }
}
