import SwiftUI
enum DiaryTheme {
    static let bg = Color(red:0.035,green:0.04,blue:0.055)
    static let card = Color(red:0.09,green:0.095,blue:0.13)
    static let accent = Color(red:0.59,green:0.41,blue:0.98)
    static let muted = Color.white.opacity(0.55)
}
struct DiaryCard<Content:View>:View {
    @ViewBuilder var content:Content
    var body: some View {
        VStack(alignment:.leading,spacing:12){content}
            .padding(16).frame(maxWidth:.infinity,alignment:.leading)
            .background(DiaryTheme.card,in:RoundedRectangle(cornerRadius:20))
    }
}
struct DemoTag:View {
    var body:some View {
        Label("ДЕМО · данные не из школьного аккаунта",systemImage:"info.circle.fill")
            .font(.caption).foregroundStyle(.orange)
    }
}
