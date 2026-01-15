
namespace RiskManagement;

using { BusinessPartnerA2X } from '../srv/external/BusinessPartnerA2X.cds';

entity Risk {
    key ID : UUID;
    title : String(100);
    prio : String(100);
    desc : String(100);
    impact : Integer;
    criticality : Integer;
    
    
    supplier_BusinessPartner : String(10);
    
    
    supplierName : String(100);
    supplierBlocked : Boolean;
    
    
    supplier : Association to BusinessPartnerA2X.A_BusinessPartner 
               on supplier.BusinessPartner = supplier_BusinessPartner;
    
    
    miti_ID : UUID;
    miti : Association to Mitigations on miti.ID = miti_ID;
}

entity Mitigations {
    key ID : UUID;
    createdAt : String(100);
    createdBy : String(100);
    description : String(100);
    owner : String(100);
    timeline : String(100);
    risks : Association to many Risk on risks.miti = $self;
}





