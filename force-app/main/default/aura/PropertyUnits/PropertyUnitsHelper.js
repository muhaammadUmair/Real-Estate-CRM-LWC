({
    fetchProperty: function(component) {
        var action = component.get("c.getPropertyDetails");
        action.setParams({ ProId: component.get("v.selectedProperty") });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                var numberUnit = parseInt(result.Title_Number_of_Units__c);
                component.set('v.numberUnit', numberUnit);
                var unitList = [];
                for (var i = 0; i < numberUnit; i++) {
                    unitList.push({ numberUnity: (i + 1), type_U: '', othertype: '', currentRent: '', squareFootage: '', status: '', condition: '', moveInDate: '', marketRent: '' });
                }
                component.set('v.unitList', unitList);
            } else if (state === "INCOMPLETE") {
                // do something
            } else if (state === "ERROR") {
                var errors = response.getError();
                if (errors) {
                    if (errors[0] && errors[0].message) {
                        console.log("Error message: " +
                            errors[0].message);
                    }
                } else {
                    console.log("Unknown error");
                }
            }
        });
        $A.enqueueAction(action);
    }
})