
xquery version "1.0"  encoding "utf-8";
(: Consulta 1:
   Obtener el número de las facturas que tienen productos con proveedor="EcoCampo"
   y tipo="alimentacion".
:)

<consulta>el atributo numero de las facturas que contienen al menos
   un producto cuyo proveedor es EcoCampo y cuyo tipo es alimentacion:{data(doc("Alhoseinifakhraei_seyedvahid_Facturas.xml")
   /tienda/factura[productos/producto[@proveedor="EcoCampo" and @tipo="alimentacion"]]/@numero
   )}
</consulta>



(: Resultado:
   numero="F001"
   numero="F003"
:)


