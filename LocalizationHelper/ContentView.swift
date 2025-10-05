//
//  ContentView.swift
//  LocalizationHelper
//
//  Created by Aashish Lamsal on 04/10/2025.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var langManager = LanguageManager.shared
    
    var body: some View {
        VStack(spacing: 20) {
            HStack{
                Spacer()
                Picker("Language", selection: $langManager.currentLanguage) {
                    Text("English").tag("en")
                    Text("German").tag("de")
                    Text("Spanish").tag("es")
                }
                
                .pickerStyle(MenuPickerStyle())
                .padding()
            }
            
            LocalizedText(key: "hello_world")
            LocalizedText(key: "localized_text")
                .foregroundColor(.red)
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}


//https://medium.com/simform-engineering/localize-your-apps-to-support-multiple-languages-ios-localization-in-swiftui-c72d891a3e9


class LanguageManager: ObservableObject {
    
    static let shared = LanguageManager()
    
    @Published var currentLanguage: String = Locale.current.language.languageCode?.identifier ?? "en" {
        didSet {
            UserDefaults.standard.set(currentLanguage, forKey: "AppLanguage")
            Bundle.setLanguage(currentLanguage)
        }
    }
    
    init() {
        if let saved = UserDefaults.standard.string(forKey: "AppLanguage") {
            currentLanguage = saved
            Bundle.setLanguage(saved)
        }
    }
    
}

extension Bundle {
    
    private static var bundle: Bundle?

    static func setLanguage(_ language: String) {
        guard let path = Bundle.main.path(forResource: language, ofType: "lproj") else {
            bundle = nil
            return
        }
        bundle = Bundle(path: path)
    }

    static func localizedString(forKey key: String) -> String {
        bundle?.localizedString(forKey: key, value: nil, table: nil)
        ?? NSLocalizedString(key, comment: "")
    }
}

struct LocalizedText: View {
    
    @ObservedObject var langManager = LanguageManager.shared
    var key: String
    
    var body: some View {
        Text(Bundle.localizedString(forKey: key))
    }
    
}

