import SwiftUI

enum CoreIcon: String {
    case add = ""
    case agent = ""
    case agents = ""
    case arrowUp = ""
    case check = ""
    case chevronDown = ""
    case close = ""
    case folder = ""
    case inbox = ""
    case laptop = ""
    case pin = ""
    case refresh = ""
    case search = ""
    case account = ""
    case clock = ""
    func image(_ size: CGFloat = 18) -> some View {
        Text(verbatim: rawValue).font(.custom("CursorIcons16-Regular", size: size)).accessibilityHidden(true)
    }
}
