//
//  ContentView.swift
//  ALERT
//
//  Created by WIN603 on 08/09/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var showAlert : Bool =  false
    
    var alertMessage : Alert {
        Alert(title: Text("Alerta"),message: Text("Prueba de mensaje de alerta"),dismissButton: .default(Text("Aceptar")))
    }
    
    var body: some View {
        VStack(alignment:.center, spacing: 30) {
            Text("Prueba de alerta")
                .font(.largeTitle)
                .foregroundColor(.blue)
                .underline()
            Text("Prueba para hacer una alerta")
                .font(.subheadline)
                .foregroundColor(.green)
                .bold()
            Spacer()
        }
        HStack(alignment:.center, spacing:10) {
            Button(action:{
                self.showAlert.toggle()
            }){
                HStack{
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundColor(.yellow)
                    Text("Alerta")
                        .foregroundColor(.white)
                        .font(.headline)
                }
                .frame(width: 100, height: 50)
                .background(Color.blue)
                .cornerRadius(20)
                .alert(isPresented: $showAlert, content: { self.alertMessage })
            }.buttonStyle(EstiloBoton())
        }
    }
}

#Preview {
    ContentView()
}
