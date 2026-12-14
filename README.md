Cupcake Corner 🧁🛒

A sleek, multi-screen e-commerce ordering application built with SwiftUI that demonstrates custom form validation, Codable state management, and asynchronous networking with URLSession.

📱 About The Project

Cupcake Corner is an interactive iOS ordering app designed for a custom cupcake bakery. Users can customize their cupcake flavors and quantities, add special toppings like extra frosting or sprinkles, enter and validate their delivery address, and submit their order over the network.

This project highlights essential SwiftUI and iOS development concepts, including @Observable class sharing across multiple views, custom Codable conformance with CodingKeys, dynamic form validation, and asynchronous network requests (async/await with URLSession).

🛠️ Built With

SwiftUI — Declarative UI framework for multi-step forms, navigation, and alerts.

Swift — Core programming language powering order models, validation logic, and networking.

URLSession (async/await) — Handles asynchronous HTTP POST requests to submit orders and parse responses.

Codable & JSONEncoder/Decoder — Serializes complex order state into JSON payloads for API communication.

Xcode / iOS SDK — Development, debugging, and Simulator testing environment.

Git & GitHub — Version control and repository hosting.

✨ Features

Custom Order Builder: Choose from multiple cupcake flavors (Vanilla, Strawberry, Chocolate, Rainbow) and adjust quantities using a native Stepper.

Special Requests: Toggle extra frosting and extra sprinkles with dynamic sub-options that reveal smoothly.

Address & Form Validation: Built-in computed validation ensures users enter a valid name, street address, city, and zip code before proceeding to checkout.

Dynamic Pricing & Checkout: Automatically calculates total cost based on base price, quantity, and special add-ons, displaying a clean summary before submission.

Network Order Submission: Encodes the order into JSON and sends it asynchronously via URLSession, displaying a confirmation alert or graceful error handling if offline.

Local Persistence (Optional/Enhanced): Saves delivery details locally so returning customers don't have to re-enter their address.

📂 Project Structure

Cupcake-Corner/ ├── Cupcake_CornerApp.swift # Application entry point ├── ContentView.swift # Main order customization view (flavor, quantity, add-ons) ├── AddressView.swift # Delivery address form with real-time validation ├── CheckoutView.swift # Order summary, async image loading, and URLSession submission └── Order.swift # @Observable & Codable data model managing state and pricing
