import SwiftUI

@main
struct BAGETDIARYApp: App {
    @StateObject private var store = DiaryStore()
    var body: some Scene {
        WindowGroup {
            RootTabView().environmentObject(store)
                .preferredColorScheme(.dark)
                .tint(DiaryTheme.accent)
        }
    }
}
