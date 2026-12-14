(: Consulta 3:
   Mostrar el nombre de todos los productos nacionales.
:)


<consulta>El nombre de los productos cuyo atributo nacional es si:{data(doc("Alhoseinifakhraei_seyedvahid_Facturas.xml")//producto[@nacional="si"]/nombre/text())}</consulta>


(: Resultado:
  Avena integral ecológica
  Detergente ecológico
  Infusión digestiva
  Aceite de oliva virgen extra bio
:)