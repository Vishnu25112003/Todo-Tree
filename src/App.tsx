import { AddTodo } from './components/AddTodo';
import { TreeView } from './components/TreeView';
import { useTodos } from './hooks/useTodos';

function App() {
  const { todos, addTodo, addChildTodo, toggleTodo, deleteTodo, isLoaded } = useTodos();

  if (!isLoaded) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-gradient-to-br from-indigo-50 via-purple-50 to-pink-50">
        <div className="text-center">
          <div className="animate-spin rounded-full h-16 w-16 border-4 border-indigo-600 border-t-transparent mx-auto"></div>
          <p className="mt-6 text-lg font-medium text-gray-600">Loading your tasks...</p>
        </div>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gradient-to-br from-indigo-50 via-purple-50 to-pink-50">
      {/* Header */}
      <header className="bg-white/80 backdrop-blur-lg shadow-lg border-b border-indigo-100">
        <div className="max-w-2xl mx-auto px-6 py-5">
          <div className="flex items-center gap-4">
            <div className="w-12 h-12 bg-gradient-to-br from-indigo-500 to-purple-600 rounded-2xl flex items-center justify-center shadow-lg shadow-indigo-200">
              <svg
                className="w-7 h-7 text-white"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  strokeWidth={2}
                  d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4"
                />
              </svg>
            </div>
            <div>
              <h1 className="text-2xl font-bold bg-gradient-to-r from-indigo-600 to-purple-600 bg-clip-text text-transparent">
                Todo Tree
              </h1>
              <p className="text-xs text-gray-500 font-medium">Organize your learning journey</p>
            </div>
          </div>
        </div>
      </header>

      {/* Main Content */}
      <main className="max-w-2xl mx-auto px-6 py-8">
        <AddTodo onAdd={addTodo} />

        <div className="bg-white/90 backdrop-blur-lg rounded-3xl shadow-xl shadow-indigo-100 border border-indigo-50 p-6">
          <TreeView
            todos={todos}
            onToggle={toggleTodo}
            onAddChild={addChildTodo}
            onDelete={deleteTodo}
          />
        </div>

        {/* Stats Footer */}
        {todos.length > 0 && (
          <div className="mt-6 text-center">
            {(() => {
              const totalTodos = (todos: any[]): number =>
                todos.reduce(
                  (acc, todo) => acc + 1 + totalTodos(todo.children),
                  0
                );
              const completedTodos = (todos: any[]): number =>
                todos.reduce(
                  (acc, todo) =>
                    acc + (todo.completed ? 1 : 0) + completedTodos(todo.children),
                  0
                );
              const total = totalTodos(todos);
              const completed = completedTodos(todos);
              const percentage = total > 0 ? Math.round((completed / total) * 100) : 0;

              return (
                <div className="inline-flex items-center gap-6 px-6 py-3 bg-white/80 backdrop-blur-lg rounded-2xl shadow-lg shadow-indigo-100 border border-indigo-50">
                  <div className="text-center">
                    <div className="text-2xl font-bold bg-gradient-to-r from-indigo-600 to-purple-600 bg-clip-text text-transparent">
                      {total}
                    </div>
                    <div className="text-xs text-gray-500 font-medium">Total Tasks</div>
                  </div>
                  <div className="w-px h-10 bg-gradient-to-b from-indigo-200 to-purple-200"></div>
                  <div className="text-center">
                    <div className="text-2xl font-bold bg-gradient-to-r from-green-600 to-emerald-600 bg-clip-text text-transparent">
                      {completed}
                    </div>
                    <div className="text-xs text-gray-500 font-medium">Completed</div>
                  </div>
                  <div className="w-px h-10 bg-gradient-to-b from-indigo-200 to-purple-200"></div>
                  <div className="text-center">
                    <div className="text-2xl font-bold bg-gradient-to-r from-purple-600 to-pink-600 bg-clip-text text-transparent">
                      {percentage}%
                    </div>
                    <div className="text-xs text-gray-500 font-medium">Progress</div>
                  </div>
                </div>
              );
            })()}
          </div>
        )}
      </main>
    </div>
  );
}

export default App;
