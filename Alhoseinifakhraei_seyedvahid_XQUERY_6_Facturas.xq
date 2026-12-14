(: Consulta 6:
   Mostrar el nombre de los productos que tienen un precio mayor que el producto "Infusión digestiva".
:)


<consulta>el nombre de los productos que tienen un precio mayor que el producto Infusión digestiva:
   {data(doc("Alhoseinifakhraei_seyedvahid_Facturas.xml")//producto[precio >//producto[nombre="Infusión digestiva"]/precio]/nombre/text())}
</consulta>

(: Resultado:
   Detergente ecológico
   Crema facial ecológica
   Aceite de oliva virgen extra bio
:)