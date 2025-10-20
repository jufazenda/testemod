

import SwiftUI


struct MyButton: View {
    private let text: String
    private let image: String?
    private let action: () -> Void
    
    public init(text: String, image: String?, action: @escaping () -> Void) {
        self.text = text
        self.image = image
        self.action = action
    }
    
    var body: some View {
        
        Button {
            action()
        } label: {
            HStack(spacing: 8) {
                if let image {
                    Image(systemName: image)
                        .font(.system(size: 20))
                }
                
                Text(text)
            }
        }
       
    }
}
