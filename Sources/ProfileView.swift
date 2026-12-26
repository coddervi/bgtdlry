import SwiftUI

struct ProfileView: View {
    private let schoolURL = URL(string: "https://www.gosuslugi.ru/school")!

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Label("Краснодарский край", systemImage: "mappin.and.ellipse")
                    Label("ТОР «Моя школа»", systemImage: "building.2")
                    Label("BAGET DIARY пока не авторизован", systemImage: "wifi.slash")
                } header: {
                    Text("Регион и источник")
                }

                Section("Подключение") {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Официальный дневник")
                            .font(.headline)
                        Text("Открой Госуслуги Моя школа и проверь, что у тебя есть доступ к расписанию, оценкам и домашним заданиям.")
                            .font(.caption)
                            .foregroundStyle(DiaryTheme.muted)
                        Link(destination: schoolURL) {
                            Label("Открыть Госуслуги Моя школа", systemImage: "arrow.up.right.square")
                                .font(.subheadline.weight(.semibold))
                        }
                        .padding(.top, 4)
                    }
                    .padding(.vertical, 6)

                    Label("API BAGET DIARY: не выдан", systemImage: "lock.shield")
                    Text("Вход через Госуслуги внутри BAGET DIARY появится только после официальной регистрации приложения и получения разрешённого API-доступа. Не вводи пароль Госуслуг в сторонние формы.")
                        .font(.caption)
                        .foregroundStyle(DiaryTheme.muted)
                }

                Section("Данные приложения") {
                    LabeledContent("Режим", value: "Демонстрационный")
                    LabeledContent("Версия", value: "0.1.0")
                }
            }
            .scrollContentBackground(.hidden)
            .background(DiaryTheme.bg)
            .navigationTitle("Профиль")
        }
    }
}
