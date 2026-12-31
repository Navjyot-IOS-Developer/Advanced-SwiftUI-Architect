//
//  _00__App_ProtocolApp.swift
//  300. App Protocol
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

@main
struct _00__App_ProtocolApp: App {
    var body: some Scene {
        WindowGroup {
          AppRootView().environment(AppSettings())
        }
    }
}
