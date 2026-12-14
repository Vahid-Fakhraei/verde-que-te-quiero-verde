(: Consulta 8:
   Mostrar el nombre, apellidos y teléfono móvil de los clientes que han comprado productos
   de tipo "herbolario" y cuyo sexo no es "Mujer".
:)

<consulta>el nombre, apellidos y teléfono móvil de los clientes que han comprado productos
   de tipo herbolario y cuyo sexo no es Mujer:
   {data(doc("Alhoseinifakhraei_seyedvahid_Facturas.xml")/tienda/factura[productos/producto/@tipo="herbolario"]/formularios/formulario[sexo!="Mujer"]/nombre_cliente/text() | /tienda/factura[productos/producto/@tipo="herbolario"]/formularios/formulario[sexo!="Mujer"]/apellidos_cliente/text() | /tienda/factura[productos/producto/@tipo="herbolario"]/formularios/formulario[sexo!="Mujer"]/telefonos_moviles/telefono_movil/text())}
</consulta>



(: Resultado:
   Carlos
   Martín Ruiz
   611222333
   622333444
:)


