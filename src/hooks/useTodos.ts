import { useState, useEffect, useCallback } from 'react';
import { Todo } from '../types/todo';

const STORAGE_KEY = 'tree-todo-data';

// Helper function to generate unique IDs
const generateId = (): string => {
  return Date.now().toString(36) + Math.random().toString(36).substr(2);
};

// Helper function to find a todo by ID in the tree
const findTodoById = (id: string, todos: Todo[]): Todo | null => {
  for (const todo of todos) {
    if (todo.id === id) {
      return todo;
    }
    if (todo.children.length > 0) {
      const found = findTodoById(id, todo.children);
      if (found) return found;
    }
  }
  return null;
};

// Helper function to update a todo in the tree
const updateTodoInTree = (
  id: string,
  updates: Partial<Todo>,
  todos: Todo[]
): Todo[] => {
  return todos.map((todo) => {
    if (todo.id === id) {
      return { ...todo, ...updates };
    }
    if (todo.children.length > 0) {
      return {
        ...todo,
        children: updateTodoInTree(id, updates, todo.children),
      };
    }
    return todo;
  });
};

// Helper function to delete a todo from the tree
const deleteTodoFromTree = (id: string, todos: Todo[]): Todo[] => {
  return todos
    .filter((todo) => todo.id !== id)
    .map((todo) => ({
      ...todo,
      children: deleteTodoFromTree(id, todo.children),
    }));
};

// Helper function to add a child to a todo
const addChildToTodo = (
  parentId: string,
  child: Todo,
  todos: Todo[]
): Todo[] => {
  return todos.map((todo) => {
    if (todo.id === parentId) {
      return {
        ...todo,
        children: [...todo.children, child],
      };
    }
    if (todo.children.length > 0) {
      return {
        ...todo,
        children: addChildToTodo(parentId, child, todo.children),
      };
    }
    return todo;
  });
};

// Helper function to check if all children are completed
const checkAllChildrenComplete = (todo: Todo): boolean => {
  if (todo.children.length === 0) {
    return todo.completed;
  }
  return todo.children.every((child) => {
    if (child.children.length === 0) {
      return child.completed;
    }
    return checkAllChildrenComplete(child);
  });
};

// Helper function to auto-complete parents based on children
const updateParentCompletion = (todos: Todo[]): Todo[] => {
  return todos.map((todo) => {
    if (todo.children.length > 0) {
      const updatedChildren = updateParentCompletion(todo.children);
      const allChildrenComplete = updatedChildren.every(
        (child) => child.completed
      );
      return {
        ...todo,
        children: updatedChildren,
        completed: allChildrenComplete,
      };
    }
    return todo;
  });
};

export function useTodos() {
  const [todos, setTodos] = useState<Todo[]>([]);
  const [isLoaded, setIsLoaded] = useState(false);

  // Load from localStorage on mount
  useEffect(() => {
    try {
      const saved = localStorage.getItem(STORAGE_KEY);
      if (saved) {
        const parsed = JSON.parse(saved);
        setTodos(parsed);
      }
    } catch (error) {
      console.error('Failed to load todos from localStorage:', error);
    }
    setIsLoaded(true);
  }, []);

  // Save to localStorage whenever todos change
  useEffect(() => {
    if (isLoaded) {
      try {
        localStorage.setItem(STORAGE_KEY, JSON.stringify(todos));
      } catch (error) {
        console.error('Failed to save todos to localStorage:', error);
      }
    }
  }, [todos, isLoaded]);

  // Add a new root todo
  const addTodo = useCallback((title: string) => {
    const newTodo: Todo = {
      id: generateId(),
      title,
      completed: false,
      children: [],
    };
    setTodos((prev) => [...prev, newTodo]);
  }, []);

  // Add a child todo to a parent
  const addChildTodo = useCallback((parentId: string, title: string) => {
    const newTodo: Todo = {
      id: generateId(),
      title,
      completed: false,
      children: [],
    };
    setTodos((prev) => {
      const updated = addChildToTodo(parentId, newTodo, prev);
      return updateParentCompletion(updated);
    });
  }, []);

  // Toggle todo completion
  const toggleTodo = useCallback((id: string) => {
    setTodos((prev) => {
      const todo = findTodoById(id, prev);
      if (!todo) return prev;

      // Toggle the todo
      const updated = updateTodoInTree(id, { completed: !todo.completed }, prev);
      return updateParentCompletion(updated);
    });
  }, []);

  // Delete a todo
  const deleteTodo = useCallback((id: string) => {
    setTodos((prev) => deleteTodoFromTree(id, prev));
  }, []);

  return {
    todos,
    addTodo,
    addChildTodo,
    toggleTodo,
    deleteTodo,
    isLoaded,
  };
}
