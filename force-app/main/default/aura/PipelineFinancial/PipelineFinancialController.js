({
    init : function(component, event, helper) {
        console.log(component.get("v.propertyRec"));
    },
    addPropertyOtherIncomeClick : function(component, event, helper){
        var propertyRec = component.get("v.propertyRec");
        propertyRec.OtherIncome.push({ amount: "", category: "" });
        component.set("v.propertyRec",propertyRec);
    },
    addPropertyOtherExpenseClick : function(component, event, helper){
        var propertyRec = component.get("v.propertyRec");
        propertyRec.OtherExpense.push({ amount: "", category: "" });
        component.set("v.propertyRec",propertyRec);
    },
    removePropertyOtherIncomeClick: function(component, event, helper) {
        var ind = parseInt(event.target.dataset.ind);
        var properties = component.get("v.propertyRec");
        var index = 0;
        properties.OtherIncome.forEach(function(ele) {
            if (index == ind) {
                var deleteOtherIncome = component.get("v.deleteOtherIncome");
                if(ele.otherincomeId){
                    if(ele.otherincomeId != null && ele.otherincomeId != ''){
                        deleteOtherIncome.push({ Id:ele.otherincomeId });
                    }
                    component.set("v.deleteOtherIncome",deleteOtherIncome);
                }
                properties.OtherIncome.splice(index, 1);
            }
            index++;
        });
        component.set("v.propertyRec", properties);


    },
    removePropertyOtherExpenseClick: function(component, event, helper) {
        var ind = parseInt(event.target.dataset.ind);
        var properties = component.get("v.propertyRec");
        var index = 0;
        properties.OtherExpense.forEach(function(ele) {
            if (index == ind) {
                var deleteOtherExpense = component.get("v.deleteOtherExpense");
                if(ele.otherExpenseId){
                    if(ele.otherExpenseId != null && ele.otherExpenseId != ''){
                        deleteOtherExpense.push({ Id:ele.otherExpenseId });
                    }
                    component.set("v.deleteOtherExpense",deleteOtherExpense);
                }
                properties.OtherExpense.splice(index, 1);
            }
            index++;
        });
        component.set("v.propertyRec", properties);


    }
})