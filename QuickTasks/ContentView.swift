//
//  ContentView.swift
//  QuickTasks
//
//  Created by Vishnuvardhan Reddy on 20/07/2026.
//

import SwiftUI

struct TodoItem: Identifiable {
    let id = UUID()
    var title: String
    var isCompleted: Bool = false
}

struct ContentView: View {
    
    @State private var todos: [TodoItem] = []
    @State private var newTodoTitle: String = ""
    
    var body: some View {
        VStack {
            AddTodoItemView(
                todoTitle: $newTodoTitle,
                onAdd: addTodo
            )
            if todos.isEmpty {
                ContentUnavailableView(
                    "No tasks yet",
                    systemImage: "checklist",
                    description: Text("Add your first task above.")
                ).frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                TodoListView(todos: $todos)
            }
        }
        .padding()
    }
    
    private func addTodo() {
        let title = newTodoTitle
            .trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !title.isEmpty else { return }
        
        todos.append(TodoItem(title: title))
        newTodoTitle = ""
    }
}

struct AddTodoItemView: View {
    @Binding var todoTitle: String
    let onAdd: () -> Void
    
    var body: some View {
        VStack{
            TextField(
                "Add a Todo Item",
                text: $todoTitle
            )
            .font(.title2)
            .textFieldStyle(.roundedBorder)
        }
        .padding()
        .submitLabel(.done)
        .onSubmit(onAdd)
    }
    
}

struct TodoListView: View {
    @Binding var todos: [TodoItem]
    var body: some View {
        List{
            ForEach($todos) { $todo in
                TodoRowView(todo: $todo)
            }
            .onDelete(perform: deleteTodos)
        }
        .listStyle(.plain)
    }
    
    private func deleteTodos(at offsets: IndexSet) {
        todos.remove(atOffsets: offsets)
    }
}



struct TodoRowView: View {
    @Binding var todo: TodoItem
    
    var body: some View {
        Button{
            todo.isCompleted.toggle()
        } label: {
            HStack {
                Image(
                    systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle"
                )
                Text(todo.title)
                    .font(.body)
                    .fontWeight(.semibold)
                    .foregroundStyle(
                        todo.isCompleted ? .secondary : .primary
                    )
                    .strikethrough(todo.isCompleted)
                Spacer()
            }.contentShape(Rectangle())
        }.buttonStyle(.plain)
    }
    
}

#Preview {
    ContentView()
}
