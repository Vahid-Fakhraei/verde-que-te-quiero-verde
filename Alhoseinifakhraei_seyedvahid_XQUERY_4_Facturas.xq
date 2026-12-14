(: Consulta 4:
   Mostrar el número de las facturas que tienen un producto del proveedor "EcoCampo"
   y cuyo modo de envío es "correos".
:)


<consulta>el atributo numero de las facturas que cumplen las dos condiciones:
   proveedor=EcoCampo y modo_envio=correos:
   {data(doc("Alhoseinifakhraei_seyedvahid_Facturas.xml")/tienda/factura[productos/producto/@proveedor="EcoCampo" and fecha_envio/@modo_envio="correos"]/@numero)}</consulta>


(: Resultado:
   numero="F001"
   numero="F003"
:)