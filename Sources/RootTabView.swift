import SwiftUI
struct RootTabView:View {
    var body:some View {
        TabView {
            DashboardView().tabItem{Label("Главная",systemImage:"square.grid.2x2.fill")}
            ScheduleView().tabItem{Label("Расписание",systemImage:"calendar")}
            HomeworkView().tabItem{Label("ДЗ",systemImage:"book.closed.fill")}
            GradesView().tabItem{Label("Оценки",systemImage:"chart.bar.fill")}
            ProfileView().tabItem{Label("Профиль",systemImage:"person.crop.circle.fill")}
        }.background(DiaryTheme.bg)
    }
}
