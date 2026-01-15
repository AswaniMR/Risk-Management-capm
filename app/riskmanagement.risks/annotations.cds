
using RiskManagementService as service from '../../srv/service';

annotate service.Risk with @(
    UI.FieldGroup #GeneratedGroup: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'Title',
                Value: title,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Priority',
                Value: prio,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Description',
                Value: desc,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Impact',
                Value: impact,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Criticality',
                Value: criticality,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Supplier',
                Value: supplier_BusinessPartner,
            },
            {
                $Type: 'UI.DataField',
                Value: supplierName,
                Label: 'Business Partner Name',
            },
            {
                $Type: 'UI.DataField',
                Value: supplierBlocked,
                Label: 'Is Blocked',
            },
            {
                $Type: 'UI.DataField',
                Value: miti_ID,
                Label: 'Mitigation',
            },
        ],
    },
    UI.Facets                    : [{
        $Type : 'UI.ReferenceFacet',
        ID    : 'GeneratedFacet1',
        Label : 'General Information',
        Target: '@UI.FieldGroup#GeneratedGroup',
    }, ],
    UI.LineItem                  : [
        {
            $Type: 'UI.DataField',
            Label: 'Title',
            Value: title,
        },
        {
            $Type: 'UI.DataField',
            Label: 'Priority',
            Value: prio,
        },
        {
            $Type: 'UI.DataField',
            Label: 'Description',
            Value: desc,
        },
        {
            $Type: 'UI.DataField',
            Label: 'Impact',
            Value: impact,
        },
        {
            $Type: 'UI.DataField',
            Label: 'Criticality',
            Value: criticality,
        },
        {
            $Type: 'UI.DataField',
            Value: supplier_BusinessPartner,
            Label: 'Supplier',
        },
        
    ],
);


annotate service.Risk with {
    supplier_BusinessPartner @(
        Common.Label                   : 'Supplier',
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'A_BusinessPartner',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: supplier_BusinessPartner,
                    ValueListProperty: 'BusinessPartner',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'BusinessPartnerFullName',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'BusinessPartnerIsBlocked',
                },
            ],
        },
        Common.ValueListWithFixedValues: false
        
    );
};


annotate service.Risk with {
    miti @(
        Common.Label    : 'Mitigation',
        Common.ValueList: {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'Mitigations',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: miti_ID,
                    ValueListProperty: 'ID',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'description',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'owner',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'timeline',
                },
            ],
        }
    )
};