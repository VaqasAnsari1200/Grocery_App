class HomeModel {
  String? message;
  List<Category>? category;

  HomeModel({this.message, this.category});

  HomeModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['category'] != null) {
      category = <Category>[];
      json['category'].forEach((v) {
        category!.add(new Category.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.category != null) {
      data['category'] = this.category!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Category {
  int? id;
  String? name;
  List<Product>? product;

  Category({this.id, this.name, this.product});

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    if (json['Product'] != null) {
      product = <Product>[];
      json['Product'].forEach((v) {
        product!.add(new Product.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    if (this.product != null) {
      data['Product'] = this.product!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Product {
  int? id;
  String? name;
  String? uom;
  String? status;
  bool? sponsored;
  List<SKU>? sKU;

  Product(
      {this.id, this.name, this.uom, this.status, this.sponsored, this.sKU});

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    uom = json['uom'];
    status = json['status'];
    sponsored = json['sponsored'];
    if (json['SKU'] != null) {
      sKU = <SKU>[];
      json['SKU'].forEach((v) {
        sKU!.add(new SKU.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['uom'] = this.uom;
    data['status'] = this.status;
    data['sponsored'] = this.sponsored;
    if (this.sKU != null) {
      data['SKU'] = this.sKU!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SKU {
  int? id;
  List<String>? images;
  String? name;
  String? size;
  int? moq;
  int? mrp;
  int? retail;
  int? discount;

  SKU(
      {this.id,
        this.images,
        this.name,
        this.size,
        this.moq,
        this.mrp,
        this.retail,
        this.discount});

  SKU.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    images = json['images'].cast<String>();
    name = json['name'];
    size = json['size'];
    moq = json['moq'];
    mrp = json['mrp'];
    retail = json['retail'];
    discount = json['discount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['images'] = this.images;
    data['name'] = this.name;
    data['size'] = this.size;
    data['moq'] = this.moq;
    data['mrp'] = this.mrp;
    data['retail'] = this.retail;
    data['discount'] = this.discount;
    return data;
  }
}
