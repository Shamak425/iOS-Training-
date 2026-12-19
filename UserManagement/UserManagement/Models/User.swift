//Codable - used to convert data between swift objects to json and vice versa
//Identifiable - gives each use a unique identity
//Equatable - Allows us to compare 2 uses with == (without this we cant comapare 2 user objects )


struct User: Codable, Identifiable,Equatable{
    let id: Int
    var name: String
    var active: Bool
    
    //CodingKey[Protocol] - used to tell the swift which properties should be encoded and decoded-- hew id,name,active
    enum CodingKeys: String, CodingKey{
        case id,name,active
    }
    
    //customer initializer used when we are converting json to swift object
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(Int.self, forKey: .id)
        name = try container.decode(String.self, forKey: .name)
        active = try container.decodeIfPresent(Bool.self, forKey: .active) ?? true
    }
    
    //parameterized initializer (custom initializer)
    init(id: Int,name: String, active: Bool){
        self.id = id
        self.name = name
        self.active = active
    }
    
    //converting swift object -> Json -> Encoding
    //converting json -> swift object -> decoding
    func encode(to encoder: Encoder) throws{
        var container = encoder.container(keyedBy: CodingKeys.self) //this cretaes a container where we can store values using their values
        
        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encode(active, forKey: .active)
    }
    
}

struct UserPayload: Encodable{
    let name: String
    let active: Bool
}
