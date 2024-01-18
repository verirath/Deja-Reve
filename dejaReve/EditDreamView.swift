//
//  EditDreamView.swift
//  dejaReve
//
//  Created by Verena Rath on 16.01.24.
//

import Foundation
import SwiftUI

struct EditDreamView: View {
    @Binding var dream: Dream

    var body: some View {
        Form {
            TextField("Title", text: $dream.title)
            TextField("Description", text: $dream.descr)
            // Add more fields as needed
        }
        .navigationBarTitle("Edit Dream", displayMode: .inline)
    }
}
