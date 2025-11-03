<?php
	ini_set('display_errors', E_ALL);
	
	include "tienditasql.php";
	
	$datos = seleccionar("SELECT codigo, nombre, precio, marca, existencia, tamanio FROM productos", "localhost", "elesfuerzo", "tienda", "12345");
	
	//echo count($datos);
  //Para agregar un producto
  if ($_SERVER["REQUEST_METHOD"] == "POST"  && isset($_POST["agregar"])) {
    $nombre = $_POST['nombre'] ?? '';
    $precio = $_POST['precio'] ?? '';
    $marca = $_POST['marca'] ?? '';
    $existencia = $_POST['existencia'] ?? '';
    $tamanio = $_POST['tamanio'] ?? '';

    $query = "INSERT INTO productos (nombre, precio, marca, existencia, tamanio)
        VALUES ('$nombre', $precio, '$marca', $existencia, '$tamanio')";

    $producto = insertar($query, "localhost", "elesfuerzo", "tienda", "12345");
     header("Location: " . $_SERVER['PHP_SELF']);
        exit;
  }
  //Para borrar un producto
  if ($_SERVER["REQUEST_METHOD"] == "POST" && isset($_POST["eliminar"])) {
    $idEliminar = $_POST["idEliminar"];
    $borrar = ejecutar("DELETE FROM productos WHERE codigo = $idEliminar", "localhost", "elesfuerzo", "tienda", "12345");
    header("Location: " . $_SERVER['PHP_SELF']);
    exit;
  }
?>


<!DOCTYPE html>
<html lang="es">
  <head>
    <meta charset="utf-8">
    <title>El Esfuerzo</title>
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.8/css/jquery.dataTables.min.css">
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.8/js/jquery.dataTables.min.js"></script>
      <style>
      #foto {
        width: 120px;         
        height: 120px;        
        border-radius: 50%;  
         float: left;      
      }
      #nombre{
        font-size: large;
        font-family: 'Lucida Sans';

      }
      input{
        background-color: #BBC863;
      }
      b{
        background-color: #658C58;
      }
    </style>
  </head>
  <body>
    <table>
      <tr>
      <td ><div id="nombre">EL ESFUERZO</div></td>
      <td>
        <img id="foto"src="https://img.freepik.com/vector-premium/logotipo-colorido-puesto-comida-techo-verde-edificio-tejado-verde_1205884-3106.jpg" alt="El Esfuerzo">
      </td>
      </tr>
</table>
    <table id="myTable" class="display">
		<thead><tr>
			<th>Id</th>
			<th>Nombre</th>
			<th>Precio</th>
			<th>Marca</th>
            <th>Existencia</th>
            <th>Tamanio</th>
		</tr></thead>
        <tbody>
		<?php foreach($datos as $dato):?>
		<tr>
			<td><?php echo $dato[0] ?></td>
			<td><?php echo $dato[1] ?></td>
			<td><?php echo $dato[2] ?></td>
			<td><?php echo $dato[3] ?></td>
            <td><?php echo $dato[4] ?></td>
			<td><?php echo $dato[5] ?></td>
		</tr>
		<?php endforeach?> </tbody>
    </table>
    <h1>Agregar producto</h1>
    <form method="post" autocomplete="off">
      <b>Nombre del producto</b> <input type="text" name="nombre"  required>
      <b>Precio</b><input type="number" step="0.01" name="precio" required>
     <b>Marca</b> <input type="text" name="marca" required>
      <b>Existencia</b> <input type="number" name="existencia"  required>
      <b>Tamaño</b><input type="text" name="tamanio" required>
      <button type="submit" name="agregar" >Agregar</button>
    </form>
    <h2>Elimnar producto</h2>
    <form method="post" autocomplete="off">
      <b>ID</b> <input type="number" name="idEliminar"  required>
      <button type="submit" name="eliminar">Eliminar</button>
   <script>
   
    $(document).ready(function () {
      $('#myTable').DataTable({
        language: {
          url: "https://cdn.datatables.net/plug-ins/1.13.8/i18n/es-MX.json"
        }
      });
    });
   
  </script>
</body>
</html>
 