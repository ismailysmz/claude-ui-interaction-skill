import AppKit
import ApplicationServices
import Foundation

func fail(_ message: String, status: Int32 = 1) -> Never {
    FileHandle.standardError.write(Data((message + "\n").utf8))
    exit(status)
}

let arguments = CommandLine.arguments.dropFirst()
if arguments.elementsEqual(["--check"]) {
    guard CGPreflightPostEventAccess() else {
        fail("Enable Accessibility for the invoking terminal in System Settings.", status: 3)
    }
    print("Mouse event permission is available.")
    exit(0)
}

guard arguments.count == 2,
      let xArgument = arguments.first, let yArgument = arguments.last,
      let x = Double(xArgument), let y = Double(yArgument),
      x.isFinite, y.isFinite else {
    fail("Usage: ui-click X Y | ui-click --check", status: 2)
}

let location = CGPoint(x: x, y: y)
var displayCount: UInt32 = 0
guard CGGetDisplaysWithPoint(location, 0, nil, &displayCount) == .success,
      displayCount > 0 else {
    fail("The point is outside the active displays.", status: 2)
}

guard CGPreflightPostEventAccess() else {
    fail("Enable Accessibility for the invoking terminal in System Settings.", status: 3)
}

guard let source = CGEventSource(stateID: .hidSystemState),
      let down = CGEvent(mouseEventSource: source, mouseType: .leftMouseDown,
                         mouseCursorPosition: location, mouseButton: .left),
      let up = CGEvent(mouseEventSource: source, mouseType: .leftMouseUp,
                       mouseCursorPosition: location, mouseButton: .left) else {
    fail("macOS could not create the mouse events.")
}

down.post(tap: .cghidEventTap)
up.post(tap: .cghidEventTap)
print("Posted one left click. Inspect the interface to verify the result.")
