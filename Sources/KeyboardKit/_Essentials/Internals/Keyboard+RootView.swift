//
//  Keyboard+RootView.swift
//  KeyboardKit
//
//  Created by Daniel Saidi on 2022-02-04.
//  Copyright © 2022-2024 Daniel Saidi. All rights reserved.
//

import SwiftUI

extension Keyboard {
    
    /// This view is used as a wrapper view, to make sure it
    /// binds to state that affects your layout.
    struct RootView<ViewType: View>: View {
        
        init(@ViewBuilder _ view: @escaping () -> ViewType) {
            self.view = view
        }
        
        var view: () -> ViewType
        

        /// Only the keyboard context is observed here, since
        /// this view redraws all content when it changes. The
        /// other contexts change often, e.g. with suggestions
        /// on every key press, and their views observe them.
        @EnvironmentObject
        private var keyboardContext: KeyboardContext

        var body: some View {
            view()
                .background(SettingsSyncView())
        }
    }
}

private extension Keyboard {

    /// This view syncs settings to the contexts, without
    /// redrawing the root view when the contexts change.
    struct SettingsSyncView: View {

        @EnvironmentObject
        private var autocompleteContext: AutocompleteContext

        @EnvironmentObject
        private var dictationContext: DictationContext

        @EnvironmentObject
        private var feedbackContext: FeedbackContext

        @EnvironmentObject
        private var keyboardContext: KeyboardContext


        @EnvironmentObject
        private var autocompleteSettings: AutocompleteSettings

        @EnvironmentObject
        private var dictationSettings: DictationSettings

        @EnvironmentObject
        private var feedbackSettings: FeedbackSettings

        @EnvironmentObject
        private var keyboardSettings: KeyboardSettings


        var body: some View {
            Color.clear
                .onChange(of: autocompleteSettings.lastChanged) { _ in
                    autocompleteContext.sync(with: autocompleteSettings)
                }
                .onChange(of: dictationSettings.lastChanged) { _ in
                    dictationContext.sync(with: dictationSettings)
                }
                .onChange(of: feedbackSettings.lastChanged) { _ in
                    feedbackContext.sync(with: feedbackSettings)
                }
                .onChange(of: keyboardSettings.lastChanged) { _ in
                    keyboardContext.sync(with: keyboardSettings)
                }
        }
    }
}
