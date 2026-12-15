
import Komponents
import SwiftUI

struct OnboardingView: View {
    @Environment(\.horizontalSizeClass) var horizontalSizeClass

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
        NavigationStack {
            Group {
                #if os(iOS)
                if horizontalSizeClass == .regular {
                    regularLayout
                } else {
                    compactLayout
                }
                #else
                compactLayout
                #endif
            }
            .navigationTitle("Bromides")
            .modifier(OnboardingShareBarModifier())
            .onChange(of: saveRecentAlbums) { oldValue, newValue in
                if oldValue && !newValue {
                    recentAlbumsData = Data()
                }
            }
        }
    }

    @ViewBuilder
    private var compactLayout: some View {
        List {
            onboardingSection
            settingsSections
            sourceCodeSection
        }
        #if os(iOS)
        .listSectionSpacing(.compact)
        #endif
    }

    #if os(iOS)
    @ViewBuilder
    private var regularLayout: some View {
        if #available(iOS 27.1, *) {
            ArrangementView {
                List {
                    onboardingSection
                    sourceCodeSection
                }
                .listSectionSpacing(.compact)
                .contentMargins(.trailing, 10.0, for: .scrollContent)
            } secondary: {
                List {
                    settingsSections
                }
                .listSectionSpacing(.compact)
                .contentMargins(.leading, 10.0, for: .scrollContent)
            }
            .arrangementViewStyle(.split)
        } else {
            HStack(spacing: 0.0) {
                List {
                    onboardingSection
                    sourceCodeSection
                }
                .listSectionSpacing(.compact)
                .contentMargins(.trailing, 10.0, for: .scrollContent)
                List {
                    settingsSections
                }
                .listSectionSpacing(.compact)
                .contentMargins(.leading, 10.0, for: .scrollContent)
            }
        }
    }
    #endif

    @ViewBuilder
    private var onboardingSection: some View {
        Section {
            VStack(alignment: .center, spacing: 10.0) {
                Text("Onboarding.1.\(Image(systemName: "square.and.arrow.up"))")
                    .multilineTextAlignment(.center)
                Image(systemName: "arrow.down")
                    .font(.title2)
                Image(.onboardingIcon)
                    .resizable()
                    .frame(width: 64.0, height: 64.0)
                    .shadow(radius: 2.0, y: 2.0)
                Text("Onboarding.2")
                    .multilineTextAlignment(.center)
                Image(systemName: "arrow.down")
                    .font(.title2)
                Text("Onboarding.3")
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
        } header: {
            ListSectionHeader(text: "Onboarding.Title")
        }
    }

    @ViewBuilder
    private var settingsSections: some View {
        Section {
            Picker(selection: $displayMode) {
                Text("Settings.DisplayMode.Grid")
                    .tag(DisplayMode.grid)
                Text("Settings.DisplayMode.List")
                    .tag(DisplayMode.list)
                Text("Settings.DisplayMode.Panels")
                    .tag(DisplayMode.panels)
            } label: {
                Text("Settings.DisplayMode")
            }
            Toggle("Settings.EnableSaveAnimation", isOn: $showSaveAnimation)
        } header: {
            ListSectionHeader(text: "Settings.Appearance")
        }
        Section {
            Toggle("Settings.SaveRecents", isOn: $saveRecentAlbums)
            Toggle("Settings.AutoOpenKeyboard", isOn: $autoOpenKeyboard)
        } header: {
            ListSectionHeader(text: "Settings.Behaviors")
        }
        Section {
            Toggle("Settings.AutoSelectFirstSearchResult", isOn: $autoSelectFirstSearchResult)
            Picker(selection: $searchScope) {
                Text("Settings.SearchIn.CurrentFolder")
                    .tag(SearchScope.currentFolder)
                Text("Settings.SearchIn.Everywhere")
                    .tag(SearchScope.everywhere)
            } label: {
                Text("Settings.SearchIn")
            }
        } header: {
            ListSectionHeader(text: "Settings.Search")
        }
        Section {
            Toggle("Settings.MultipleAlbumSelection", isOn: $multipleAlbumSelection)
            Toggle("Settings.NoAlbumSelection", isOn: $noAlbumSelection)
        } header: {
            ListSectionHeader(text: "Settings.Selection")
        }
    }

    @ViewBuilder
    private var sourceCodeSection: some View {
        Section {
            Link(destination: URL(string: "https://github.com/katagaki/Bromides")!) {
                HStack {
                    Text("Settings.GitHub")
                    Spacer()
                    Text(verbatim: "katagaki/Bromides")
                        .foregroundStyle(.secondary)
                }
                .tint(.primary)
            }
        }
    }
}

private struct OnboardingShareBarModifier: ViewModifier {
    func body(content: Content) -> some View {
        #if os(iOS)
        if #available(iOS 27.1, *) {
            AdaptiveShareBarContainer {
                content
            }
        } else {
            content.safeAreaInset(edge: .bottom, spacing: 0.0) {
                bottomShareButton
            }
        }
        #else
        content.safeAreaInset(edge: .bottom, spacing: 0.0) {
            bottomShareButton
        }
        #endif
    }

    private var bottomShareButton: some View {
        ShareLink(
            item: Image(xpImage: XPImage(resource: .sample)),
            preview: SharePreview(
                "Shared.SamplePhoto",
                image: Image(xpImage: XPImage(resource: .sample))
            )
        ) {
            Label("Onboarding.Share", systemImage: "square.and.arrow.up")
                .padding(.horizontal, 16.0)
                .padding(.vertical, 8.0)
                .frame(maxWidth: .infinity)
                .bold()
        }
        .buttonStyle(.glassProminent)
        .clipShape(.capsule)
        .shadow(color: .black.opacity(0.3), radius: 4.0, y: 3.0)
        .padding()
    }
}

#if os(iOS)
@available(iOS 27.1, *)
private struct AdaptiveShareBarContainer<Content: View>: View {
    @Environment(\.toolbarVerticalEdge) var toolbarVerticalEdge
    @ViewBuilder var content: () -> Content

    var body: some View {
        if toolbarVerticalEdge != nil {
            content()
                .toolbar {
                    ToolbarSpacer(.flexible, placement: .bottomBar)
                    ToolbarItem(placement: .bottomBar) {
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
                        .clipShape(.capsule)
                    }
                }
        } else {
            content()
                .safeAreaInset(edge: .bottom, spacing: 0.0) {
                    ShareLink(
                        item: Image(xpImage: XPImage(resource: .sample)),
                        preview: SharePreview(
                            "Shared.SamplePhoto",
                            image: Image(xpImage: XPImage(resource: .sample))
                        )
                    ) {
                        Label("Onboarding.Share", systemImage: "square.and.arrow.up")
                            .padding(.horizontal, 16.0)
                            .padding(.vertical, 8.0)
                            .frame(maxWidth: .infinity)
                            .bold()
                    }
                    .buttonStyle(.glassProminent)
                    .clipShape(.capsule)
                    .shadow(color: .black.opacity(0.3), radius: 4.0, y: 3.0)
                    .padding()
                }
        }
    }
}
#endif

#Preview {
    OnboardingView()
}
