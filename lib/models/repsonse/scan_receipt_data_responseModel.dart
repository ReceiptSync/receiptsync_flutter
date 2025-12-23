class ScanDataResponseModel {
  int? status;
  String? msg;
  ScanData? data;

  ScanDataResponseModel({this.status, this.msg, this.data});

  ScanDataResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    msg = json['msg'];
    data = json['data'] != null ? new ScanData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['msg'] = this.msg;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class ScanData {
  String? merchantName;
  int? merchantId;
  String? category;
  String? purchaseDate;
  double? totalAmount;
  double? totalTax;
  String? paymentMethod;
  String? cardDetails;
  String? googleSheetUrl;
  String? currency;
  List<String>? images;
  List<Items>? items;

  ScanData({
    this.merchantName,
    this.merchantId,
    this.category,
    this.purchaseDate,
    this.totalAmount,
    this.totalTax,
    this.paymentMethod,
    this.cardDetails,
    this.googleSheetUrl,
    this.currency,
    this.images,
    this.items,
  });

  ScanData.fromJson(Map<String, dynamic> json) {
    merchantName = json['merchant_name'];
    merchantId = json['merchant_id'];
    category = json['category'];
    purchaseDate = json['purchase_date'];
    totalAmount = json['total_amount'];
    totalTax = json['total_tax'];
    paymentMethod = json['payment_method'];
    cardDetails = json['card_details'];
    googleSheetUrl = json['google_sheet_utl'];
    currency = json['currency'];
    images = json['image_paths'].cast<String>();
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['merchant_name'] = this.merchantName;
    data['merchant_id'] = this.merchantId;
    data['category'] = this.category ?? "";
    data['purchase_date'] = this.purchaseDate;
    data['total_amount'] = this.totalAmount;
    data['total_tax'] = this.totalTax;
    data['payment_method'] = this.paymentMethod;
    data['card_details'] = this.cardDetails ?? "";
    data['google_sheet_utl'] = this.googleSheetUrl;
    data['currency'] = this.currency;
    data['image_paths'] = this.images;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  String? itemName;
  int? quantity;
  double? totalPrice;

  Items({this.itemName, this.quantity, this.totalPrice});

  Items.fromJson(Map<String, dynamic> json) {
    itemName = json['item_name'];
    quantity = json['quantity'];
    totalPrice = json['total_price'].toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['item_name'] = this.itemName;
    data['quantity'] = this.quantity;
    data['total_price'] = this.totalPrice;
    return data;
  }

  @override
  String toString() => '$itemName - x$quantity - ${totalPrice!.toStringAsFixed(2)}';
}
