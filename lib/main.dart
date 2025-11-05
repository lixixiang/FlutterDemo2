import 'package:flutter/material.dart';
import 'package:flutterdemo2/pages/MarketPage.dart';
import 'pages/Home2Page.dart';
import 'pages/category_page.dart';
import 'pages/message_page.dart';
import 'pages/mine_page.dart';

void main() {
  runApp(const MyApp());
}

/// 根组件
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '底部四按钮示例',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange, // 你的主题种子色
          brightness: Brightness.light,
        ),
        primarySwatch: Colors.green, // 整体主题色
      ),
      home: const MainPage(),
    );
  }
}

/// MainPage：包含 BottomNavigationBar + IndexedStack
/// 使用 IndexedStack 保持每个页面的状态（类似 Android 的 Fragment）
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  // 当前选中的索引
  int _currentIndex = 0;

  // 四个页面的列表（使用 const 构造器以便性能更好）
  final List<Widget> _pages = const [
    Home2Page(),
    CategoryPage(),
    MessagePage(),
    Marketpage(),
    MinePage(),
  ];

  // 四个底部 Tab 的标题（可根据需要本地化）
  final List<String> _titles = ['首页', '分类', '消息','市集', '我的'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 顶部 AppBar：标题随当前索引变化
      // appBar: AppBar(
      //   title: Text(_titles[_currentIndex]),
      //   centerTitle: true,
      // ),
      // 使用 IndexedStack 保持页面状态（不会销毁未显示页面）
      body: IndexedStack(index: _currentIndex, children: _pages),

      // 底部导航栏
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed, // 固定显示四项
        selectedItemColor: Colors.green, // 选中颜色
        unselectedItemColor: Colors.grey, // 未选中颜色
        showUnselectedLabels: true, // 显示未选中文字
        onTap: (index) {
          // 点击切换索引
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: '首页',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            activeIcon: Icon(Icons.grid_view),
            label: '分类',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message_outlined),
            activeIcon: Icon(Icons.message),
            label: '消息',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront_outlined),
            activeIcon: Icon(Icons.storefront),
            label: '市集',
            ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: '我的',
          ),
        ],
      ),
    );
  }
}
