import 'package:flutter/material.dart';

/// 个人中心页面组件
/// 功能：展示用户信息和功能入口，模拟应用的"我的"页面
class MinePage extends StatelessWidget {
  const MinePage({super.key});

  @override
  Widget build(BuildContext context) {
    // 列表视图：可滚动的垂直列表，适合展示多条信息
    return SafeArea(
      child: ListView(
        children: [
          // 个人信息卡片区域
          Container(
            color: Colors.white,// 白色背景
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16), // 内边距
            child: Row(// 水平排列头像和用户信息
              // 用户头像：圆形，半径36像素，内部显示默认用户图标
              children: [
                const CircleAvatar(radius: 36, child: Icon(Icons.person, size: 36)),
                const SizedBox(width: 12),// 头像与文字的间距
                // 用户信息：垂直排列用户名和签名
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,// 左对齐
                  children: const [
                    Text('用户名', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 6),// 用户名与签名的间距
                    Text('个人签名或描述', style: TextStyle(color: Colors.grey)), // 灰色文字
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12), // 信息卡片与功能区的间距

          // 功能设置区域：使用卡片包裹，带轻微阴影
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 12), // 左右外边距
            child: Column(  // 垂直排列多个功能项
              children: [
                // 设置项1：系统设置
                ListTile(
                  leading: const Icon(Icons.settings),  // 左侧图标
                  title: const Text('设置'), // 标题文字
                  trailing: const Icon(Icons.chevron_right),// 右侧箭头（表示可点击）
                  onTap: () {},// 点击事件（实际项目中可跳转设置页面）
                ),
                const Divider(height: 1),// 分隔线
                ListTile(
                  leading: const Icon(Icons.history),
                  title: const Text('浏览记录'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.help_outline),
                  title: const Text('帮助与反馈'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
