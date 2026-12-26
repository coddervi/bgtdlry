import SwiftUI
struct ScheduleView:View {
    @EnvironmentObject var store:DiaryStore
    let names=["Пн","Вт","Ср","Чт","Пт"]
    var body:some View {
        NavigationStack {
            ScrollView {
                VStack(spacing:14) {
                    DemoTag().frame(maxWidth:.infinity,alignment:.leading).padding(.horizontal,16)
                    HStack(spacing:7) {
                        ForEach(1...5,id:\.self){d in
                            Button{store.selectedDay=d}label:{Text(names[d-1]).font(.subheadline.bold()).frame(maxWidth:.infinity).padding(.vertical,12).background(store.selectedDay==d ? DiaryTheme.accent : DiaryTheme.card,in:RoundedRectangle(cornerRadius:12))}
                        }
                    }.padding(.horizontal,16)
                    ForEach(store.lessons.filter{$0.day==store.selectedDay}.sorted{$0.number<$1.number}){l in
                        HStack(spacing:12) {
                            VStack {Text(l.start).font(.subheadline.bold().monospacedDigit());Text(l.end).font(.caption2).foregroundStyle(DiaryTheme.muted)}
                                .frame(width:52)
                            RoundedRectangle(cornerRadius:2).fill(DiaryTheme.accent).frame(width:3,height:45)
                            VStack(alignment:.leading,spacing:4){Text(l.subject).font(.headline);Text("\(l.teacher) · каб. \(l.room)").font(.caption).foregroundStyle(DiaryTheme.muted)}
                            Spacer();Text("\(l.number)").foregroundStyle(DiaryTheme.muted)
                        }.padding(14).background(DiaryTheme.card,in:RoundedRectangle(cornerRadius:16)).padding(.horizontal,16)
                    }
                }.padding(.vertical,12)
            }.background(DiaryTheme.bg).navigationTitle("Расписание")
        }
    }
}
