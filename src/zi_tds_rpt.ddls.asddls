@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TDS Report - Interface View'
@Metadata.ignorePropagatedAnnotations: true


define root view entity ZI_TDS_RPT
  as select from    I_OperationalAcctgDocItem as base
  left outer join      I_OperationalAcctgDocItem as _Supplier on  _Supplier.AccountingDocument     =  base.AccountingDocument
                                                           and _Supplier.CompanyCode            =  base.CompanyCode
                                                           and _Supplier.FiscalYear             =  base.FiscalYear
                                                           and _Supplier.AccountingDocumentItem =  '001'
                                                           and _Supplier.Supplier               <> ''
  -- Join to get DocumentReferenceID
    left outer join I_JournalEntry            as accdoc    on  accdoc.AccountingDocument = base.AccountingDocument
                                                           and accdoc.CompanyCode        = base.CompanyCode
                                                           and accdoc.FiscalYear         = base.FiscalYear

  -- Join to get Tax fields
    left outer join I_Withholdingtaxitem      as wht       on  wht.AccountingDocument = base.AccountingDocument
                                                           and wht.CompanyCode        = base.CompanyCode
                                                           and wht.FiscalYear         = base.FiscalYear
                                                           and wht.GLAccount          = base.GLAccount

  -- Join to get Supplier Name and PAN Number
    left outer join I_Supplier                as sup       on sup.Supplier = _Supplier.Supplier

  -- Join to get Official Withholding Tax Code
    left outer join I_Extendedwhldgtaxcode    as ext       on  ext.WithholdingTaxType = wht.WithholdingTaxType
                                                           and ext.WithholdingTaxCode = wht.WithholdingTaxCode

{
  key   base.CompanyCode,
  key   base.AccountingDocument,
  key   base.FiscalYear,
  key   base.AccountingDocumentItem,
  key   base.GLAccount                    as GLAccount,
        // key  base.AccountingDocumentType       as DocumentType,
        //   key    base.PostingDate                  as PostingDate,
        //    key   base.DocumentDate                 as DocumentDate,
        //     key  base.TaxSection                   as SectionCode,
        //     key  base.Supplier as Supplier,
        -- From I_AccountingDocument
        accdoc.DocumentReferenceID        as DocumentRef,

        -- From I_OperationalAcctgDocItem
        base.AccountingDocumentType       as DocumentType,
        base.PostingDate                  as PostingDate,
        base.DocumentDate                 as DocumentDate,
        base.TaxSection                   as SectionCode,


        base.DebitCreditCode              as DebitCreditCode,

        -- From I_Supplier
        sup.Supplier                      as Supplier,
        sup.SupplierName                  as SupplierName,
        sup.BusinessPartnerPanNumber      as PANNumber,

        -- From I_WithholdingTaxItem
        wht.WithholdingTaxType            as TaxType,
        wht.WithholdingTaxCode            as TaxCode,
        wht.WithholdingTaxPercent         as TaxRate,


        base.CompanyCodeCurrency          as CurrencyCode,


        @Semantics.amount.currencyCode: 'CurrencyCode'
        wht.WhldgTaxBaseAmtInCoCodeCrcy   as BaseAmount,

        @Semantics.amount.currencyCode: 'CurrencyCode'
        case
          when base.TransactionTypeDetermination <> 'WIT'
          then base.AmountInCompanyCodeCurrency
          else wht.WhldgTaxAmtInCoCodeCrcy
        end                               as TaxAmount,

        wht.SupplierRecipientType         as RecipientType,
        wht.WhldgTaxExmptCertificate      as ExemptionNumber,
        wht.IN_ClrgWithholdingTaxDocument as InternalChallanNumber,
        wht.IN_ClrgWithholdingTaxDate     as InternalChallanDate,

        -- From I_ExtendedWhldgTaxCode
        ext.OfficialWhldgTaxCode          as OffWtaxKey

}
where
  (
       base.AccountingDocumentType = 'RE'
    or base.AccountingDocumentType = 'KR'
    or base.AccountingDocumentType = 'KG'
    or base.AccountingDocumentType = 'SA'
    or base.AccountingDocumentType = 'KZ'
  )
  and(
       base.GLAccount              = '0010020140'
    or base.GLAccount              = '0020070025'
    or base.GLAccount              = '0020070026'
    or base.GLAccount              = '0020070027'
    or base.GLAccount              = '0020070030'
    or base.GLAccount              = '0020070031'
    or base.GLAccount              = '0020070032'
    or base.GLAccount              = '0020070033'
    or base.GLAccount              = '0020070034'
    or base.GLAccount              = '0020070035'
    or base.GLAccount              = '0020070036'
    or base.GLAccount              = '0020070037'
    or base.GLAccount              = '0020070038'
    or base.GLAccount              = '0020070039'
    or base.GLAccount              = '0020070047'
    or base.GLAccount              = '0020070048'
    or base.GLAccount              = '0020070049'
    or base.GLAccount              = '0020070050'
    or base.GLAccount              = '0020070057'
    or base.GLAccount              = '0020070063'
    or base.GLAccount              = '0020070082'
  )
 //and   base.AccountingDocument     = '0100000004'
