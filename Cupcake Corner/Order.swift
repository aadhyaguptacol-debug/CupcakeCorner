import Foundation

@Observable
class Order: Codable {
    enum CodingKeys: String, CodingKey {
        case type
        case quantity
        case specialRequestEnabled
        case extraFrosting
        case addSprinkles
        case name
        case city
        case streetAddress
        case zip
    }

    private enum StorageKeys {
        static let name = "CupcakeCorner.savedName"
        static let streetAddress = "CupcakeCorner.savedStreetAddress"
        static let city = "CupcakeCorner.savedCity"
        static let zip = "CupcakeCorner.savedZip"
    }

    static let types = ["Vanilla", "Strawberry", "Chocolate", "Rainbow"]

    var type = 0
    var quantity = 3

    var specialRequestEnabled = false {
        didSet {
            if specialRequestEnabled == false {
                extraFrosting = false
                addSprinkles = false
            }
        }
    }

    var extraFrosting = false
    var addSprinkles = false

    var name = "" {
        didSet {
            UserDefaults.standard.set(name, forKey: StorageKeys.name)
        }
    }

    var streetAddress = "" {
        didSet {
            UserDefaults.standard.set(streetAddress, forKey: StorageKeys.streetAddress)
        }
    }

    var city = "" {
        didSet {
            UserDefaults.standard.set(city, forKey: StorageKeys.city)
        }
    }

    var zip = "" {
        didSet {
            UserDefaults.standard.set(zip, forKey: StorageKeys.zip)
        }
    }

    init() {
        let defaults = UserDefaults.standard
        name = defaults.string(forKey: StorageKeys.name) ?? ""
        streetAddress = defaults.string(forKey: StorageKeys.streetAddress) ?? ""
        city = defaults.string(forKey: StorageKeys.city) ?? ""
        zip = defaults.string(forKey: StorageKeys.zip) ?? ""
    }

    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        type = try container.decode(Int.self, forKey: .type)
        quantity = try container.decode(Int.self, forKey: .quantity)
        specialRequestEnabled = try container.decode(Bool.self, forKey: .specialRequestEnabled)
        extraFrosting = try container.decode(Bool.self, forKey: .extraFrosting)
        addSprinkles = try container.decode(Bool.self, forKey: .addSprinkles)
        name = try container.decode(String.self, forKey: .name)
        city = try container.decode(String.self, forKey: .city)
        streetAddress = try container.decode(String.self, forKey: .streetAddress)
        zip = try container.decode(String.self, forKey: .zip)
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(type, forKey: .type)
        try container.encode(quantity, forKey: .quantity)
        try container.encode(specialRequestEnabled, forKey: .specialRequestEnabled)
        try container.encode(extraFrosting, forKey: .extraFrosting)
        try container.encode(addSprinkles, forKey: .addSprinkles)
        try container.encode(name, forKey: .name)
        try container.encode(city, forKey: .city)
        try container.encode(streetAddress, forKey: .streetAddress)
        try container.encode(zip, forKey: .zip)
    }

    var hasValidAddress: Bool {
        if name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
            streetAddress.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
            city.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
            zip.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return false
        }

        return true
    }

    var cost: Decimal {
        // $2 per cake
        var cost = Decimal(quantity) * 2

        // complicated cakes cost more
        cost += Decimal(type) / 2

        // $1/cake for extra frosting
        if extraFrosting {
            cost += Decimal(quantity)
        }

        // $0.50/cake for sprinkles
        if addSprinkles {
            cost += Decimal(quantity) / 2
        }

        return cost
    }
}
