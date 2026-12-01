@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS view com dado do endereço secundário'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZTM_CDS_END_SECUNDARIO
  with parameters
    remessa : vbeln
  as select from vbfa as a
    inner join   vbak as b on b.vbeln = a.vbelv
    inner join   vbkd as c on c.vbeln = b.vbeln
    inner join   adrc as d on d.addrnumber = cast( c.bstkd_e as ad_addrnum )

{
  b.auart, //Tipo ordem de venda
  d.street, //Rua
  d.house_num1, //Numero
  d.city1, //Cidade
  d.region, //Estado
  concat_with_space(concat(d.street,','),d.house_num1,1) as endereco //Endereço completo

}
where
  a.vbeln = $parameters.remessa
