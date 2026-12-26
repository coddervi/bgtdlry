import SwiftUI
struct HomeworkView:View {
    @EnvironmentObject var store:DiaryStore
    var body:some View {
        NavigationStack {
            List {
                DemoTag().listRowBackground(Color.clear).listRowSeparator(.hidden)
                Section("Домашние задания") {
                    ForEach(store.homework){task in
                        Button {
                            if store.done.contains(task.id){store.done.remove(task.id)}else{store.done.insert(task.id)}
                        } label:{
                            HStack(spacing:12) {
                                Image(systemName:store.done.contains(task.id) ? "checkmark.circle.fill":"circle").font(.title2).foregroundStyle(DiaryTheme.accent)
                                VStack(alignment:.leading,spacing:5) {
                                    Text(task.subject).font(.headline).foregroundStyle(.primary)
                                    Text(task.title).font(.subheadline).foregroundStyle(DiaryTheme.muted)
                                    Text("Срок: \(task.due.formatted(date:.abbreviated,time:.omitted))").font(.caption).foregroundStyle(DiaryTheme.accent)
                                }
                            }.padding(.vertical,5)
                        }
                    }
                }
            }.scrollContentBackground(.hidden).background(DiaryTheme.bg).navigationTitle("Домашние задания")
        }
    }
}
