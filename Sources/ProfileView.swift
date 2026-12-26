import SwiftUI
struct ProfileView:View {
    var body:some View {
        NavigationStack {
            List {
                Section {
                    Label("Ученик не подключён",systemImage:"person.crop.circle.fill")
                    Label("Источник: Моя школа",systemImage:"building.2")
                    Label("Статус: демонстрационный режим",systemImage:"wifi.slash")
                }
                Section("Приложение") {
                    LabeledContent("Название",value:"BAGET DIARY")
                    LabeledContent("Версия",value:"0.1.0")
                }
            }.scrollContentBackground(.hidden).background(DiaryTheme.bg).navigationTitle("Профиль")
        }
    }
}
