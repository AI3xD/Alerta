//
//  EstiloBoton.swift
//  ALERT
//
//  Created by WIN603 on 08/09/25.
//

import SwiftUI

struct EstiloBoton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .foregroundColor(.white)
            .background(Color.blue)
            .frame(width: 100, height: 50)
            .cornerRadius(10)
    }
}

