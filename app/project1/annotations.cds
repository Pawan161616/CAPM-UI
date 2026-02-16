using Catalogservice as service from '../../srv/CatalogService';

annotate service.POs with @(
    //SelectionFields is for filters
    UI.SelectionFields           : [
        PO_ID,
        LIFECYCLE_STATUS,
        OVERALL_STATUS
    ],
    //FieldGroup is like simple form in ui5. just label value part.
    UI.FieldGroup #GeneratedGroup: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                //type DataField is used when giving value as text.
                $Type: 'UI.DataField',
                Label: 'PO_ID',
                Value: PO_ID,
            },
            {
                $Type: 'UI.DataField',
                Label: 'LIFECYCLE_STATUS',
                Value: LIFECYCLE_STATUS,
            },
            {
                $Type: 'UI.DataField',
                Label: 'OVERALL_STATUS',
                Value: OVERALL_STATUS,
            },
            {
                $Type: 'UI.DataField',
                Label: 'NOTE',
                Value: NOTE,
            },
        ],
    },
    //Facets are used in object page, that tabs we see there are facets below header info
    UI.Facets                    : [
        {
            //ReferenceFacet are the one which are declared here but are linked with UI annotations via Targets
            //.. which will seen inside it 
            $Type : 'UI.ReferenceFacet',
            ID    : 'GeneratedFacet1',
            Label : 'General Information',
            //here directly linking with annotation as this annotation is defined in current service.POs.
            Target: '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'GeneratedFacet2',
            Label : 'PO Items',
            //since here lineitem is defined in POItem entity of service hence we use 'Items' first as POs is linked with POItem via
            //..Items composition.
            //Since POs is linked with composition of many with POItems , response for this target of facet will be in array of object.herence..@UI.Hidden
            //..here we can use lineItem.
            Target: 'Items/@UI.LineItem'
        }
    ],
    //lineItem is for creating table, here we give columns name in label and bind it with table values.
    UI.LineItem                  : [
        {
            $Type: 'UI.DataField',
            Label: 'PO_ID',
            Value: PO_ID,
        },
        {
            $Type                    : 'UI.DataField',
            Label                    : 'LIFECYCLE_STATUS',
            Value                    : LIFECYCLE_STATUS,
            //here Criticality is linked with a new attribute 'Critically' defined in service entity which store Integer 1,2,3 showing 
            //error,warning and success depending on value of LIFECYCLE_STATUS maintained in HANA cloud.
            Criticality              : Critically,
            CriticalityRepresentation: #WithIcon
        },
        {
            $Type: 'UI.DataField',
            Label: 'OVERALL_STATUS',
            Value: OVERALL_STATUS,
        },
        {
            $Type: 'UI.DataField',
            Label: 'NOTE',
            Value: NOTE,
        },
    ],
    UI.HeaderInfo                : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : 'Purchase Order Header',
        TypeNamePlural: 'Purchase Orders',
        Title         : {
            Label: 'PO ID',
            Value: PO_ID
        },
        Description   : {
            Label: 'Company',
            //If you want to link with property of businesspartner entity through POs via association.
            Value: PARTNER_GUID.COMPANY_NAME
        }
    }
);

annotate Catalogservice.POItems with @(UI: {
    LineItem                    : [
        {
            $Type: 'UI.DataField',
            Label: 'PO ITEM POSITION',
            Value: PO_ITEM_POS
        },
        {
            $Type: 'UI.DataField',
            Label: 'Product ID',
            Value: PRODUCT_GUID_ID
        }
    ],
    HeaderInfo                  : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : 'PO Item',
        TypeNamePlural: 'PO Items',
        Title         : {
            Label: 'PO Item Number',
            Value: PRODUCT_GUID_ID
        },
        Description   : {Value: PRODUCT_GUID.Description}
    },
    Facets                      : [
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'ProductInfoFacet1',
            Label : 'Product Info',
            Target: '@UI.FieldGroup#POItemHeaderInfo'
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'ProductInfoFacet2',
            Label : 'Product Info',
            //Here since POItems is in association with Product entity ,it returns object value and hence we can't use lineItems(table in ui5)..@UI.Hidden,
            //.. but FieldGroup(simple form in ui5) would be best here. 
            Target: 'PRODUCT_GUID/@UI.FieldGroup#ProductHeaderGroup'
        }
    ],

    FieldGroup #POItemHeaderInfo: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'PO Number',
                Value: PARENT_KEY_ID
            },
            {
                $Type: 'UI.DataField',
                Label: 'PO Position',
                Value: PO_ITEM_POS
            },
            {
                $Type: 'UI.DataField',
                Label: 'Product Number',
                Value: PRODUCT_GUID_ID
            },
            {
                $Type: 'UI.DataField',
                Label: 'Category',
                Value: PRODUCT_GUID.CATEGORY
            }
        ]
    },


});

annotate Catalogservice.Product with @(UI: {

    FieldGroup #ProductHeaderGroup: {
        $Type: 'UI.FieldGroupType',
        Data : [{
            $Type: 'UI.DataField',
            Label: 'Product ID',
            Value: PRODUCT_ID
        },
        {
            $Type: 'UI.DataField',
            Label: 'Type Code',
            Value: TYPE_CODE
        },
        {
            $Type: 'UI.DataField',
            Label: 'Category',
            Value: CATEGORY
        },
        {
            $Type: 'UI.DataField',
            Label: 'Supplier',
            Value: SUPPLIER_GUID_ID
        },
        {
            $Type: 'UI.DataField',
            Label: 'Tax code',
            Value: TAX_TARIF_CODE
        },
        {
            $Type: 'UI.DataField',
            Label: 'Description',
            Value: Description
        }]

    }
});
