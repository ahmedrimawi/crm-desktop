import Cocoa
import FlutterMacOS

extension NSToolbarItem.Identifier {
    static let profile = NSToolbarItem.Identifier("profile")
    static let notification = NSToolbarItem.Identifier("notification")
    static let settings = NSToolbarItem.Identifier("settings")
    static let appBranding = NSToolbarItem.Identifier("appBranding")
    static let pageTitle = NSToolbarItem.Identifier("pageTitle")
}

class MainFlutterWindow: NSWindow, NSToolbarDelegate {

    // MARK: - State
    private var isLoggedIn = false
    private var currentPageTitle = ""
    private var userFullName = ""
    private var userRole = ""
    private var flutterController: FlutterViewController?

    override func awakeFromNib() {

        let flutterViewController = FlutterViewController()
        self.flutterController = flutterViewController

        let windowFrame = self.frame
        self.contentViewController = flutterViewController
        self.setFrame(windowFrame, display: true)

        RegisterGeneratedPlugins(registry: flutterViewController)

        setupMethodChannel(flutterViewController)
        setupToolbar()

        super.awakeFromNib()
    }

    // MARK: - Flutter Method Channel
    private func setupMethodChannel(_ controller: FlutterViewController) {

        let channel = FlutterMethodChannel(
            name: "app/login",
            binaryMessenger: controller.engine.binaryMessenger
        )

        channel.setMethodCallHandler { [weak self] call, result in
            guard let self = self else { return }

            switch call.method {

            case "loginSuccess":
                self.showProfile(true)
                result("OK")

            case "updatePageTitle":

                if let title = call.arguments as? String {
                    self.currentPageTitle = title
                    self.setupToolbar()
                }

                result("OK")
            
            case "setUserInfo":

                if let args = call.arguments as? [String: Any] {

                    self.userFullName = args["fullName"] as? String ?? ""
                    self.userRole = args["role"] as? String ?? ""
                }

                result("OK")

            default:
                result(FlutterMethodNotImplemented)
            }
        }
    }

    private func createCircleIcon(
    systemName: String,
    action: Selector
) -> NSView {

    let iconSize: CGFloat = 38

    // Outer container controls spacing between toolbar items
    let container = NSView(
        frame: NSRect(
            x: 0,
            y: 0,
            width: iconSize + 8,
            height: iconSize
        )
    )

    let button = NSButton(
        frame: container.bounds
    )

    button.isBordered = false
    button.bezelStyle = .regularSquare
    button.wantsLayer = true

    // Circle background
    button.layer?.backgroundColor =
        NSColor.windowBackgroundColor.cgColor
    button.layer?.cornerRadius = iconSize / 2

    // NO BORDER
    button.layer?.borderWidth = 0

    // Shadow
    button.layer?.shadowColor = NSColor.black.cgColor
    button.layer?.shadowOpacity = 0.08
    button.layer?.shadowRadius = 15
    button.layer?.shadowOffset = CGSize(width: 0, height: -1)

    // SF Symbol
    let image = NSImage(
        systemSymbolName: systemName,
        accessibilityDescription: nil
    )

    image?.isTemplate = true
    button.image = image
    button.imagePosition = .imageOnly
    button.contentTintColor = .labelColor

    // Bigger icon
    let config = NSImage.SymbolConfiguration(
        pointSize: 18,
        weight: .regular
    )

    button.image = image?.withSymbolConfiguration(config)

    button.target = self
    button.action = action
    button.sendAction(on: .leftMouseUp)

    container.addSubview(button)

    return container
}

    // MARK: - Toolbar Setup
    private func setupToolbar() {

        let toolbar = NSToolbar(identifier: "MainToolbar")
        toolbar.delegate = self
        toolbar.displayMode = .iconOnly
        toolbar.allowsUserCustomization = false
        toolbar.autosavesConfiguration = false

        self.toolbar = toolbar

        self.toolbarStyle = .unified
        self.titleVisibility = .hidden
        self.titlebarAppearsTransparent = true
    }

    // MARK: - Show / Hide Profile
    private func showProfile(_ show: Bool) {
        isLoggedIn = show

        setupToolbar()
    }

    // MARK: - Toolbar Items
    func toolbarAllowedItemIdentifiers(_ toolbar: NSToolbar) -> [NSToolbarItem.Identifier] {

        var items: [NSToolbarItem.Identifier] = [
        .appBranding
        ]

        if isLoggedIn {
            items.append(.pageTitle)
        }

        items.append(.flexibleSpace)
        items.append(.notification)
        items.append(.settings)

        if isLoggedIn {
            items.append(.space)
            items.append(.profile)
        }

        return items
    }

    func toolbarDefaultItemIdentifiers(_ toolbar: NSToolbar) -> [NSToolbarItem.Identifier] {

        var items: [NSToolbarItem.Identifier] = [
        .appBranding
            ]

            if isLoggedIn {
                items.append(.pageTitle)
            }

            items.append(.flexibleSpace)
            items.append(.notification)
            items.append(.settings)

            if isLoggedIn {
                items.append(.space)
                items.append(.profile)
            }

            return items
    }

    // MARK: - Toolbar Item Factory
    func toolbar(
        _ toolbar: NSToolbar,
        itemForItemIdentifier itemIdentifier: NSToolbarItem.Identifier,
        willBeInsertedIntoToolbar flag: Bool
    ) -> NSToolbarItem? {

        let item = NSToolbarItem(itemIdentifier: itemIdentifier)

        switch itemIdentifier {

        case .appBranding:
            item.view = createBrandingView()
        
        case .pageTitle:
            item.view = createPageTitleView()

        case .notification:
            item.view = createCircleIcon(
                systemName: "bell",
                action: #selector(notificationTapped)
            )

        case .settings:
            item.view = createCircleIcon(
                systemName: "gearshape",
                action: #selector(settingsTapped)
            )

        case .profile:
            item.view = createCircleIcon(
                systemName: "person.crop.circle",
                action: #selector(profileTapped)
            )

        default:
            return nil
        }

        return item
    }

    private func createPageTitleView() -> NSView {

    let label = NSTextField(labelWithString: currentPageTitle)

    label.font = NSFont.systemFont(
        ofSize: 18,
        weight: .semibold
    )

    label.textColor = .labelColor

    label.sizeToFit()

    let container = NSView(
        frame: NSRect(
            x: 0,
            y: 0,
            width: label.frame.width + 10,
            height: 32
        )
    )

    label.frame.origin = CGPoint(x: 0, y: 6)

    container.addSubview(label)

    return container
}

    // MARK: - Branding View
    private func createBrandingView() -> NSView {

        let container = NSView(frame: NSRect(x: 0, y: 0, width: 150, height: 32))

        let imageView = NSImageView(frame: NSRect(x: 12, y: 4, width: 24, height: 24))
        imageView.image = NSImage(named: "AppIcon")
        imageView.imageScaling = .scaleProportionallyUpOrDown

        let label = NSTextField(labelWithString: "My App")
        label.frame = NSRect(x: 36, y: 5, width: 100, height: 20)
        label.font = NSFont.systemFont(ofSize: 13, weight: .semibold)
        label.isBezeled = false
        label.drawsBackground = false
        label.isEditable = false

        container.addSubview(imageView)
        container.addSubview(label)

        return container
    }

    // MARK: - Actions
    @objc private func notificationTapped() {
        print("Notification clicked")
    }

    @objc private func settingsTapped() {
        print("Settings clicked")
    }

   @objc private func profileTapped(_ sender: NSButton) {

        let menu = NSMenu()

        let userItem = NSMenuItem()
        let attributedString = NSMutableAttributedString()

        attributedString.append(
            NSAttributedString(
                string: "\(userFullName)\n",
                attributes: [
                    .foregroundColor: NSColor(
                    red: 33/255,
                    green: 37/255,
                    blue: 41/255,
                    alpha: 1
                    ),
                    .font: NSFont.systemFont(ofSize: 12, weight: .semibold)
                ]
            )
        )

        attributedString.append(
            NSAttributedString(
                string: "(",
                attributes: [
                    .foregroundColor: NSColor(
                    red: 33/255,
                    green: 37/255,
                    blue: 41/255,
                    alpha: 1
                     ),
                    .font: NSFont.systemFont(ofSize: 11, weight: .regular)
                ]
            )
        )

        attributedString.append(
            NSAttributedString(
                string: userRole,
                attributes: [
                    .foregroundColor: NSColor(
                    red: 33/255,
                    green: 37/255,
                    blue: 41/255,
                    alpha: 1
                     ),
                    .font: NSFont.systemFont(ofSize: 11, weight: .regular)
                ]
            )
        )

         attributedString.append(
            NSAttributedString(
                string: ")",
                attributes: [
                    .foregroundColor: NSColor(
                    red: 33/255,
                    green: 37/255,
                    blue: 41/255,
                    alpha: 1
                     ),
                    .font: NSFont.systemFont(ofSize: 11, weight: .regular)
                ]
            )
        )

        userItem.attributedTitle = attributedString
        userItem.isEnabled = false

        menu.addItem(userItem)

        menu.addItem(NSMenuItem.separator())

        let logoutItem = NSMenuItem(
            title: "Logout",
            action: #selector(logoutTapped),
            keyEquivalent: ""
        )

        logoutItem.target = self

        logoutItem.image = NSImage(
            systemSymbolName: "rectangle.portrait.and.arrow.right",
            accessibilityDescription: nil
        )

        menu.addItem(logoutItem)

        NSMenu.popUpContextMenu(
            menu,
            with: NSApp.currentEvent!,
            for: sender
        )
    }

    @objc private func logoutTapped() {

        userFullName = ""
        userRole = ""
        currentPageTitle = ""

        showProfile(false)

        flutterController?.engine.binaryMessenger

        let channel = FlutterMethodChannel(
            name: "app/login",
            binaryMessenger: flutterController!.engine.binaryMessenger
        )

        channel.invokeMethod("logout", arguments: nil)
    }
}