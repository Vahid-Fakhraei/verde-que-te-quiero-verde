(: Consulta 2:
   Obtener el nombre completo y el teléfono móvil de los clientes de las facturas cuyo modo de envío es "correos" y que tienen productos de tipo "limpieza".
:)

<consulta> El nombre completo y el teléfono móvil de los clientes de las facturas cuyo modo de envío es correos y que tienen productos de tipo limpieza:
{data(doc("Alhoseinifakhraei_seyedvahid_Facturas.xml")
   /tienda/factura[fecha_envio/@modo_envio="correos" and productos/producto/@tipo="limpieza"]/formularios/formulario/nombre_cliente/text()|
   /tienda/factura[fecha_envio/@modo_envio="correos" and productos/producto/@tipo="limpieza"]/formularios/formulario/apellidos_cliente/text()| 
   /tienda/factura[fecha_envio/@modo_envio="correos" and productos/producto/@tipo="limpieza"]/formularios/formulario/telefonos_moviles/telefono_movil/text()
)}
</consulta>


(: Solución solo para XPath:
   concat(/tienda/factura[fecha_envio/@modo_envio="correos" and productos/producto/@tipo="limpieza"]/formularios/formulario/nombre_cliente/text(), " ", /tienda/factura[fecha_envio/@modo_envio="correos" and productos/producto/@tipo="limpieza"]/formularios/formulario/apellidos_cliente/text(), " - Teléfono móvil: ", /tienda/factura[fecha_envio/@modo_envio="correos" and productos/producto/@tipo="limpieza"]/formularios/formulario/telefonos_moviles/telefono_movil/text())
:)

(: Resultado:
   Laura
   García López
   600111222
:)