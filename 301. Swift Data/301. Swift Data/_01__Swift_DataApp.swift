//
//  _01__Swift_DataApp.swift
//  301. Swift Data
//
//  Created by Nav on 31/12/26.
//

import SwiftUI

@main
struct _01__Swift_DataApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
            SwiftDataIntroView()
          ArchitectureView()
          ModelMacroView()
          ModelContainerView()
          QueryView()
          FetchDescriptorView()
          PredicateView()
          SortingView()
          InsertingView()
          DeletingView()
          RelationshipsView()
          OneToOneView()
          OneToManyView()
          ManyToManyView()
          CascadeDeletionView()
          UniqueConstraintView()
          MigrationView()
          ModelVersioningView()
          PersistenceConfigurationView()
          CloudKitNotesView()
          SDMVVMView()
        }
    }
}
