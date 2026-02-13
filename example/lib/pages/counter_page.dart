import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';
import 'package:example/model/user_info.dart';

import '../store/counter_store.dart';
import '../store/user_info_store.dart';
import 'hook_signals_page.dart';

/// 计数器示例页面
///
/// 演示持久化 Signal 的基本用法：
/// - 读取时自动从 SharedPreferences 加载
/// - 写入时自动保存到 SharedPreferences
/// - 重启应用后数据依然存在
class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Signals Persist 示例')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('持久化 Signal', style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 6),
                  Text(
                    '演示 Watch 监听与 Store 方法调用，重启应用后数据仍会保留。',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('计数器', style: theme.textTheme.titleMedium),
                          const SizedBox(height: 10),
                          Center(
                            child: Watch((context) {
                              return Text(
                                '${counterSignal.value}',
                                style: theme.textTheme.displaySmall,
                              );
                            }),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: FilledButton.tonalIcon(
                                  onPressed: decrement,
                                  icon: const Icon(Icons.remove),
                                  label: const Text('减少'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: FilledButton.icon(
                                  onPressed: increment,
                                  icon: const Icon(Icons.add),
                                  label: const Text('增加'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('用户信息', style: theme.textTheme.titleMedium),
                          const SizedBox(height: 10),
                          Watch((context) {
                            final info = userInfoSignal.value;
                            return Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color:
                                    theme.colorScheme.surfaceContainerHighest,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                info != null ? '当前用户：${info.name}' : '未登录',
                                style: theme.textTheme.bodyLarge,
                              ),
                            );
                          }),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: FilledButton.tonal(
                                  onPressed: () {
                                    updateUserInfo(
                                      UserInfo(
                                        name: 'Alice',
                                        email: 'alice@example.com',
                                      ),
                                    );
                                  },
                                  child: const Text('设置 Alice'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: clearUserInfo,
                                  child: const Text('清除'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const HookSignalsPage(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.route),
                      label: const Text('打开 Hooks 页面'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
