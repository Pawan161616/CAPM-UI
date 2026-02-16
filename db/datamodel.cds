namespace pawan.db;

using {
    cuid,
    temporal
} from '@sap/cds/common';

context master {
    entity businesspartner : cuid {
        BP_ROLE       : String(2);
        EMAIL_ADDRESS : String(64);
        PHONE_NUMBER  : String(14);
        FAX_NUMBER    : String(14);
        WEB_ADDRESS   : String(64);
        ADDRESS_GUID  : Association to address;
        BP_ID         : String(16);
        COMPANY_NAME  : String(80);
    }

    entity address : cuid {
        CITY            : String(120);
        POSTAL_CODE     : String(14);
        STREET          : String(64);
        BUILDING        : String(64);
        COUNTRY         : String(2);
        ADDRESS_TYPE    : String(2);
        VAL_START_DATE  : Date;
        VAL_END_DATE    : Date;
        LATITUDE        : Decimal;
        LONGITUDE       : Decimal;
        businesspartner : Association to one businesspartner
                              on businesspartner.ADDRESS_GUID = $self;
    }


    entity product : cuid {
        PRODUCT_ID     : String(28);
        TYPE_CODE      : String(2);
        CATEGORY       : String(32);
        // DESC_GUID   : Association to prodtext;
        Description    : localized String(255);
        SUPPLIER_GUID  : Association to master.businesspartner;
        TAX_TARIF_CODE : Integer;
        MEASURE_UNIT   : String(2);
        WEIGHT_MEASURE : Decimal;
        WEIGHT_UNIT    : String(2);
        PRICE          : Decimal;
        WIDTH          : Decimal;
        DEPTH          : Decimal;
        HEIGHT         : Decimal;
        DIM_UNIT       : String(2);
    }

    aspect guid {
        key ID : UUID;
    }

// entity employees : guid {
//     nameFirst     : String(40);
//     nameMiddle    : String(40);
//     nameLast      : String(40);
//     nameInitials  : String(40);
//     sex           : common.Gender;
//     language      : String(1);
//     phoneNumber   : common.PhoneNumber;
//     email         : common.Email;
//     loginName     : String(12);
//     Currency      : Currency;
//     salaryAmount  : common.AmountT;
//     accountNumber : String(16);
//     bankId        : String(20);
//     bankName      : String(64);
// }
}

context transaction {
    entity purchaseorder : cuid {
        PO_ID            : String(24);
        //Association is loose coupling i.e. we can create businesspartner individually
        //no need to create purchase order as well for business partner.
        PARTNER_GUID     : Association to one master.businesspartner;
        LIFECYCLE_STATUS : String(1);
        OVERALL_STATUS   : String(1);
        //Composition is tight coupling i,e. we can not create POItems separately,
        //we have to create  a PO and then only POItems are created.
        Items            : Composition of many poitems
                               on Items.PARENT_KEY = $self;
        NOTE             : String(256);
    }

    entity poitems : cuid {
        PARENT_KEY   : Association to purchaseorder;
        PO_ITEM_POS  : Integer;
        PRODUCT_GUID : Association to master.product;
    }
}
