
class FoodModel {
    List<Resturant> resturants;

    FoodModel({
        required this.resturants,
    });

    factory FoodModel.fromJson(Map<String, dynamic> json) => FoodModel(
        resturants: List<Resturant>.from(json["resturants"].map((x) => Resturant.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "resturants": List<dynamic>.from(resturants.map((x) => x.toJson())),
    };
}

class Resturant {
    String name;
    double rating;
    String images;
    String description;
    String location;
    List<Menu> menu;

    Resturant({
        required this.name,
        required this.rating,
        required this.images,
        required this.description,
        required this.location,
        required this.menu,
    });

    factory Resturant.fromJson(Map<String, dynamic> json) => Resturant(
        name: json["name"]??"",
        rating: json["rating"]?.toDouble()??0.0,
        images: json["images"]??"",
        description: json["description"]??"",
        location: json["location"],
        menu: List<Menu>.from(json["menu"].map((x) => Menu.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "rating": rating,
        "images": images,
        "description": description,
        "location": location,
        "menu": List<dynamic>.from(menu.map((x) => x.toJson())),
    };
}

class Menu {
    String name;
    String price;
    String images;

    Menu({
        required this.name,
        required this.price,
        required this.images,
    });

    factory Menu.fromJson(Map<String, dynamic> json) => Menu(
        name: json["name"]??"",
        price: json["price"]??"",
        images: json["images"]??"",
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "price": price,
        "images": images,
    };
}
