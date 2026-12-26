import SwiftUI
struct GradesView:View {
    @EnvironmentObject var store:DiaryStore
    var body:some View {
        NavigationStack {
            List {
                DemoTag().listRowBackground(Color.clear).listRowSeparator(.hidden)
                Section {
                    HStack {
                        VStack(alignment:.leading,spacing:3){Text("Средний балл").font(.caption).foregroundStyle(DiaryTheme.muted);Text(store.average,format:.number.precision(.fractionLength(2))).font(.largeTitle.bold())}
                        Spacer();Image(systemName:"chart.line.uptrend.xyaxis").font(.largeTitle).foregroundStyle(DiaryTheme.accent)
                    }.padding(.vertical,8)
                }
                Section("Текущие оценки") {
                    ForEach(store.grades){g in
                        HStack {VStack(alignment:.leading,spacing:4){Text(g.subject).font(.headline);Text(g.detail).font(.caption).foregroundStyle(DiaryTheme.muted)};Spacer();Text("\(g.value)").font(.title.bold()).foregroundStyle(.green)}
                    }
                }
                Section("Итоговые оценки") {
                    Label("Четвертные",systemImage:"calendar")
                    Label("Полугодовые",systemImage:"calendar.badge.clock")
                    Label("Годовые",systemImage:"graduationcap")
                    Text("Итоговые оценки появятся после подключения школьного источника данных.").font(.caption).foregroundStyle(DiaryTheme.muted)
                }
            }.scrollContentBackground(.hidden).background(DiaryTheme.bg).navigationTitle("Успеваемость")
        }
    }
}
