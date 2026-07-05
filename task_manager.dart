import 'dart:io';

void main() {
  List<Map<String, dynamic>> tasks = [];

  while (true) {
    print('\n=== Student Task Manager ===');
    print('1. Add task');
    print('2. View tasks');
    print('3. Mark task as completed');
    print('4. Remove task');
    print('5. Exit');
    stdout.write('Choose an option: ');

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        stdout.write('Enter task title: ');
        String? title = stdin.readLineSync();

        if (title != null && title.trim().isNotEmpty) {
          tasks.add({
            'title': title.trim(),
            'completed': false,
          });
          print('Task added successfully.');
        } else {
          print('Invalid task title.');
        }
        break;

      case '2':
        if (tasks.isEmpty) {
          print('No tasks available.');
        } else {
          print('\nYour Tasks:');
          for (int i = 0; i < tasks.length; i++) {
            String status = tasks[i]['completed'] ? 'Done' : 'Pending';
            print('${i + 1}. ${tasks[i]['title']} [$status]');
          }
        }
        break;

      case '3':
        stdout.write('Enter task number to mark as completed: ');
        int? index = int.tryParse(stdin.readLineSync() ?? '');

        if (index != null && index > 0 && index <= tasks.length) {
          tasks[index - 1]['completed'] = true;
          print('Task marked as completed.');
        } else {
          print('Invalid task number.');
        }
        break;

      case '4':
        stdout.write('Enter task number to remove: ');
        int? removeIndex = int.tryParse(stdin.readLineSync() ?? '');

        if (removeIndex != null && removeIndex > 0 && removeIndex <= tasks.length) {
          String removedTask = tasks[removeIndex - 1]['title'];
          tasks.removeAt(removeIndex - 1);
          print('Removed task: $removedTask');
        } else {
          print('Invalid task number.');
        }
        break;

      case '5':
        print('Goodbye!');
        return;

      default:
        print('Invalid option. Please try again.');
    }
  }
}
