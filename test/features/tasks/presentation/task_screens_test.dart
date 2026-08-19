import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:task_manager/core/theme/app_theme.dart';
import 'package:task_manager/features/tasks/domain/entities/display_task.dart';
import 'package:task_manager/features/tasks/domain/entities/task.dart';
import 'package:task_manager/features/tasks/domain/entities/task_query.dart';
import 'package:task_manager/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:task_manager/features/tasks/presentation/screens/add_edit_task_screen.dart';
import 'package:task_manager/features/tasks/presentation/screens/task_list_screen.dart';
import 'package:task_manager/features/tasks/presentation/widgets/task_card.dart';
import 'package:task_manager/features/tasks/presentation/widgets/task_section_header.dart';

class _MockTaskBloc extends MockBloc<TaskEvent, TaskState>
    implements TaskBloc {}

void main() {
  testWidgets('add task screen validates blank title', (tester) async {
    final bloc = _MockTaskBloc();
    whenListen(
      bloc,
      const Stream<TaskState>.empty(),
      initialState: const TaskState(),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<TaskBloc>.value(
          value: bloc,
          child: const AddEditTaskScreen(),
        ),
      ),
    );

    await tester.tap(find.text('Create task'));
    await tester.pump();

    expect(find.text('Title is required.'), findsOneWidget);
  });

  testWidgets('add task screen layout shows fields and priority', (
    tester,
  ) async {
    final bloc = _MockTaskBloc();
    whenListen(
      bloc,
      const Stream<TaskState>.empty(),
      initialState: const TaskState(),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: BlocProvider<TaskBloc>.value(
          value: bloc,
          child: const AddEditTaskScreen(),
        ),
      ),
    );

    expect(find.text('Title'), findsOneWidget);
    expect(find.text('Description'), findsOneWidget);
    expect(find.text('Priority'), findsOneWidget);
    expect(find.text('Due date'), findsOneWidget);
    expect(find.text('High'), findsOneWidget);
    expect(find.text('Medium'), findsOneWidget);
    expect(find.text('Low'), findsOneWidget);

    await tester.tap(find.text('High'));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('task list renders empty state', (tester) async {
    final bloc = _MockTaskBloc();
    whenListen(
      bloc,
      Stream<TaskState>.fromIterable(const [
        TaskState(status: TaskViewStatus.empty, userId: 'u1'),
      ]),
      initialState: const TaskState(status: TaskViewStatus.empty, userId: 'u1'),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<TaskBloc>.value(
          value: bloc,
          child: const TaskListScreen(),
        ),
      ),
    );

    expect(find.textContaining('No tasks yet'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);

    final searchRect = tester.getRect(find.byType(TextField));
    final emptyRect = tester.getRect(find.textContaining('No tasks yet'));
    expect(searchRect.overlaps(emptyRect), isFalse);

    tester.view.viewInsets = const FakeViewPadding(bottom: 320);
    addTearDown(tester.view.resetViewInsets);
    await tester.pump();

    expect(
      tester
          .getRect(find.byType(TextField))
          .overlaps(tester.getRect(find.textContaining('No tasks yet'))),
      isFalse,
    );
  });

  testWidgets('task list shows a load-more footer', (tester) async {
    final bloc = _MockTaskBloc();
    final item = DisplayTask(
      task: Task(
        id: 't1',
        title: 'Project plan',
        description: '',
        priority: TaskPriority.high,
        dueDate: DateTime.utc(2026, 8, 21),
        isCompleted: false,
        createdAt: DateTime.utc(2026, 8, 19),
      ),
      syncStatus: SyncUiStatus.synced,
    );
    final state = TaskState(
      status: TaskViewStatus.loaded,
      userId: 'u1',
      visibleTasks: [item],
      hasMore: true,
      isLoadingMore: true,
    );
    whenListen(
      bloc,
      Stream<TaskState>.fromIterable([state]),
      initialState: state,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<TaskBloc>.value(
          value: bloc,
          child: const TaskListScreen(),
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsWidgets);
    expect(find.text('Project plan'), findsOneWidget);
  });

  testWidgets('task list confirms delete before dispatching', (tester) async {
    final bloc = _MockTaskBloc();
    final item = DisplayTask(
      task: Task(
        id: 't1',
        title: 'Project plan',
        description: '',
        priority: TaskPriority.high,
        dueDate: DateTime.utc(2026, 8, 21),
        isCompleted: false,
        createdAt: DateTime.utc(2026, 8, 19),
      ),
      syncStatus: SyncUiStatus.synced,
    );
    final state = TaskState(
      status: TaskViewStatus.loaded,
      userId: 'u1',
      visibleTasks: [item],
      hasMore: false,
    );
    whenListen(
      bloc,
      Stream<TaskState>.fromIterable([state]),
      initialState: state,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<TaskBloc>.value(
          value: bloc,
          child: const TaskListScreen(),
        ),
      ),
    );

    await tester.tap(find.byTooltip('Task actions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete task?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    verifyNever(() => bloc.add(const TaskEvent.deleteRequested(taskId: 't1')));
  });

  testWidgets('task list puts sort in the app bar', (tester) async {
    final bloc = _MockTaskBloc();
    whenListen(
      bloc,
      const Stream<TaskState>.empty(),
      initialState: const TaskState(status: TaskViewStatus.empty, userId: 'u1'),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<TaskBloc>.value(
          value: bloc,
          child: const TaskListScreen(),
        ),
      ),
    );

    expect(find.byTooltip('Sort tasks'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.byTooltip('Sort tasks'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('completed task card hides edit and does not toggle', (
    tester,
  ) async {
    var toggled = false;
    final item = DisplayTask(
      task: Task(
        id: 't1',
        title: 'Project plan',
        description: '',
        priority: TaskPriority.high,
        dueDate: DateTime.utc(2026, 8, 21),
        isCompleted: true,
        createdAt: DateTime.utc(2026, 8, 19),
      ),
      syncStatus: SyncUiStatus.synced,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskCard(
            item: item,
            onOpen: () {},
            onToggle: () => toggled = true,
            onEdit: () {},
            onDelete: () {},
          ),
        ),
      ),
    );

    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(toggled, isFalse);

    await tester.tap(find.byTooltip('Task actions'));
    await tester.pumpAndSettle();
    expect(find.text('Edit'), findsNothing);
    expect(find.text('Delete'), findsOneWidget);
  });

  testWidgets('incomplete task card shows description and relative due date', (
    tester,
  ) async {
    final today = DateTime.now();
    final dueToday = DateTime(today.year, today.month, today.day, 18);
    final item = DisplayTask(
      task: Task(
        id: 't2',
        title: 'Write brief',
        description: 'Include timeline and owners',
        priority: TaskPriority.medium,
        dueDate: dueToday,
        isCompleted: false,
        createdAt: DateTime.utc(2026, 8, 19),
      ),
      syncStatus: SyncUiStatus.pending,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskCard(
            item: item,
            onOpen: () {},
            onToggle: () {},
            onEdit: () {},
            onDelete: () {},
          ),
        ),
      ),
    );

    expect(find.text('Write brief'), findsOneWidget);
    expect(find.text('Include timeline and owners'), findsOneWidget);
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Medium'), findsOneWidget);
    expect(find.text('Pending sync'), findsOneWidget);
    expect(find.text('Edit'), findsNothing);

    await tester.tap(find.byTooltip('Task actions'));
    await tester.pumpAndSettle();
    expect(find.text('Edit'), findsOneWidget);
  });

  testWidgets('task card hides empty description', (tester) async {
    final item = DisplayTask(
      task: Task(
        id: 't3',
        title: 'Empty notes',
        description: '   ',
        priority: TaskPriority.low,
        dueDate: DateTime.now().add(const Duration(days: 1)),
        isCompleted: false,
        createdAt: DateTime.utc(2026, 8, 19),
      ),
      syncStatus: SyncUiStatus.synced,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TaskCard(
            item: item,
            onOpen: () {},
            onToggle: () {},
            onEdit: () {},
            onDelete: () {},
          ),
        ),
      ),
    );

    expect(find.text('Empty notes'), findsOneWidget);
    expect(find.text('Tomorrow'), findsOneWidget);
    expect(find.text('   '), findsNothing);
  });

  testWidgets('all list groups tasks by created day', (tester) async {
    final bloc = _MockTaskBloc();
    final now = DateTime.now();
    final today = DisplayTask(
      task: Task(
        id: 't-today',
        title: 'Today task',
        description: '',
        priority: TaskPriority.medium,
        dueDate: now,
        isCompleted: false,
        createdAt: now,
      ),
      syncStatus: SyncUiStatus.synced,
    );
    final yesterday = DisplayTask(
      task: Task(
        id: 't-yesterday',
        title: 'Yesterday task',
        description: '',
        priority: TaskPriority.medium,
        dueDate: now.subtract(const Duration(days: 1)),
        isCompleted: false,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      syncStatus: SyncUiStatus.synced,
    );
    final state = TaskState(
      status: TaskViewStatus.loaded,
      userId: 'u1',
      filter: TaskFilter.all,
      visibleTasks: [today, yesterday],
      hasMore: false,
    );
    whenListen(
      bloc,
      Stream<TaskState>.fromIterable([state]),
      initialState: state,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<TaskBloc>.value(
          value: bloc,
          child: const TaskListScreen(),
        ),
      ),
    );

    expect(find.widgetWithText(TaskSectionHeader, 'Today'), findsOneWidget);
    expect(find.widgetWithText(TaskSectionHeader, 'Yesterday'), findsOneWidget);
    expect(find.text('Today task'), findsOneWidget);
    expect(find.text('Yesterday task'), findsOneWidget);
  });

  testWidgets('completed list does not group by created day', (tester) async {
    final bloc = _MockTaskBloc();
    final now = DateTime.now();
    final item = DisplayTask(
      task: Task(
        id: 't1',
        title: 'Done task',
        description: '',
        priority: TaskPriority.medium,
        dueDate: now,
        isCompleted: true,
        createdAt: now,
      ),
      syncStatus: SyncUiStatus.synced,
    );
    final state = TaskState(
      status: TaskViewStatus.loaded,
      userId: 'u1',
      filter: TaskFilter.completed,
      visibleTasks: [item],
      hasMore: false,
    );
    whenListen(
      bloc,
      Stream<TaskState>.fromIterable([state]),
      initialState: state,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<TaskBloc>.value(
          value: bloc,
          child: const TaskListScreen(),
        ),
      ),
    );

    expect(find.text('Done task'), findsOneWidget);
    expect(find.byType(TaskSectionHeader), findsNothing);
    expect(find.text('Yesterday'), findsNothing);
  });
}
