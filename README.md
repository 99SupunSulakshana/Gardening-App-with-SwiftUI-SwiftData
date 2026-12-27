# Gardening App with SwiftUI & SwiftData

An iOS app for browsing vegetables, tracking what you have planted, and keeping notes about your garden. It is a learning project built with SwiftUI and SwiftData.

## Features

### Vegetables
- Browse and search a catalog of 78 vegetables, herbs and fruits
- See growing details: seed depth, germination temperature, light, watering, good and bad companions, health benefits, common pests and growing tips
- Tap **+** to add a plant to My Garden as a **seed** or a **seedling**

### My Garden
- See everything you have planted, saved on the device with SwiftData
- Follow a countdown ring showing the days left until harvest, based on the planting date and whether you started from seed or seedling
- Swipe to delete a plant, which also deletes its notes

### Notes
- Add notes with a title and text to any plant in your garden
- Attach a photo from the photo library

### Pests
- Browse and search common garden pests
- Read each pest's description, symptoms and treatment

## Built with

- Swift 5 and SwiftUI
- SwiftData for local storage
- PhotosUI for picking photos
- UIKit's `UIImagePickerController`, wrapped for SwiftUI, for the camera

There are no third-party dependencies.

## Requirements

- iOS 18.5 or later
- Xcode 16.4 or later
- An internet connection to load the vegetable and pest images

## Getting started

1. Clone the repository:

   ```bash
   git clone https://github.com/99SupunSulakshana/Gardening-App-with-SwiftUI-SwiftData.git
   ```

2. Open `GardenApp/GardenApp.xcodeproj` in Xcode.
3. Choose an iPhone or iPad simulator and press **⌘R**.

To run on a real device, first select your own team under **Signing & Capabilities**.

## Project structure

```
GardenApp/GardenApp/
├── GardenAppApp.swift     App entry point and SwiftData container
├── models/                SwiftData models
├── clients/               HTTP client for loading vegetables from the web
├── previewcontents/       vegetables.json, its loader and preview sample data
├── Extensions/            Date and String helpers
└── uis/
    ├── screens/           Full screens (lists, details, add note, tab bar)
    └── views/             Reusable views (cells, countdown ring, image picker)
```

## Data

### Models

| Model | What it stores |
|---|---|
| `Vegetable` | Catalog details for one plant, and its pests |
| `Pest` | A pest's description, symptoms, treatment and photo |
| `MyGardenVegetable` | A plant you added, how it was started, its planting date and its notes |
| `Note` | A title, text, creation date and optional photo |

### Source

The catalog is loaded from the bundled `vegetables.json`. `VegetableHTTPClient` can load it from the web instead, but it is currently not used.

## Debugging SwiftData

To print the SQL that SwiftData runs to the Xcode console, go to **Product → Scheme → Edit Scheme… → Run → Arguments** and make sure this launch argument is present and ticked:

```
-com.apple.CoreData.SQLDebug 1
```

## Known limitations

- **Camera:** the camera button is unfinished. Photos taken with it are not saved, and the app still needs a camera usage description to use the camera on a real device. The simulator has no camera, so the button does nothing there.
- **Notes:** saved notes cannot be opened, edited or deleted one at a time.
- **Tests:** the test targets contain only Xcode's templates.

## Credits

- Vegetable data: [azamsharp.com](https://azamsharp.com)
- Images: [Wikimedia Commons](https://commons.wikimedia.org), under the license shown on each image's page
