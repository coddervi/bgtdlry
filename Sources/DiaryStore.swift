import Foundation
import SwiftUI

@MainActor final class DiaryStore: ObservableObject {
    @Published var selectedDay = max(1, min(5, Calendar.current.component(.weekday, from: .now) - 1))
    @Published var done = Set<UUID>()
    private let days = ["Математика", "Русский язык", "История", "Физика", "Английский", "Информатика"]
    private let times = [("08:30","09:15"),("09:25","10:10"),("10:20","11:05"),("11:20","12:05"),("12:15","13:00"),("13:10","13:55")]
    private let homeworkDue = Calendar.current.date(byAdding:.day,value:1,to:.now) ?? .now
    lazy var homework: [Homework] = [
        Homework(subject:"Математика",title:"№ 245, 247 — решить задачи",due:homeworkDue),
        Homework(subject:"История",title:"Прочитать § 18 и ответить на вопросы",due:homeworkDue),
        Homework(subject:"Русский язык",title:"Упражнение 92",due:Calendar.current.date(byAdding:.day,value:3,to:.now) ?? .now),
        Homework(subject:"Физика",title:"Задачи 6–8 на странице 74",due:Calendar.current.date(byAdding:.day,value:4,to:.now) ?? .now)
    ]
    lazy var lessons: [Lesson] = (1...5).flatMap { day in
        days.enumerated().map { i,s in
            Lesson(day:day,number:i+1,start:times[i].0,end:times[i].1,subject:s,
                   room:["204","112","305","208","117","301"][i],
                   teacher:["Иванова А. В.","Петрова Е. С.","Смирнов И. П.","Кузнецова О. Н.","Соколова М. Д.","Орлов Д. С."][i])
        }
    }
    let grades: [Grade] = [
        Grade(subject:"Математика",value:5,detail:"Контрольная"),
        Grade(subject:"Русский язык",value:4,detail:"Диктант"),
        Grade(subject:"История",value:5,detail:"Ответ на уроке"),
        Grade(subject:"Физика",value:4,detail:"Самостоятельная"),
        Grade(subject:"Английский",value:5,detail:"Домашняя работа")
    ]
    var average: Double { Double(grades.map(\.value).reduce(0,+)) / Double(max(grades.count,1)) }
}
