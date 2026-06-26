@EndUserText.label: 'TDS Report - Projection View'
@AccessControl.authorizationCheck: #NOT_REQUIRED

@UI.headerInfo: {
  typeName:       'TDS Report',
  typeNamePlural: 'TDS Reports'
}
@Metadata.allowExtensions: true
define root view entity ZC_TDS_RPT
  provider contract transactional_query
  as projection on ZI_TDS_RPT

{

  key CompanyCode,

  key AccountingDocument,

  key FiscalYear,

  key AccountingDocumentItem,
  key      GLAccount,
      // key   DocumentType,
      //   key     PostingDate,
      //    key   DocumentDate,
      //     key  SectionCode,
      //     key  Supplier,

      PostingDate,
      DocumentRef,
      DocumentType,
      DocumentDate,
      SectionCode,
      Supplier,
      SupplierName,
      PANNumber,
 
      TaxType,
      TaxCode,
      TaxRate,
      CurrencyCode,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      BaseAmount,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      TaxAmount,
      DebitCreditCode,
      OffWtaxKey,
      RecipientType,
      ExemptionNumber,
      InternalChallanNumber,
      InternalChallanDate

}
