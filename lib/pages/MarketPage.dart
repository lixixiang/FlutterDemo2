import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutterdemo2/pages/detail/MarketDetailPage.dart';

class Marketpage extends StatelessWidget {
  const Marketpage({super.key});

  @override
  Widget build(BuildContext context) {
    // 定义分类数据（包含唯一id，用于Hero标识）
    final List<Map<String, dynamic>> categories = [
      {
        'id': 1,
        'icon': Icons.water_damage_outlined,
        'label': "果蔬生鲜",
        'desc': "新鲜水果、蔬菜等生鲜产品", // 分类描述（用于详情页）
      },
      {
        'id': 2,
        'icon': Icons.oil_barrel,
        'label': "粮油调味",
        'desc': "食用油、米面、调味品等",
      },
      {
        'id': 3,
        'icon': Icons.local_drink,
        'label': "饮品茶酒",
        'desc': "饮料、茶叶、酒水等饮品",
      },
      {'id': 4, 'icon': Icons.kitchen, 'label': "厨具器皿", 'desc': "厨房用具、餐具等用品"},
      {'id': 5, 'icon': Icons.grid_view, 'label': "全部分类", 'desc': "查看所有商品分类"},
    ];

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(72),
        child: SafeArea(
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              children: [
                // 顶部搜索栏
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.search, color: Colors.green, size: 22),
                            SizedBox(width: 8),
                            Text(
                              '搜索商品/品牌',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.all(8),
                      child: const Icon(
                        Icons.shopping_cart_outlined,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: const LinearGradient(
                  colors: [Color(0xFFA8E063), Color(0xFF56AB2F)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '秋冬囤货 特购优惠',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            '爆款水果零食半价',
                            style: TextStyle(
                              color: Colors.white70,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Color.fromRGBO(117, 161, 52, 1.0),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              '立即购买',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // 分类图标行
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: categories
                    .map((category) => _CategoryIcon(data: category))
                    .toList(),
              ),
            ),

            // 官方速递
            _SectionTitle(title: "官方速递"),
            _HorizontalProductList(),

            // 限时优惠
            _SectionTitle(title: "限时优惠"),
            _DiscountGrid(),
          ],
        ),
      ),
    );
  }
}

class _DiscountGrid extends StatelessWidget {
  const _DiscountGrid();
  @override
  Widget build(BuildContext context) {
    const cardSpacing = 12.0;

    final discounts = [
      {
        "title": "多功能电煮锅",
        "price": "¥99.00",
        "oldPrice": "¥199.00",
        "tag": "限时优惠",
        "image": "https://picsum.photos/seed/a5/200/200",
      },
      {
        "title": "秒杀香梨",
        "price": "¥0.00",
        "oldPrice": "¥9.90",
        "tag": "秒杀",
        "image": "https://picsum.photos/seed/a6/200/200",
      },
      {
        "title": "爆款火龙果",
        "price": "买一送一",
        "oldPrice": "",
        "tag": "爆款",
        "image": "https://picsum.photos/seed/a7/200/200",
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
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 4, child: _buildLargeCard(discounts[0])),
              const SizedBox(width: cardSpacing),
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    _buildSmallCard(discounts[1]),
                    const SizedBox(height: cardSpacing),
                    _buildSmallCard(discounts[2]),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLargeCard(Map<String, String> data) {
    return Container(
      height: 240,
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
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              data['image']!,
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
                  data['title']!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  data['price']!,
                  style: const TextStyle(fontSize: 13, color: Colors.white70),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: Text(
                    data['tag']!,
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

  Widget _buildSmallCard(Map<String, String> data) {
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
              data['image']!,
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
                  data['title']!,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  data['price']!,
                  style: const TextStyle(fontSize: 12, color: Colors.white70),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  child: Text(
                    data['tag']!,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HorizontalProductList extends StatelessWidget {
  const _HorizontalProductList();

  @override
  Widget build(BuildContext context) {
    final products = [
      {
        "name": "四川爱媛果冻橙",
        "price": "¥8.99",
        "image": "https://picsum.photos/seed/a1/100/100",
      },
      {
        "name": "普罗旺斯西红柿",
        "price": "¥8.90",
        "image": "https://picsum.photos/seed/a2/100/100",
      },
      {
        "name": "紫阳农场西蓝花",
        "price": "¥7.99",
        "image": "https://picsum.photos/seed/a3/100/100",
      },
      {
        "name": "赣州蜜柚",
        "price": "¥8.80",
        "image": "https://picsum.photos/seed/a4/100/100",
      },
    ];
   return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];
          return GestureDetector(
            onTap: () {
              // 点击跳转，参数名改为productData（与MarketDetailPage构造函数匹配）
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MarketDetailPage(productData: {
                    'id': index,
                    'label': p['name'],
                    'image': p['image'],
                    'price': p['price'],
                    'desc': "精选商品 ${p['name']}，限时特惠！"
                  }),
                ),
              );
            },
            child: Container(
              width: 120,
              margin: const EdgeInsets.only(right: 12),
              child: Column(
                children: [
                  Hero(
                    tag: 'product_$index', // Hero标识与详情页对应
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        p['image']!,
                        height: 80,
                        width: 120,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    p['name']!,
                    style: const TextStyle(fontSize: 13),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    p['price']!,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryIcon extends StatelessWidget {
  final Map<String, dynamic> data;

  const _CategoryIcon({required this.data});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => {
        // 点击跳转，参数名改为productData（与MarketDetailPage构造函数匹配）
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MarketDetailPage(productData: data),
          ),
        ),
      },
      child: Column(
        children: [
          Hero(
            tag: 'category_icon_${data['id']}',
            child: CircleAvatar(
              backgroundColor: Colors.green.shade50,
              radius: 22,
              child: Icon(data['icon'], color: Colors.green, size: 20),
            ),
          ),
          const SizedBox(height: 6,),
          Text(
            data['label'],
            style: const TextStyle(fontSize: 12),
          )
        ],
      ),
    );
  }
}