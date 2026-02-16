using {
    pawan.db.master,
    pawan.db.transaction
} from '../db/datamodel';

service Catalogservice @(path: '/Catalog') {
    entity Product as projection on master.product;
    entity POs @(title: 'PO HEADER')          as
        projection on transaction.purchaseorder {
            *,
            case
                LIFECYCLE_STATUS
                when 'N'
                     then 'New'
                when 'D'
                     then 'Delivered'
                when 'B'
                     then 'Blocked'
            end as LIFECYCLE_STATUS : String,
            case
                LIFECYCLE_STATUS
                when 'N'
                     then 2
                when 'D'
                     then 1
                when 'B'
                     then 3
            end as Critically       : Integer
        };

    entity POItems @(title: 'PO Items')       as projection on transaction.poitems;
    entity BPSet @(title: 'Business Partner') as projection on master.businesspartner;
}
