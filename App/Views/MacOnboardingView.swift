
import Komponents
import SwiftUI

struct MacOnboardingView: View {
    @AppStorage(wrappedValue: .grid, "DisplayMode", store: defaults) var displayMode: DisplayMode
    @AppStorage(wrappedValue: true, "SaveRecentAlbums", store: defaults) var saveRecentAlbums: Bool
    @AppStorage(wrappedValue: true, "ShowSaveAnimation", store: defaults) var showSaveAnimation: Bool
    @AppStorage(wrappedValue: false, "AutoSelectSearch", store: defaults) var autoSelectFirstSearchResult: Bool
    @AppStorage(wrappedValue: .everywhere, "SearchScope", store: defaults) var searchScope: SearchScope
    @AppStorage(wrappedValue: false, "AutoOpenKeyboard", store: defaults) var autoOpenKeyboard: Bool
    @AppStorage(wrappedValue: false, "MultipleAlbumSelection", store: defaults) var multipleAlbumSelection: Bool
    @AppStorage(wrappedValue: false, "NoAlbumSelection", store: defaults) var noAlbumSelection: Bool
    @AppStorage(wrappedValue: Data(), "RecentAlbums", store: defaults) var recentAlbumsData: Data

    var body: some View {
        TabView {
            Tab("EnableExtension.Title", systemImage: "puzzlepiece.extension") {
                VStack(spacing: 16.0) {
                    VStack(alignment: .center, spacing: 10.0) {
                        Text("EnableExtension.1")
                            .multilineTextAlignment(.center)
                        Image(systemName: "arrow.down")
                            .font(.title2)
                        Text("EnableExtension.2")
                            .multilineTextAlignment(.center)
                        Image(systemName: "arrow.down")
                            .font(.title2)
                        Text("EnableExtension.3")
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    Link(destination: URL(
                        string:
                            "x-apple.systempreferences:com.apple.LoginItems-Settings.extension?ExtensionItems"
                    )!) {
                        Text("EnableExtension.OpenSystemSettings")
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding(24.0)
                .frame(width: 480.0)
            }
            Tab("Onboarding.Title", systemImage: "questionmark.circle") {
                VStack(spacing: 16.0) {
                    VStack(alignment: .center, spacing: 10.0) {
                        Text("Onboarding.1.\(Image(systemName: "square.and.arrow.up"))")
                            .multilineTextAlignment(.center)
                        Image(systemName: "arrow.down")
                            .font(.title2)
                        Image(.onboardingIcon)
                            .resizable()
                            .frame(width: 64.0, height: 64.0)
                            .clipShape(.rect(cornerRadius: 14.0))
                            .shadow(radius: 2.0, y: 2.0)
                        Text("Onboarding.2")
                            .multilineTextAlignment(.center)
                        Image(systemName: "arrow.down")
                            .font(.title2)
                        Text("Onboarding.3")
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    ShareLink(
                        item: Image(xpImage: XPImage(resource: .sample)),
                        preview: SharePreview(
                            "Shared.SamplePhoto",
                            image: Image(xpImage: XPImage(resource: .sample))
                        )
                    ) {
                        Label("Onboarding.Share", systemImage: "square.and.arrow.up")
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding(24.0)
                .frame(width: 480.0)
            }
            Tab("Settings.Title", systemImage: "gear") {
                Form {
                    Picker("Settings.DisplayMode", selection: $displayMode) {
                        Text("Settings.DisplayMode.Grid")
                            .tag(DisplayMode.grid)
                        Text("Settings.DisplayMode.List")
                            .tag(DisplayMode.list)
                        Text("Settings.DisplayMode.Panels")
                            .tag(DisplayMode.panels)
                    }
                    .fixedSize()
                    Toggle("Settings.EnableSaveAnimation", isOn: $showSaveAnimation)

                    Divider()
                        .padding(.vertical, 4.0)

                    LabeledContent("Settings.Behaviors") {
                        VStack(alignment: .leading, spacing: 6.0) {
                            Toggle("Settings.SaveRecents", isOn: $saveRecentAlbums)
                            Toggle("Settings.AutoOpenKeyboard", isOn: $autoOpenKeyboard)
                        }
                    }

                    Divider()
                        .padding(.vertical, 4.0)

                    Picker("Settings.SearchIn", selection: $searchScope) {
                        Text("Settings.SearchIn.CurrentFolder")
                            .tag(SearchScope.currentFolder)
                        Text("Settings.SearchIn.Everywhere")
                            .tag(SearchScope.everywhere)
                    }
                    .fixedSize()
                    Toggle("Settings.AutoSelectFirstSearchResult", isOn: $autoSelectFirstSearchResult)

                    Divider()
                        .padding(.vertical, 4.0)

                    LabeledContent("Settings.Selection") {
                        VStack(alignment: .leading, spacing: 6.0) {
                            Toggle("Settings.MultipleAlbumSelection", isOn: $multipleAlbumSelection)
                            Toggle("Settings.NoAlbumSelection", isOn: $noAlbumSelection)
                        }
                    }
                }
                .formStyle(.columns)
                .fixedSize()
                .padding(24.0)
                .frame(width: 480.0)
            }
            Tab("About.Title", systemImage: "info.circle") {
                VStack(alignment: .center, spacing: 8.0) {
                    Text("About.Developer")
                        .font(.title3)
                    Divider()
                    Text("About.SourceCode")
                    Link(destination: URL(string: "https://github.com/katagaki/Bromides")!) {
                        Text("katagaki/Bromides")
                    }
                }
                .padding(24.0)
                .frame(width: 480.0)
            }
        }
        .onChange(of: saveRecentAlbums) { oldValue, newValue in
            if oldValue && !newValue {
                recentAlbumsData = Data()
            }
        }
    }
}

#Preview(traits: .fixedLayout(width: 600, height: 500)) {
    MacOnboardingView()
}
