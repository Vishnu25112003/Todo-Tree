import { useState } from 'react';
import { Todo } from '../types/todo';

interface TodoItemProps {
  todo: Todo;
  level: number;
  onToggle: (id: string) => void;
  onAddChild: (parentId: string, title: string) => void;
  onDelete: (id: string) => void;
}

export function TodoItem({ todo, level, onToggle, onAddChild, onDelete }: TodoItemProps) {
  const [isExpanded, setIsExpanded] = useState(true);
  const [isAddingChild, setIsAddingChild] = useState(false);
  const [childTitle, setChildTitle] = useState('');

  const hasChildren = todo.children.length > 0;

  const handleToggleExpand = () => {
    if (hasChildren) {
      setIsExpanded(!isExpanded);
    }
  };

  const handleAddChild = (e: React.FormEvent) => {
    e.preventDefault();
    if (childTitle.trim()) {
      onAddChild(todo.id, childTitle.trim());
      setChildTitle('');
      setIsAddingChild(false);
      setIsExpanded(true);
    }
  };

  return (
    <div className="select-none">
      <div
        className={`group flex items-center gap-3 py-3 px-4 rounded-2xl transition-all duration-200 ${
          todo.completed 
            ? 'bg-gray-50 opacity-60' 
            : 'bg-white hover:bg-gradient-to-r hover:from-indigo-50 hover:to-purple-50'
        }`}
        style={{ marginLeft: `${level * 20}px` }}
      >
        {/* Expand/Collapse Button */}
        <button
          onClick={handleToggleExpand}
          className={`w-7 h-7 flex items-center justify-center rounded-xl transition-all duration-200 ${
            hasChildren 
              ? 'hover:bg-indigo-100 text-indigo-600' 
              : 'invisible'
          }`}
          disabled={!hasChildren}
        >
          {isExpanded ? (
            <svg className="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M19 9l-7 7-7-7" />
            </svg>
          ) : (
            <svg className="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 5l7 7-7 7" />
            </svg>
          )}
        </button>

        {/* Checkbox */}
        <input
          type="checkbox"
          checked={todo.completed}
          onChange={() => onToggle(todo.id)}
          className="w-5 h-5 rounded-lg border-2 border-indigo-200 text-indigo-600 focus:ring-2 focus:ring-indigo-400 focus:ring-offset-0 cursor-pointer transition-all duration-200"
        />

        {/* Title */}
        <span
          className={`flex-1 text-gray-800 font-medium ${
            todo.completed ? 'line-through text-gray-400' : ''
          }`}
        >
          {todo.title}
        </span>

        {/* Action Buttons */}
        <div className="flex items-center gap-1 opacity-0 group-hover:opacity-100 transition-opacity duration-200">
          {/* Add Child Button */}
          <button
            onClick={() => {
              setIsAddingChild(true);
              setIsExpanded(true);
            }}
            className="p-2 text-gray-400 hover:text-indigo-600 hover:bg-indigo-50 rounded-xl transition-all duration-200"
            title="Add child task"
          >
            <svg className="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 4v16m8-8H4" />
            </svg>
          </button>

          {/* Delete Button */}
          <button
            onClick={() => onDelete(todo.id)}
            className="p-2 text-gray-400 hover:text-red-600 hover:bg-red-50 rounded-xl transition-all duration-200"
            title="Delete task"
          >
            <svg className="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path
                strokeLinecap="round"
                strokeLinejoin="round"
                strokeWidth={2}
                d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"
              />
            </svg>
          </button>
        </div>
      </div>

      {/* Add Child Form */}
      {isAddingChild && (
        <form onSubmit={handleAddChild} className="flex items-center gap-3 mt-2 py-3 px-4" style={{ marginLeft: `${(level + 1) * 20 + 40}px` }}>
          <input
            type="text"
            value={childTitle}
            onChange={(e) => setChildTitle(e.target.value)}
            placeholder="Enter child task..."
            className="flex-1 px-4 py-2.5 bg-white border-2 border-indigo-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-indigo-400 focus:border-transparent text-sm font-medium"
            autoFocus
          />
          <button
            type="submit"
            className="px-5 py-2.5 bg-gradient-to-r from-indigo-500 to-purple-600 text-white text-sm font-semibold rounded-xl hover:from-indigo-600 hover:to-purple-700 transition-all duration-200"
          >
            Add
          </button>
          <button
            type="button"
            onClick={() => {
              setIsAddingChild(false);
              setChildTitle('');
            }}
            className="px-5 py-2.5 bg-gray-100 text-gray-700 text-sm font-semibold rounded-xl hover:bg-gray-200 transition-all duration-200"
          >
            Cancel
          </button>
        </form>
      )}

      {/* Children */}
      {isExpanded && hasChildren && (
        <div className="mt-2 space-y-2">
          {todo.children.map((child) => (
            <TodoItem
              key={child.id}
              todo={child}
              level={level + 1}
              onToggle={onToggle}
              onAddChild={onAddChild}
              onDelete={onDelete}
            />
          ))}
        </div>
      )}
    </div>
  );
}
