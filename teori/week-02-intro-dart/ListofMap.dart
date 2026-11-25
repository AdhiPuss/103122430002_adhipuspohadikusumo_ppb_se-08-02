void main() {
    List<Map<String, dynamic>> products = [
    {
      'id_product': 1,
      'name': 'Laptop ASUS',
      'stock': 10,
      'pic': 'Agus Santoso',
      'status': 'active',
      'created_at': '2026-09-01',
      'updated_at': '2026-09-20',
    },
    {
      'id_product': 2,
      'name': 'Mouse Logitech',
      'stock': 25,
      'pic': 'Bambang Pamungkas',
      'status': 'active',
      'created_at': '2026-09-02',
      'updated_at': '2026-09-21',
    },
    {
      'id_product': 3,
      'name': 'Keyboard Mechanical',
      'stock': 15,
      'pic': 'Adhi Puspo',
      'status': 'active',
      'created_at': '2026-09-03',
      'updated_at': '2026-09-22',
    },
    {
      'id_product': 4,
      'name': 'Headset Gaming',
      'stock': 8,
      'pic': 'Herdiyanto',
      'status': 'inactive',
      'created_at': '2026-09-04',
      'updated_at': '2026-09-23',
    },
    {
      'id_product': 5,
      'name': 'Webcam HD',
      'stock': 12,
      'pic': 'Imam Mardiyatno',
      'status': 'active',
      'created_at': '2026-09-05',
      'updated_at': '2026-09-24',
    },
  ];
  for (var product in products) {
  print(product['name']);
}
  // print(products[0]['name']);
  // print(products[1]['stock']);
  // print(products[2]['status']);
}

double sum(dynamic a, dynamic b){
  return a + b;
}

void main(){
  sayHello("80-02");
  print(sum(10, ));
}
