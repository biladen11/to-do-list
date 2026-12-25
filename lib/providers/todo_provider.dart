import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/todo_item.dart';

class TodoNotifier extends StateNotifier<List<TodoItem>> {
  TodoNotifier() : super([]);

  void addTodo(String title, String description) {
    final newTodo = TodoItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      createdAt: DateTime.now(),
    );
    state = [newTodo, ...state];
  }

  void toggleComplete(String id) {
    state = state.map((todo) {
      if (todo.id == id) {
        return todo.copyWith(isCompleted: !todo.isCompleted);
      }
      return todo;
    }).toList();
  }

  void deleteTodo(String id) {
    state = state.where((todo) => todo.id != id).toList();
  }

  void updateTodo(String id, String title, String description) {
    state = state.map((todo) {
      if (todo.id == id) {
        return todo.copyWith(title: title, description: description);
      }
      return todo;
    }).toList();
  }
}

final todoProvider = StateNotifierProvider<TodoNotifier, List<TodoItem>>((ref) {
  return TodoNotifier();
});
