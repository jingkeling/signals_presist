import 'package:example/model/user_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:signals_hooks/signals_hooks.dart';

import '../store/counter_store.dart';
import '../store/user_info_store.dart';

/// HookWidget 示例页面
///
/// 在页面中直接通过 useExistingSignal 订阅已有的 persisted signals。
class HookSignalsPage extends HookWidget {
  const HookSignalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final count = useExistingSignal(counterSignal);
    final userInfo = useExistingSignal(userInfoSignal);

    return Scaffold(
      appBar: AppBar(title: const Text('Hooks 响应式示例')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'HookWidget + useExistingSignal',
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '页面直接订阅已有 signal，更新由 store 方法驱动。',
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
                          Text('计数器（响应式）', style: theme.textTheme.titleMedium),
                          const SizedBox(height: 10),
                          Center(
                            child: Text(
                              '${count.value}',
                              style: theme.textTheme.displaySmall,
                            ),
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
                          Text('用户信息（响应式）', style: theme.textTheme.titleMedium),
                          const SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              userInfo.value != null
                                  ? '当前用户：${userInfo.value!.name}'
                                  : '未登录',
                              style: theme.textTheme.bodyLarge,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: FilledButton.tonal(
                                  onPressed: () => updateUserInfo(
                                    UserInfo(
                                      name: 'Bob',
                                      email: 'bob@example.com',
                                    ),
                                  ),
                                  child: const Text('设置 Bob'),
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
