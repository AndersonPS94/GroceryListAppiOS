//
//  Tip.swift
//  Grocery List
//
//  Created by Anderson Pereira Dos Santos on 31/08/25.
//

import Foundation
import TipKit

struct ButtonTip: Tip {
    var title: Text = Text("Comidas Essenciais")
    var message: Text? = Text("Adicione alguns items a lista de pedidos!")
    var image: Image? = Image(systemName: "info.circle")
}
