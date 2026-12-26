import SwiftUI
struct DashboardView:View {
    @EnvironmentObject var store:DiaryStore
    var today:Int { let w=Calendar.current.component(.weekday,from:.now); return w==1 ? 0 : min(5,w-1) }
    var body:some View {
        NavigationStack {
            ScrollView {
                VStack(alignment:.leading,spacing:18) {
                    VStack(alignment:.leading,spacing:5) {
                        Text("BAGET DIARY").font(.caption.bold()).tracking(2).foregroundStyle(DiaryTheme.accent)
                        Text("Привет! 👋").font(.largeTitle.bold())
                        Text(Date.now.formatted(date:.complete,time:.omitted)).foregroundStyle(DiaryTheme.muted)
                    }
                    DemoTag()
                    HStack {
                        metric("Уроков",value:"\(store.lessons.filter{$0.day==today}.count)",icon:"calendar")
                        metric("Заданий",value:"\(store.homework.count)",icon:"book")
                    }
                    if let lesson=store.lessons.filter({$0.day==today}).sorted(by:{$0.number<$1.number}).first {
                        DiaryCard {
                            Text("БЛИЖАЙШИЙ УРОК").font(.caption.bold()).foregroundStyle(DiaryTheme.muted)
                            HStack {
                                VStack(alignment:.leading,spacing:5) {
                                    Text(lesson.subject).font(.title2.bold())
                                    Text("Каб. \(lesson.room) · \(lesson.teacher)").font(.caption).foregroundStyle(DiaryTheme.muted)
                                }
                                Spacer()
                                Text(lesson.start).foregroundStyle(DiaryTheme.accent).font(.headline)
                            }
                        }
                    }
                    DiaryCard {
                        HStack { Text("Последние оценки").font(.headline); Spacer(); Text("DEMO").font(.caption2.bold()).foregroundStyle(.orange) }
                        ForEach(store.grades.prefix(3)){g in HStack{Text(g.subject);Spacer();Text("\(g.value)").font(.title3.bold()).foregroundStyle(.green)}}
                    }
                }.padding(18)
            }.background(DiaryTheme.bg).toolbar(.hidden,for:.navigationBar)
        }
    }
    func metric(_ title:String,value:String,icon:String)->some View {
        DiaryCard { Image(systemName:icon).foregroundStyle(DiaryTheme.accent);Text(value).font(.largeTitle.bold());Text(title).font(.caption).foregroundStyle(DiaryTheme.muted) }
    }
}
