(: Consulta 5:
   Mostrar el número de todas las facturas cuyo modo de envío es "correos"
   y cuya fecha de envío es anterior al 16 de mayo de 2026.
:)

<consulta>el número de todas las facturas cuyo modo de envío es correos
   y cuya fecha de envío es anterior al 16 de mayo de 2026:
   {data(doc("Alhoseinifakhraei_seyedvahid_Facturas.xml")/tienda/factura[fecha_envio/@modo_envio="correos" and number(translate(fecha_envio/text(), "-", "")) < 20260516]/@numero)}
</consulta>


(: Resultado:
   numero="F001"
:)