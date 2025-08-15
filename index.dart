import 'dart:io';

void main() {
  List<Map<String, dynamic>> productos = [];
  bool continuar = true;

  while (continuar) {
    print("gestion Catalogo de productos :");
    print("1.crear productos :");
    print("2.Listar productos : ");
    print("3.Actualizar productos :");
    print("4.eliminar producto :");
    print("5.salir");
    stdout.write("Seleccione una opcion :");

    int opcion = int.tryParse(stdin.readLineSync()!) ?? -1;
    switch (opcion) {
      case 1:
        //crear producto
        stdout.write("Nombre del productos :");
        String Nombre = stdin.readLineSync()!.trim();
        if (Nombre.isEmpty) {
          print("El nombre no puede estar vacio");
          break;
        }
        stdout.write("precio :");
        int? Precio = int.tryParse(stdin.readLineSync()!);

        if (Precio == null || Precio <= 0) {
          print("precio invalido ");
          break;
        }

        stdout.write("Cantidad Disponible :");
        int? Cantidad = int.tryParse(stdin.readLineSync()!);

        if (Cantidad == null || Cantidad <= 0) {
          print("la cantidad es invalida");
          break;
        }
        // lista
        productos.add({
          'Nombre': Nombre,
          'Precio': Precio,
          'Cantidad': Cantidad,
        });
        print("Producto agregado correctamente ");
        break;

      case 2:
        //listar los productos
        if (productos.isEmpty) {
          print("no hay productos agregados");
        } else {
          print("Listado de productos");
          for (int i = 0; i < productos.length; i++) {
            print(
              "$i:${productos[i]['Nombre']}-${productos[i]['Precio']} (${productos[i]['Cantidad']})",
            );
          }
        }
        break;

      case 3:
        // editar productos
        if (productos.isEmpty) {
          print("no hay productos para actualizar");
          break;
        }
        stdout.write("ingrese el id del producto que quiere actualizar :");
        int? id = int.tryParse(stdin.readLineSync()!);

        if (id == null || id < 0 || id >= productos.length) {
          print("id invalido ");
          break;
        }
        stdout.write("Nuevo Nombre (${productos[id]['Nombre']}):");
        String nuevoNombre = stdin.readLineSync()!.trim();
        if (nuevoNombre.isNotEmpty) {
          productos[id]['Nombre'] = nuevoNombre;
        }
        stdout.write("Nuevo Precio (${productos[id]['Precio']}): ");
        String nuevoPrecio = stdin.readLineSync()!.trim();
        if (nuevoPrecio.isNotEmpty) {
          int? Precio = int.tryParse(nuevoPrecio);
          if (Precio != null && Precio > 0) {
            productos[id]['Precio'] = Precio;
          } else {
            print("Precio inválido. No se actualizó el precio.");
          }
        }
        stdout.write("Nuevo Cantidad (${productos[id]['Cantidad']}): ");
        String nuevaCantidad = stdin.readLineSync()!.trim();
        if (nuevaCantidad.isNotEmpty) {
          int? Cantidad = int.tryParse(nuevaCantidad);
          if (Cantidad != null && Cantidad > 0) {
            productos[id]['Cantidad'] = Cantidad;
          } else {
            print("Cantidad inválido. No se actualizó la cantidad.");
          }
        }

        print("producto actualizado correctamente");
        break;

      case 4:
        // eliminacion de productos

        if (productos.isEmpty) {
          print("no hay productos  para eliminar ");
          break;
        }

        stdout.write("ingrese el id del producto para eliminar :");
        int? id = int.tryParse(stdin.readLineSync()!);

        if (id == null || id < 0 || id >= productos.length) {
          print("Íd inválido.");
          break;
        }
        print("producto eliminado: ${productos[id]['Nombre']}");
        productos.removeAt(id);
        break;

      case 5:
        print("salir del programa");
        continuar = false;
        break;

      default:
        print("opcion invalida ");
    }
  }
}
