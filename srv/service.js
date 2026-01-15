const cds = require('@sap/cds');

module.exports = cds.service.impl(async function() {
    const { Risk, A_BusinessPartner } = this.entities;
    const bupa = await cds.connect.to('BusinessPartnerA2X');

    
    const fetchSupplier = async (businessPartnerId) => {
        try {
            const suppliers = await bupa.run(
                SELECT.from('A_BusinessPartner')
                    .columns('BusinessPartner', 'BusinessPartnerFullName', 'BusinessPartnerIsBlocked')
                    .where({ BusinessPartner: businessPartnerId })
                    .limit(1)
            );
            return suppliers?.[0] || null;
        } catch (error) {
            console.error('Error fetching supplier:', error.message);
            return null;
        }
    };

    
    this.on('READ', A_BusinessPartner, async (req) => {
        try {
            const result = await bupa.run(
                SELECT.from('A_BusinessPartner')
                    .columns('BusinessPartner', 'BusinessPartnerFullName', 'BusinessPartnerIsBlocked')
                    .limit(100)
            );
            console.log(' Loaded', result.length, 'business partners');
            return result;
        } catch (error) {
            console.error(' Value help error:', error.message);
            return [];
        }
    });

    
    this.after('READ', Risk, async (risks) => {
        if (!risks) return;
        
        const risksArray = Array.isArray(risks) ? risks : [risks];
        const supplierIds = [...new Set(risksArray.map(r => r.supplier_BusinessPartner).filter(Boolean))];
        
        if (supplierIds.length === 0) return;
        
        try {
            const suppliers = await bupa.run(
                SELECT.from('A_BusinessPartner')
                    .columns('BusinessPartner', 'BusinessPartnerFullName', 'BusinessPartnerIsBlocked')
                    .where({ BusinessPartner: { in: supplierIds } })
            );
            
            const supplierMap = new Map(suppliers.map(s => [s.BusinessPartner, s]));
            
            risksArray.forEach(risk => {
                const supplier = supplierMap.get(risk.supplier_BusinessPartner);
                if (supplier) {
                    risk.supplier = supplier;
                    risk.supplierName = supplier.BusinessPartnerFullName;
                    risk.supplierBlocked = supplier.BusinessPartnerIsBlocked;
                }
            });
            
            console.log(' Enriched', risksArray.length, 'risks');
        } catch (error) {
            console.error(' Enrichment error:', error.message);
        }
    });

    
    const autoFillSupplier = async (data) => {
        if (data.supplier_BusinessPartner) {
            const supplier = await fetchSupplier(data.supplier_BusinessPartner);
            if (supplier) {
                data.supplierName = supplier.BusinessPartnerFullName;
                data.supplierBlocked = supplier.BusinessPartnerIsBlocked;
                console.log(' Auto-filled:', supplier.BusinessPartnerFullName);
            }
        }
    };

    this.before(['CREATE', 'UPDATE'], Risk, async (req) => {
        await autoFillSupplier(req.data);
    });

    this.on('PATCH', Risk, async (req, next) => {
        await autoFillSupplier(req.data);
        return next();
    });
});

