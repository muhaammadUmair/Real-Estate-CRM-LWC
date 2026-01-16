({
    init: function(component, event, helper) {
        /*var propertiesIDs = [];
        var properties = component.get("v.properties");
        for (var proI = 0; proI < properties.length; proI++) {
            propertiesIDs.push(properties[proI].id);
        }
        var action = component.get("c.getPropertiesDetails");
        action.setParams({ ProIds: propertiesIDs });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                if (component.get("v.propertiesDetail") == null || component.get("v.propertiesDetail").length <= 0) {
                    var propertiesDetail = []; //component.get("v.propertiesDetail");
                    if (result.length > 0) {
                        for (var proI = 0; proI < result.length; proI++) {

                            var numberUnit = parseInt(result[proI].Title_Number_of_Units__c);
                            var unitList = [];
                            for (var i = 0; i < numberUnit; i++) {
                                unitList.push({ numberUnity: (i + 1), type: '', othertype: '', currentRent: '', squareFootage: '', status: '', condition: '', moveInDate: '', marketRent: '', isShowFields: false });
                            }
                            result[proI].unitList = unitList;
                            var rentList = [];
                            for (var i = 0; i < 3; i++) {
                                rentList.push({ numberRent: (i + 1), type: '', othertype: '', Rent: '', source: '', othersource: '', address: '', street: '', city: '', state: '', country: '', zip: '', documentId: '', documentName: '', attachFile: true });
                            }
                            result[proI].rentList = rentList;
                            var OtherIncome = [];
                            OtherIncome.push({ amount: "", category: "" });

                            result[proI].OtherIncome = OtherIncome;
                            result[proI].TimePeriodforAll = '';
                            result[proI].IncomeExpensesNotes = '';
                            result[proI].Utilities = "";
                            result[proI].Insurance = "";
                            result[proI].Landscaping = "";
                            result[proI].PestControl = "";
                            result[proI].RM = "";
                            result[proI].OnSiteMgmt = "";
                            result[proI].OffSiteMgmt = "";
                            var OtherExpense = [];
                            OtherExpense.push({ amount: "", category: "" });
                            result[proI].OtherExpense = OtherExpense;
                            result[proI].LoanBalance = "";
                            result[proI].Yearlypayment = "";
                            result[proI].CurrentTaxes = "";

                            propertiesDetail.push(result[proI]);
                        }
                        component.set("v.propertiesDetail", propertiesDetail);
                    }
                }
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
        $A.enqueueAction(action);*/
        //helper.fetchProperties(component);
    },
    AddPipelinePropertyClick: function(component, event, helper) {
        var properties = component.get("v.properties");
        var unId = 'p' + properties.length;
        properties.push({ recordId: '', property: '', estimatedValue: '', feeValue: '', pid: "", unitList: [],uniqueId:unId });
        component.set("v.properties", properties);

    },
    removePipelinePropertyClick: function(component, event, helper) {
        var ind = parseInt(event.target.dataset.ind);
        var properties = component.get("v.properties");
        var indx = ind + 1;
        var prop = component.get("v.prop");
        var index = 0;
        var nameOfProperty = '';
        properties.indexOf(ind);
        properties.forEach(function(ele) {
            if (index == ind) {
                var deleteproperties = component.get("v.deleteproperties");
                if(ele.pid != null && ele.pid != ''){
                    deleteproperties.push({ Id:ele.recordId });
                }
                component.set("v.deleteproperties",deleteproperties);
                nameOfProperty = properties[index].property;
                properties.splice(index, 1);
            }
            index++;
        });
        component.set("v.properties", properties);
        var propertiesDetail = component.get("v.propertiesDetail");
        if (component.get("v.propertiesDetail") != null || component.get("v.propertiesDetail").length > 0) {
            var index = 0;
            propertiesDetail.forEach(function(ele) {
                if (nameOfProperty == propertiesDetail[index].Name) {
                    propertiesDetail.splice(index, 1);
                }
                index++;
            });
            component.set("v.propertiesDetail", propertiesDetail);
        }
        /*prop.indexOf(indx);
        prop.forEach(function(ele) {
            if (index == indx) {
                prop.splice(index, 1);
            }
            index++;
        });
        component.set("v.prop", prop);/*/
    },
    handleChange: function(component, event, helper) {
        var properties = component.get("v.properties");
        var prop = [];
        var ind = event.getSource().get('v.id');
        var a = properties[ind].id;
        var check = false;
        if (event.getSource().get('v.value') == '') {
            check = true;
            var propertiesDetail = component.get("v.propertiesDetail");
            if (component.get("v.propertiesDetail") != null || component.get("v.propertiesDetail").length > 0) {
                var index = 0;
                propertiesDetail.forEach(function(ele) {
                    if (index == ind) {
                        propertiesDetail.splice(index, 1);
                    }
                    index++;
                });
                component.set("v.propertiesDetail", propertiesDetail);
            }
        }
        /*else if (check == true) {

                   var index = 0;
                   prop.indexOf(ind);
                   prop.forEach(function(ele) {
                       if (index == ind) {
                           prop.splice(index, 1);
                       }
                       index++;
                   });
                   component.set("v.prop", prop);
                   //properties.push({ recordId: '', property: '', estimatedValue: '', feeValue: '', id: a[0], unitList: [] });
                   prop.push({ recordId: '', property: '', estimatedValue: '', feeValue: '', id: a[0], unitList: [] });
                   component.set("v.prop", prop);
                   check = false;


               } 
        else if (event.getSource().get('v.value') != '') {
            properties[ind].id = event.getSource().get('v.value');
            component.set("v.properties", properties);
            var action = component.get("c.getPropertiesDetails");
            action.setParams({ ProIds: a[0] });
            action.setCallback(this, function(response) {
                var state = response.getState();
                if (state === "SUCCESS") {
                    var result = response.getReturnValue();
                    var propertiesDetail = component.get("v.propertiesDetail");
                    if (result.length > 0) {
                        for (var proI = 0; proI < result.length; proI++) {

                            var numberUnit = parseInt(result[proI].Title_Number_of_Units__c);
                            var unitList = [];
                            for (var i = 0; i < numberUnit; i++) {
                                unitList.push({ numberUnity: (i + 1), type: '', othertype: '', currentRent: '', squareFootage: '', status: '', condition: '', moveInDate: '', marketRent: '', isShowFields: false });
                            }
                            result[proI].unitList = unitList;
                            var rentList = [];
                            for (var i = 0; i < 3; i++) {
                                rentList.push({ numberRent: (i + 1), type: '', othertype: '', Rent: '', source: '', othersource: '', address: '', street: '', city: '', state: '', country: '', zip: '', documentId: '', documentName: '', attachFile: true });
                            }
                            result[proI].rentList = rentList;
                            var OtherIncome = [];
                            OtherIncome.push({ amount: "", category: "" });

                            result[proI].OtherIncome = OtherIncome;
                            result[proI].TimePeriodforAll = '';
                            result[proI].IncomeExpensesNotes = '';
                            result[proI].Utilities = "";
                            result[proI].Insurance = "";
                            result[proI].Landscaping = "";
                            result[proI].PestControl = "";
                            result[proI].RM = "";
                            result[proI].OnSiteMgmt = "";
                            result[proI].OffSiteMgmt = "";
                            var OtherExpense = [];
                            OtherExpense.push({ amount: "", category: "" });
                            result[proI].OtherExpense = OtherExpense;
                            result[proI].LoanBalance = "";
                            result[proI].Yearlypayment = "";
                            result[proI].CurrentTaxes = "";

                            propertiesDetail.push(result[proI]);
                        }
                        component.set("v.propertiesDetail", propertiesDetail);
                    }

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
            /*prop.push({ recordId: '', property: '', estimatedValue: '', feeValue: '', id: a[0], unitList: [] });
            component.set("v.prop", prop);
        }
*/


        //console.log(component.find('property')[ind].get('v.value'));
    },
    handleEstimatedValue: function(component, event, helper) {
        var properties = component.get("v.properties");
        var prop = [];
        var ind = event.getSource().get('v.id');
        properties[ind].estimatedValue = event.getSource().get('v.value');
        component.set("v.properties", properties);
    },
    handleFeeValue: function(component, event, helper) {
        var properties = component.get("v.properties");
        var ind = event.getSource().get('v.id');
        properties[ind].feeValue = event.getSource().get('v.value');;
        component.set("v.properties", properties);
    }
})