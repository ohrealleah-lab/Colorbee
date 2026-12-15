import AppKit
import ColorbeeCore

@MainActor
enum MainMenu {
    static func make() -> NSMenu {
        let main = NSMenu()
        main.addItem(submenu(appMenu()))
        main.addItem(submenu(fileMenu()))
        main.addItem(submenu(editMenu()))
        main.addItem(submenu(viewMenu()))
        main.addItem(submenu(imageMenu()))
        main.addItem(submenu(layerMenu()))
        main.addItem(submenu(pageMenu()))
        main.addItem(submenu(adjustmentsMenu()))
        main.addItem(submenu(effectsMenu()))
        main.addItem(submenu(redactMenu()))

        let window = windowMenu()
        main.addItem(submenu(window))
        NSApp.windowsMenu = window

        let help = NSMenu(title: "Help")
        help.addItem(item("Colorbee Paint Help", "showHelp:", "?"))
        // Every page as a quick link, in the contents page's order (Leah, 2026-10-22).
        for guides in [true, false] {
            help.addItem(.sectionHeader(title: guides ? "Guides" : "Reference"))
            for page in HelpPage.allCases where page.isGuide == guides {
                let link = item(page.title, "openHelpPage:")
                link.tag = HelpPage.allCases.firstIndex(of: page)!
                link.toolTip = page.summary
                help.addItem(link)
            }
        }
        main.addItem(submenu(help))
        NSApp.helpMenu = help
        return main
    }

    /// Hover text for every command, keyed by its action.
    static let tooltips: [String: String] = [
        "orderFrontStandardAboutPanel:": "Version and credits.",
        "showHelp:": "How to use Colorbee Paint: guides for the main jobs, and every tool, menu and setting.",
        "showSettings:": "Appearance, PDF resolution, keyboard shortcuts and export presets.",
        "hide:": "Hide Colorbee Paint's windows until you switch back.",
        "hideOtherApplications:": "Hide every other app's windows.",
        "unhideAllApplications:": "Show every app's windows again.",
        "terminate:": "Quit Colorbee Paint. Your work is saved automatically.",
        "newDocument:": "Start a new blank 1920 × 1080 image.",
        "openDocument:": "Open an image (PNG, JPEG, HEIC, TIFF, GIF, BMP or WebP) or a Colorbee Paint project.",
        "clearRecentDocuments:": "Forget the list of recently opened images.",
        "performClose:": "Close this window.",
        "saveDocument:": "Save the image. Untitled images ask for a name and format.",
        "saveDocumentAs:": "Save a copy under a new name or in another format.",
        "duplicateDocument:": "Open a copy of this image in a new window.",
        "revertDocumentToSaved:": "Throw away changes since the last save.",
        "exportDocument:": "Save a copy in any format, with a quality setting for JPEG and HEIC.",
        "exportPDF:": "Save every page as a PDF, in order. Pixels only: no text under a redaction, and no details about who made it.",
        "exportPreset:": "Save a PNG at this exact size; the aspect ratio is kept and nothing is enlarged.",
        "undo:": "Undo the last change.",
        "redo:": "Redo the change you just undid.",
        "undoOnActiveLayer:": "Undo the active layer's last change only, leaving later changes on other layers in place.",
        "revertLayer:": "Put the active layer's pixels back as they were at the last save.",
        "cut:": "Copy the selection to the clipboard, then clear it.",
        "copy:": "Copy the selection (or the whole image) to the clipboard as a PNG.",
        "copyMerged:": "Copy the selection as all visible layers show it together.",
        "copyText:": "Copy the text in the selection, or the whole page, as plain text. Read on this Mac.",
        "copyColorHex:": "Copy the hex code of the color under the pointer, as the status bar shows it (sRGB).",
        "pasteIntoNewImage:": "Open the clipboard image as a new document at its own size.",
        "showCanvasProperties:": "Change the canvas size or make its background transparent.",
        "toggleHistoryPanel:": "Show or hide every step you've taken, to jump back to any of them.",
        "toggleClipboardPanel:": "Show or hide the last 10 images you copied or pasted.",
        "toggleInfoPanel:": "Show or hide the image's details: file, size, color profile and how the photo was taken.",
        "toggleRulers:": "Show or hide pixel rulers along the canvas.",
        "toggleStatusBar:": "Show or hide the bar along the bottom of the window.",
        "shareDocument:": "Send the image with AirDrop, Messages, Mail and more.",
        "setDesktopPicture:": "Use the image as your desktop picture.",
        "runPageLayout:": "Choose the paper size and orientation for printing.",
        "printDocument:": "Print the image, scaled to fit the page.",
        "toggleSidebar:": "Show or hide the whole sidebar on the right, with the panels you last had open.",
        "toggleLayers:": "Show or hide the Layers panel.",
        "togglePageSidebar:": "Show or hide the pages, down the left side.",
        "newPage:": "Add a blank page after this one, the same size, filled with Color 2.",
        "duplicatePage:": "Copy this page, with its layers, just after it.",
        "deletePage:": "Remove this page from the document.",
        "movePageUp:": "Move this page one place earlier.",
        "movePageDown:": "Move this page one place later.",
        "previousPage:": "Show the page before this one.",
        "nextPage:": "Show the page after this one.",
        "toggleAdjustmentsPanel:": "Show or hide the Adjustments panel, where an adjustment layer's settings live.",
        "newAdjustmentLayer:": "Add an adjustment layer: it changes how the layers below look, without changing their pixels.",
        "applyAdjustment:": "Merge the active adjustment layer and the layers below it into one layer, keeping the look.",
        "rasterizeText:": "Make the active text layer plain pixels that look the same, so you can paint on it.",
        "newLayer:": "Add a transparent layer above the active one.",
        "duplicateLayer:": "Copy the active layer (or every chosen layer), with its settings, just above it.",
        "deleteLayer:": "Delete the active layer, or every chosen layer. The only layer, or a locked one, can't be deleted.",
        "mergeDown:": "Combine the active layer into the one below, or the chosen layers into one, keeping how they look.",
        "mergeVisible:": "Combine every visible layer into one. Hidden layers stay.",
        "toggleLayerTransparencyLock:": "Recolor the layer but keep its clear area clear, so a cutout or shape keeps its outline.",
        "alignLeft:": "Line up the chosen layers' left edges (one layer: with the canvas; with a selection: with it).",
        "alignCenters:": "Line up the chosen layers' centers, across.",
        "alignRight:": "Line up the chosen layers' right edges.",
        "alignTop:": "Line up the chosen layers' top edges.",
        "alignMiddle:": "Line up the chosen layers' middles, down.",
        "alignBottom:": "Line up the chosen layers' bottom edges.",
        "distributeHorizontally:": "Space three or more chosen layers with equal gaps across.",
        "distributeVertically:": "Space three or more chosen layers with equal gaps down.",
        "stampVisible:": "Add a layer holding everything visible, merged, and keep the layers as they are.",
        "selectAllLayers:": "Choose every layer, to change or move them together.",
        "addLayerMask:": "Add a mask to the active layer, to hide parts of it without erasing them. With a selection, only the selection shows.",
        "addLayerMaskHidingAll:": "Add a mask that hides the whole layer, to paint back the parts you want with white.",
        "toggleLayerMask:": "Turn the active layer's mask off, so the whole layer shows, or on again.",
        "invertLayerMask:": "Swap what the mask shows and hides.",
        "applyLayerMask:": "Make the mask permanent: what it hides is erased from the layer, and the mask goes.",
        "deleteLayerMask:": "Remove the mask; the whole layer shows again.",
        "groupLayers:": "Put the chosen layers in a new group, to fold, hide, fade or move them together.",
        "ungroupLayers:": "Take the layers out of the active group, leaving them where they are.",
        "flattenImage:": "Combine all visible layers into one and drop hidden layers.",
        "toggleLayerVisibility:": "Hide or show the active layer, or every chosen layer.",
        "toggleLayerLock:": "Lock the active layer (or every chosen layer) against changes, or unlock it.",
        "showLayerProperties:": "Rename the active layer and change its blend mode and opacity.",
        "paste:": "Paste an image as a selection you can move and resize.",
        "delete:": "Clear the selected pixels to Color 2 (or transparency).",
        "selectAll:": "Select the whole image.",
        "deselect:": "Remove the selection, placing any moved pixels.",
        "invertSelection:": "Select everything that isn't selected, and nothing that is.",
        "showColorRange:": "Select the colors you click in the picture, and colors near them.",
        "showGraduatedSelection:": "Drag a line: fully selected where it starts, fading to nothing where it ends.",
        "showLuminanceRange:": "Select by brightness: the shadows, midtones or highlights.",
        "pasteInPlace:": "Paste exactly where the copied pixels came from, in this image or another one.",
        "trim:": "Crop away a transparent or one-color border in one click.",
        "newSnapshot:": "Name the image as it is now, so you can go back to it from the History panel.",
        "showFeather:": "Soften the selection's edge, so changes fade out across it.",
        "showExpandSelection:": "Grow the selection outward by a number of pixels.",
        "showContractSelection:": "Shrink the selection inward by a number of pixels.",
        "showSmoothSelection:": "Round off the selection's ragged edges and remove stray specks.",
        "zoomIn:": "Zoom in one step.",
        "zoomOut:": "Zoom out one step.",
        "actualSize:": "Show the image at 100%, one image pixel per screen point.",
        "zoomToFit:": "Fit the whole image in the window.",
        "togglePixelGrid:": "Show a line between pixels at 400% zoom and above.",
        "toggleBeforeAfter:": "Compare the image now with how it was opened or last saved.",
        "toggleFullScreen:": "Fill the screen with this window.",
        "cropToSelection:": "Trim the image to the selection's edges.",
        "applyOrientation:": "Turn or mirror the selection, or the whole image if nothing is selected.",
        "showResizeSkew:": "Change the size of the selection (or whole image) by percent or pixels, or slant it.",
        "setSymmetry:": "Mirror pencil, brush and eraser strokes across the image's center lines.",
        "invertColors:": "Turn colors into their opposites (black becomes white).",
        "showHueSaturation:": "Shift colors around the color wheel, or make them more or less vivid.",
        "desaturate:": "Turn the selection or image to grayscale.",
        "showAdjustPhoto:": "Exposure, light, color and detail sliders, Auto, and filters, in a panel at the side.",
        "applySameAsLastPhoto:": "Apply the Adjust Photo settings you last used again, to the selection or layer.",
        "copyPhotoSettings:": "Copy the active Adjust Photo layer's settings, to paste onto another picture.",
        "pastePhotoSettings:": "Open Adjust Photo with the copied settings, or give them to the active Adjust Photo layer.",
        "pastePhotoSettingsAsLayer:": "Add an Adjust Photo layer with the copied settings.",
        "showLevels:": "Set the black point, white point and midtones, with a histogram. Auto sets them from the image.",
        "autoContrast:": "Stretch the darkest pixels to black and the lightest to white, in one step.",
        "showCurves:": "Reshape the tones with a curve, for all colors together or one at a time.",
        "showSepia:": "Give the selection or image warm brown tones.",
        "showPosterize:": "Reduce each color channel to a few levels, for a flat poster look.",
        "removeRedEye:": "Turn red pupils from a flash dark. With a selection, fixes the red inside it. On this Mac.",
        "showMotionBlur:": "Streak the selection or image along an angle, as if it moved.",
        "showAddNoise:": "Add grain, in color or monochrome.",
        "showEmboss:": "Turn the selection or image into a gray relief.",
        "selectSubject:": "Select the main subject of a photo, found on this Mac. With several, click the one you want.",
        "removeBackground:": "Make everything but the photo's subject transparent, with soft edges. Found on this Mac; nothing is uploaded.",
        "liftSubject:": "Copy the photo's subject onto a new layer, leaving this one as it is.",
        "showCrop:": "Crop with a box you drag: free, a set shape, or an exact pixel size.",
        "showStraighten:": "Turn the image a little to level a horizon or a crooked scan.",
        "showPerspective:": "Square up a photo of a whiteboard, a document or a building.",
        "showDropShadow:": "A soft shadow behind the image or the selected object, following its shape. The canvas grows to fit.",
        "showBorder:": "An outline around the image or the selected object, following its shape. The canvas grows to fit.",
        "showSpotlight:": "Dim, blur or desaturate everything outside the selection. Select the area to keep first.",
        "showVignette:": "Darken (or lighten) toward the edges of the selection or image.",
        "showGaussianBlur:": "Blur the selection (or image). Each separate selected area is blurred on its own.",
        "showPixelate:": "Turn the selection (or image) into large square blocks.",
        "showSharpen:": "Make edges crisper.",
        "applySolidFill:": "Cover every selected area with Color 1. The most secure way to hide text.",
        "batchRedactBlur:": "Blur every selected area, each on its own, as one step.",
        "batchRedactPixelate:": "Pixelate every selected area, each on its own, as one step.",
        "showAutoRedact:": "Find emails, phone numbers, keys and more on this Mac, then hide the ones you choose.",
        "performMiniaturize:": "Minimize this window to the Dock.",
        "performZoom:": "Make this window as large as it needs to be.",
        "arrangeInFront:": "Bring all Colorbee Paint windows to the front.",
    ]

    private static func submenu(_ menu: NSMenu) -> NSMenuItem {
        let item = NSMenuItem(title: menu.title, action: nil, keyEquivalent: "")
        item.submenu = menu
        return item
    }

    private static func item(
        _ title: String,
        _ action: String,
        _ key: String = "",
        _ modifiers: NSEvent.ModifierFlags = .command
    ) -> NSMenuItem {
        let item = NSMenuItem(title: title, action: Selector(action), keyEquivalent: key)
        item.keyEquivalentModifierMask = key.isEmpty ? [] : modifiers
        item.toolTip = tooltips[action]
        return item
    }

    private static func appMenu() -> NSMenu {
        let menu = NSMenu(title: "Colorbee Paint")
        menu.addItem(item("About Colorbee Paint", "orderFrontStandardAboutPanel:"))
        menu.addItem(.separator())
        menu.addItem(item("Settings…", "showSettings:", ","))
        menu.addItem(.separator())
        let services = NSMenu(title: "Services")
        menu.addItem(submenu(services))
        NSApp.servicesMenu = services
        menu.addItem(.separator())
        menu.addItem(item("Hide Colorbee Paint", "hide:", "h"))
        menu.addItem(item("Hide Others", "hideOtherApplications:", "h", [.command, .option]))
        menu.addItem(item("Show All", "unhideAllApplications:"))
        menu.addItem(.separator())
        menu.addItem(item("Quit Colorbee Paint", "terminate:", "q"))
        return menu
    }

    private static func fileMenu() -> NSMenu {
        let menu = NSMenu(title: "File")
        menu.addItem(item("New", "newDocument:", "n"))
        menu.addItem(item("Paste into New Image", "pasteIntoNewImage:", "v", [.command, .shift]))
        menu.addItem(item("Open…", "openDocument:", "o"))
        // No Open Recent here: macOS adds its own after Open…, and one made here showed as a second (Leah, 2026-10-10).
        menu.addItem(.separator())
        menu.addItem(item("Close", "performClose:", "w"))
        menu.addItem(item("Save", "saveDocument:", "s"))
        menu.addItem(item("Save As…", "saveDocumentAs:", "s", [.command, .shift]))
        menu.addItem(item("Duplicate", "duplicateDocument:"))
        menu.addItem(item("Revert To Saved", "revertDocumentToSaved:"))
        menu.addItem(.separator())
        menu.addItem(item("Export…", "exportDocument:", "s", [.command, .option]))
        menu.addItem(item("Export as PDF…", "exportPDF:"))
        let presets = NSMenu(title: "Export As")
        // Filled in when it opens, from the presets in Settings.
        presets.delegate = ExportPresetMenuTitles.shared
        let presetsItem = submenu(presets)
        presetsItem.toolTip = "Save a PNG at a common size, such as Slack (760 px). Edit the sizes in Settings ▸ Export Presets."
        menu.addItem(presetsItem)
        menu.addItem(.separator())
        menu.addItem(item("Share…", "shareDocument:"))
        menu.addItem(item("Set as Desktop Picture", "setDesktopPicture:"))
        menu.addItem(.separator())
        menu.addItem(item("Page Setup…", "runPageLayout:", "p", [.command, .shift]))
        menu.addItem(item("Print…", "printDocument:", "p"))
        return menu
    }

    private static func editMenu() -> NSMenu {
        let menu = NSMenu(title: "Edit")
        menu.addItem(item("Undo", "undo:", "z"))
        menu.addItem(item("Redo", "redo:", "z", [.command, .shift]))
        menu.addItem(item("Undo on Active Layer", "undoOnActiveLayer:", "z", [.command, .option]))
        menu.addItem(.separator())
        menu.addItem(item("Cut", "cut:", "x"))
        menu.addItem(item("Copy", "copy:", "c"))
        menu.addItem(item("Copy Merged", "copyMerged:", "c", [.command, .shift]))
        menu.addItem(item("Copy Text", "copyText:", "c", [.command, .option]))
        menu.addItem(item("Copy Color as Hex", "copyColorHex:", "c", [.command, .control]))
        menu.addItem(item("Paste", "paste:", "v"))
        menu.addItem(item("Paste in Place", "pasteInPlace:", "v", [.command, .option, .shift]))
        // The canvas handles the Delete key itself, so text fields keep their own Delete.
        menu.addItem(item("Delete", "delete:"))
        menu.addItem(.separator())
        menu.addItem(item("New Snapshot…", "newSnapshot:", ""))
        menu.addItem(.separator())
        menu.addItem(item("Select All", "selectAll:", "a"))
        menu.addItem(item("Deselect", "deselect:", "d"))
        menu.addItem(item("Invert Selection", "invertSelection:", "i", [.command, .shift]))
        menu.addItem(item("Feather…", "showFeather:"))
        let modify = NSMenu(title: "Modify Selection")
        modify.addItem(item("Expand…", "showExpandSelection:"))
        modify.addItem(item("Contract…", "showContractSelection:"))
        modify.addItem(item("Smooth…", "showSmoothSelection:"))
        menu.addItem(submenu(modify))
        menu.addItem(item("Select Subject", "selectSubject:"))
        menu.addItem(item("Color Range…", "showColorRange:"))
        menu.addItem(item("Luminance Range…", "showLuminanceRange:"))
        menu.addItem(item("Graduated Selection…", "showGraduatedSelection:"))
        return menu
    }

    private static func viewMenu() -> NSMenu {
        let menu = NSMenu(title: "View")
        menu.addItem(item("Zoom In", "zoomIn:", "="))
        menu.addItem(item("Zoom Out", "zoomOut:", "-"))
        menu.addItem(item("Actual Size", "actualSize:", "0"))
        menu.addItem(item("Zoom to Fit", "zoomToFit:", "9"))
        menu.addItem(.separator())
        menu.addItem(item("Pixel Grid", "togglePixelGrid:", "'"))
        menu.addItem(item("Rulers", "toggleRulers:", "r"))
        menu.addItem(item("Before/After", "toggleBeforeAfter:", "b", [.command, .option]))
        menu.addItem(.separator())
        menu.addItem(item("Sidebar", "toggleSidebar:", "s", [.command, .control]))
        menu.addItem(item("Layers", "toggleLayers:", "l"))
        menu.addItem(item("Adjustments", "toggleAdjustmentsPanel:"))
        menu.addItem(item("History", "toggleHistoryPanel:", "y"))
        menu.addItem(item("Clipboard History", "toggleClipboardPanel:", "v", [.command, .option]))
        menu.addItem(item("Info", "toggleInfoPanel:", "i", [.command, .option]))
        menu.addItem(item("Page Sidebar", "togglePageSidebar:", "2", [.command, .option]))
        menu.addItem(item("Status Bar", "toggleStatusBar:"))
        menu.addItem(.separator())
        menu.addItem(item("Enter Full Screen", "toggleFullScreen:", "f", [.command, .control]))
        return menu
    }

    private static func imageMenu() -> NSMenu {
        let menu = NSMenu(title: "Image")
        menu.addItem(item("Crop to Selection", "cropToSelection:", "x", [.command, .shift]))
        menu.addItem(item("Crop…", "showCrop:"))
        menu.addItem(item("Trim", "trim:"))
        menu.addItem(item("Resize and Skew…", "showResizeSkew:", "e"))
        menu.addItem(item("Canvas Properties…", "showCanvasProperties:", "e", [.command, .option]))
        menu.addItem(.separator())
        let rotate = NSMenu(title: "Rotate")
        let flip = NSMenu(title: "Flip")
        for (index, orientation) in Orientation.allCases.enumerated() {
            let orientationItem = item(orientation.name.replacingOccurrences(of: "Rotate ", with: "").replacingOccurrences(of: "Flip ", with: ""), "applyOrientation:")
            orientationItem.tag = index
            (orientation == .flipHorizontal || orientation == .flipVertical ? flip : rotate).addItem(orientationItem)
        }
        menu.addItem(submenu(rotate))
        menu.addItem(submenu(flip))
        menu.addItem(item("Straighten…", "showStraighten:"))
        menu.addItem(item("Perspective Correction…", "showPerspective:"))
        menu.addItem(.separator())
        menu.addItem(item("Remove Background", "removeBackground:"))
        menu.addItem(.separator())
        let symmetry = NSMenu(title: "Symmetry")
        for (index, mode) in ["Off", "Vertical", "Horizontal", "Both"].enumerated() {
            let modeItem = item(mode, "setSymmetry:")
            modeItem.tag = index
            symmetry.addItem(modeItem)
        }
        menu.addItem(submenu(symmetry))
        return menu
    }

    /// Pages (FR-11.6). Next and Previous Page use Preview's keys.
    private static func pageMenu() -> NSMenu {
        let menu = NSMenu(title: "Page")
        menu.addItem(item("New Page", "newPage:"))
        menu.addItem(item("Duplicate Page", "duplicatePage:"))
        menu.addItem(item("Delete Page", "deletePage:"))
        menu.addItem(.separator())
        menu.addItem(item("Move Page Up", "movePageUp:"))
        menu.addItem(item("Move Page Down", "movePageDown:"))
        menu.addItem(.separator())
        let up = String(Character(UnicodeScalar(NSUpArrowFunctionKey)!)), down = String(Character(UnicodeScalar(NSDownArrowFunctionKey)!))
        menu.addItem(item("Previous Page", "previousPage:", up, [.command, .option]))
        menu.addItem(item("Next Page", "nextPage:", down, [.command, .option]))
        return menu
    }

    private static func layerMenu() -> NSMenu {
        let menu = NSMenu(title: "Layer")
        menu.addItem(item("New Layer", "newLayer:", "n", [.command, .shift]))
        menu.addItem(item("Duplicate Layer", "duplicateLayer:", "j"))
        menu.addItem(item("Delete Layer", "deleteLayer:", "\u{8}"))
        menu.addItem(item("Lift Subject to New Layer", "liftSubject:"))
        menu.addItem(item("Select All Layers", "selectAllLayers:", "a", [.command, .option]))
        menu.addItem(.separator())
        menu.addItem(item("Group Layers", "groupLayers:", "g"))
        menu.addItem(item("Ungroup", "ungroupLayers:", "g", [.command, .shift]))
        menu.addItem(.separator())
        menu.addItem(item("Merge Down", "mergeDown:", "e", [.command, .shift]))
        menu.addItem(item("Merge Visible", "mergeVisible:", "e", [.command, .option, .shift]))
        menu.addItem(item("Stamp Visible", "stampVisible:"))
        menu.addItem(item("Flatten", "flattenImage:"))
        menu.addItem(.separator())
        menu.addItem(submenu(alignMenu()))
        menu.addItem(submenu(maskMenu()))
        menu.addItem(.separator())
        menu.addItem(submenu(adjustmentLayerMenu()))
        menu.addItem(item("Merge Adjustment", "applyAdjustment:"))
        menu.addItem(item("Rasterize Text", "rasterizeText:"))
        menu.addItem(item("Revert Layer", "revertLayer:"))
        menu.addItem(.separator())
        menu.addItem(item("Hide Layer", "toggleLayerVisibility:"))
        menu.addItem(item("Lock Layer", "toggleLayerLock:"))
        menu.addItem(item("Lock Transparent Pixels", "toggleLayerTransparencyLock:"))
        menu.addItem(item("Layer Properties…", "showLayerProperties:"))
        return menu
    }

    /// Layer ▸ Align (stage 24): each its own command, so each can have a key in the shortcut editor.
    /// Layer ▸ Layer Mask (stages 27 and 28a); no default keys (Q28.7).
    private static func maskMenu() -> NSMenu {
        let menu = NSMenu(title: "Layer Mask")
        menu.addItem(item("Add Mask", "addLayerMask:"))
        menu.addItem(item("Add Mask Hiding All", "addLayerMaskHidingAll:"))
        menu.addItem(.separator())
        menu.addItem(item("Turn Off Mask", "toggleLayerMask:"))
        menu.addItem(item("Invert Mask", "invertLayerMask:"))
        menu.addItem(.separator())
        menu.addItem(item("Apply Mask", "applyLayerMask:"))
        menu.addItem(item("Delete Mask", "deleteLayerMask:"))
        return menu
    }

    private static func alignMenu() -> NSMenu {
        let menu = NSMenu(title: "Align")
        menu.addItem(item("Left", "alignLeft:"))
        menu.addItem(item("Centers", "alignCenters:"))
        menu.addItem(item("Right", "alignRight:"))
        menu.addItem(.separator())
        menu.addItem(item("Top", "alignTop:"))
        menu.addItem(item("Middle", "alignMiddle:"))
        menu.addItem(item("Bottom", "alignBottom:"))
        menu.addItem(.separator())
        menu.addItem(item("Distribute Horizontally", "distributeHorizontally:"))
        menu.addItem(item("Distribute Vertically", "distributeVertically:"))
        return menu
    }

    /// One item per kind of adjustment layer; the tag is its position in `AdjustmentChoice.allCases`.
    private static func adjustmentLayerMenu() -> NSMenu {
        let menu = NSMenu(title: "New Adjustment Layer")
        for (index, group) in AdjustmentChoice.menuGroups.enumerated() {
            if index > 0 { menu.addItem(.separator()) }
            for choice in group {
                let choiceItem = item(choice.title, "newAdjustmentLayer:")
                choiceItem.tag = AdjustmentChoice.allCases.firstIndex(of: choice) ?? 0
                menu.addItem(choiceItem)
            }
        }
        return menu
    }

    private static func adjustmentsMenu() -> NSMenu {
        let menu = NSMenu(title: "Adjustments")
        menu.addItem(item("Adjust Photo…", "showAdjustPhoto:"))
        menu.addItem(item("Adjust Photo: Same as Last", "applySameAsLastPhoto:"))
        menu.addItem(item("Copy Photo Settings", "copyPhotoSettings:"))
        menu.addItem(item("Paste Photo Settings", "pastePhotoSettings:"))
        menu.addItem(item("Paste Photo Settings as Adjustment Layer", "pastePhotoSettingsAsLayer:"))
        menu.addItem(item("Auto Contrast", "autoContrast:"))
        menu.addItem(.separator())
        menu.addItem(item("Levels…", "showLevels:"))
        menu.addItem(item("Curves…", "showCurves:"))
        menu.addItem(.separator())
        menu.addItem(item("Hue/Saturation…", "showHueSaturation:"))
        menu.addItem(item("Desaturate", "desaturate:", "u", [.command, .shift]))
        menu.addItem(item("Sepia…", "showSepia:"))
        menu.addItem(.separator())
        menu.addItem(item("Invert Colors", "invertColors:", "i"))
        menu.addItem(item("Posterize…", "showPosterize:"))
        menu.addItem(.separator())
        menu.addItem(item("Remove Red-Eye", "removeRedEye:"))
        menu.addItem(.separator())
        // Each adjustment also comes as a layer that stays editable (FR-9.1).
        menu.addItem(submenu(adjustmentLayerMenu()))
        return menu
    }

    private static func effectsMenu() -> NSMenu {
        let menu = NSMenu(title: "Effects")
        menu.addItem(item("Gaussian Blur…", "showGaussianBlur:"))
        menu.addItem(item("Motion Blur…", "showMotionBlur:"))
        menu.addItem(item("Sharpen…", "showSharpen:"))
        menu.addItem(.separator())
        menu.addItem(item("Pixelate…", "showPixelate:"))
        menu.addItem(item("Add Noise…", "showAddNoise:"))
        menu.addItem(item("Emboss…", "showEmboss:"))
        menu.addItem(.separator())
        menu.addItem(item("Vignette…", "showVignette:"))
        menu.addItem(item("Spotlight…", "showSpotlight:"))
        menu.addItem(.separator())
        menu.addItem(item("Drop Shadow…", "showDropShadow:"))
        menu.addItem(item("Border…", "showBorder:"))
        return menu
    }

    /// Redaction has its own menu, since it's what Colorbee is most often for (Leah, 2026-10-15).
    private static func redactMenu() -> NSMenu {
        let menu = NSMenu(title: "Redact")
        menu.addItem(item("Auto-Redact…", "showAutoRedact:"))
        menu.addItem(.separator())
        menu.addItem(.sectionHeader(title: "Batch Redact"))
        menu.addItem(item("Blur…", "batchRedactBlur:"))
        menu.addItem(item("Pixelate…", "batchRedactPixelate:"))
        menu.addItem(item("Solid Fill with Color 1", "applySolidFill:"))
        return menu
    }

    private static func windowMenu() -> NSMenu {
        let menu = NSMenu(title: "Window")
        menu.addItem(item("Minimize", "performMiniaturize:", "m"))
        menu.addItem(item("Zoom", "performZoom:"))
        menu.addItem(.separator())
        menu.addItem(item("Bring All to Front", "arrangeInFront:"))
        return menu
    }
}

/// Shows each export preset's exact output size for the current document when the menu opens.
@MainActor
final class ExportPresetMenuTitles: NSObject, NSMenuDelegate {
    static let shared = ExportPresetMenuTitles()

    func menuNeedsUpdate(_ menu: NSMenu) {
        menu.removeAllItems()
        let size = (NSDocumentController.shared.currentDocument as? ImageDocument)?.canvasSize
        for (index, preset) in ExportPresetStore.shared.presets.enumerated() {
            var title = preset.name
            if let size {
                let target = preset.targetSize(for: size)
                let dimensions = "\(target.width) × \(target.height) px"
                title = target == size && preset.targetSize(for: size, allowEnlarging: true) != size
                    ? "\(preset.name) — \(dimensions) (original size)"
                    : "\(preset.name) — \(dimensions)"
            }
            let presetItem = NSMenuItem(title: title, action: #selector(ImageDocument.exportPreset(_:)), keyEquivalent: "")
            presetItem.tag = index
            presetItem.toolTip = MainMenu.tooltips["exportPreset:"]
            menu.addItem(presetItem)
        }
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "Edit Presets…", action: #selector(AppDelegate.showSettings(_:)), keyEquivalent: ""))
    }
}
