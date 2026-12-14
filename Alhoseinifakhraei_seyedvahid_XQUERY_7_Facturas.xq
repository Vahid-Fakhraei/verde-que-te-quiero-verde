(: Consulta 7:
   Mostrar el nombre y el precio de los productos vendidos.
:)


<consulta>el nombre y el precio de los productos vendidos:
   {data(doc("Alhoseinifakhraei_seyedvahid_Facturas.xml")//producto/nombre/text() | //producto/precio/text())}
</consulta>


(: Resultado:
   Avena integral ecológica
   3.50
   Detergente ecológico
   6.30
   Crema facial ecológica
   12.50
   Infusión digestiva
   4.75
   Aceite de oliva virgen extra bio
   8.90
:)