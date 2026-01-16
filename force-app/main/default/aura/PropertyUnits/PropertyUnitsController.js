({
    init: function(component, event, helper) {

    },
    continueToFinancialClick: function(component, event, helper) {
        component.set('v.unitStep', "Finacail")
    },
    showHideFieldsClick: function(component, event, helper) {
        /*var ind = event.target.dataset.ind;
        ind = parseInt(ind);*/

        var propertyRecord = component.get("v.propertyRecord");
        propertyRecord.unitList.forEach(function(ele) {
            ele.isShowFields = !ele.isShowFields;
            
        });
        component.set("v.propertyRecord", propertyRecord);
    },
    addPropertyUnitClick: function(component, event, helper) {
        var propertyRecord = component.get("v.propertyRecord");
        propertyRecord.unitList.push({ numberUnity: (propertyRecord.unitList.length + 1), type_U: '', othertype: '', currentRent: '', squareFootage: '', status: '', condition: '', moveInDate: '', marketRent: '', isShowFields: false });
        component.set("v.propertyRecord", propertyRecord);
    },
    removePropertyUnitClick: function(component, event, helper) {
        var ind = parseInt(event.target.dataset.ind);
        var properties = component.get("v.propertyRecord");
        var index = 0;
        properties.unitList.forEach(function(ele) {
            if (index == ind) {
                var deleteUnit = component.get("v.deleteUnit");
                if(ele.unitId){
                    if(ele.unitId != null && ele.unitId != ''){
                        deleteUnit.push({ Id:ele.unitId });
                    }
                    component.set("v.deleteRent",deleteUnit);
                }
                properties.unitList.splice(index, 1);
            }
            index++;
        });
        component.set("v.propertyRecord", properties);


    }
})