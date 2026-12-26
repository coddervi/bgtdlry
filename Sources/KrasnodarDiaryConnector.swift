import Foundation

/// Data contract for a future, officially authorized Krasnodar Krai diary connector.
/// Important: the published integration guide describes communication between
/// the regional education information system and ФГИС «Моя школа».
/// It is not a public third-party mobile API and does not provide BAGET DIARY
/// with an OAuth client registration or permission to access student records.
struct DiarySnapshot: Decodable {
    let lessons: [LessonRecord]
    let homework: [HomeworkRecord]
    let grades: [GradeRecord]
    let finalGrades: [FinalGradeRecord]
}

struct LessonRecord: Decodable {
    let subject: String
    let date: String
    let startTime: String?
    let endTime: String?
    let room: String?
    let teacher: String?
}

struct HomeworkRecord: Decodable {
    let subject: String
    let text: String
    let dueDate: String?
}

struct GradeRecord: Decodable {
    let subject: String
    let value: String
    let date: String?
    let comment: String?
}

struct FinalGradeRecord: Decodable {
    let subject: String
    let period: String
    let value: String
}

enum DiaryConnectionState: Equatable {
    case notConfigured
    case waitingForAuthorization
    case connected
    case failed(String)

    var title: String {
        switch self {
        case .notConfigured: return "Ожидает официального доступа"
        case .waitingForAuthorization: return "Ожидает авторизации"
        case .connected: return "Подключено"
        case .failed: return "Ошибка подключения"
        }
    }
}

enum DiaryConnectorError: LocalizedError {
    case credentialsNotIssued
    var errorDescription: String? {
        "Для стороннего приложения не настроен официальный API-доступ. Нужны документация и разрешение оператора системы, а также регистрация OAuth-клиента."
    }
}

/// Implement this protocol only after BAGET DIARY receives authorized API
/// documentation, OAuth client registration and access to the relevant API.
protocol AuthorizedDiaryConnector {
    func fetchDiary() async throws -> DiarySnapshot
}

/// Safe default: never guesses endpoints, scrapes the portal, or asks for
/// a Gosuslugi password. The app remains in clearly-labelled demo mode.
struct KrasnodarDiaryConnector: AuthorizedDiaryConnector {
    func fetchDiary() async throws -> DiarySnapshot {
        throw DiaryConnectorError.credentialsNotIssued
    }
}
