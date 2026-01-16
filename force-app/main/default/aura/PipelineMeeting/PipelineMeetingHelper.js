({
    getStage: function(component) {
        console.log('I am in gs',component.get("v.recordId"));
        var action = component.get("c.getStage");
        action.setParams({ pipelineID: component.get("v.recordId") });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                console.log('result gs', result);
                if (result != null && result != '') {
                    component.set('v.pipelineStage', result.StageName);
                    console.log('result.StageName',result.StageName);
                }
            } else if (state === "INCOMPLETE") {
                // do something
            } else if (state === "ERROR") {
                var errors = response.getError();
                if (errors) {
                    if (errors[0] && errors[0].message) {
                        console.log("Error message in gs: " +
                            errors[0].message);
                    }
                } else {
                    console.log("Unknown error");
                }
            }
        });
        $A.enqueueAction(action);
    },
    getID: function(component) {
        console.log('I am in gid');
        console.log('component.get("v.recordId") ' + component.get("v.recordId"));
        var action = component.get("c.getID");
        action.setParams({ pipelineID: component.get("v.recordId"),
                           stageName: component.get("v.pipelineStage") });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                if (result != null && result != '') {
                    component.set('v.recordIds', result.meetingId.Id);
                    component.set('v.recordTypeId', result.meetingId.RecordTypeId);
                    component.set('v.meetingNotes', result.meetingId.Meeting_Note__c);
                    component.set('v.coAgent', result.meetingId.Co_Agent__c);
                    
                    component.set('v.meetingType', result.meetingId.Meeting_Type__c);
                    component.set('v.meetingProbability', result.meetingId.Meeting_Probability__c);
                    component.set('v.meetingStatus', result.meetingId.Meeting_Standing__c);
                    
                    component.set('v.startDates', result.meetingId.Start_Date__c);
                    component.set('v.endDates', result.meetingId.End_Date__c);
                    var unitList = [];
                    for (var i = 0; i < result.propetyUnitsId.length; i++) {
                        unitList.push({ recordId: result.propetyUnitsId[i].Id, numberUnity: (i + 1), type_U: '', othertype: '', currentRent: '', squareFootage: '', status: '', condition: '', moveInDate: '', marketRent: '', isShowFields: false });
                    }
                    var properties = [];
                    var propertiesDetail = [];
                    for (var i = 0; i < result.pipelineProperty.length; i++) {
                        component.set('v.isProperty', true);
                        properties.push({ recordId: result.pipelineProperty[i].Id, property: result.pipelineProperty[i].Property__r.Name, estimatedValue: result.pipelineProperty[i].Estimated_Value__c, feeValue: result.pipelineProperty[i].Fee__c, pid: result.pipelineProperty[i].Property__c, unitList: unitList,uniqueId:'p'+i});
                        component.set("v.properties", properties);
                        
                    }
                    for (var proI = 0; proI < properties.length; proI++) {
                        properties[proI].Name = properties[proI].property.split(",")[0].trim() +', '+properties[proI].property.split(",")[1].trim()+', '+properties[proI].property.split(",")[2].trim();
                        properties[proI].Id = properties[proI].recordId;
                        var unitList = [];
                        for (var j= 0; j< result.propetyUnitsId.length; j++) {
                            if(properties[proI].recordId == result.propetyUnitsId[j].Pipeline_Property__c){
                                if(result.propetyUnitsId[j].Id)
                                var unitId = result.propetyUnitsId[j].Id;
                                if(result.propetyUnitsId[j].Unit_Type__c)
                                var type = result.propetyUnitsId[j].Unit_Type__c;
                                if(result.propetyUnitsId[j].Other_Unit__c)
                                var othertype = result.propetyUnitsId[j].Other_Unit__c;
                                if(result.propetyUnitsId[j].Current_Rent__c)
                                var currentRent = result.propetyUnitsId[j].Current_Rent__c;
                                if(result.propetyUnitsId[j].Square_Footage__c)
                                var squareFootage = result.propetyUnitsId[j].Square_Footage__c;
                                if(result.propetyUnitsId[j].Status__c)
                                var statuss = result.propetyUnitsId[j].Status__c;
                                if(result.propetyUnitsId[j].Condition__c)
                                var condition = result.propetyUnitsId[j].Condition__c;
                                if(result.propetyUnitsId[j].Move_In_Date__c)
                                var moveInDate = result.propetyUnitsId[j].Move_In_Date__c;
                                if(result.propetyUnitsId[j].Market_Rent__c)
                                var marketRent = result.propetyUnitsId[j].Market_Rent__c;
                                if(result.propetyUnitsId[j].Property_Unit__c)
                                var numberUnity = result.propetyUnitsId[j].Property_Unit__c;
                        
                                unitList.push({ unitId:unitId, numberUnity: numberUnity, type_U: type, othertype: othertype, currentRent: currentRent, squareFootage: squareFootage, status: statuss, condition: condition, moveInDate: moveInDate, marketRent: marketRent, isShowFields: false,uniqueId:'p'+'i' });
                            }
                        }
                        properties[proI].unitList = unitList;
                       
                        var rentList = [];
                        for (var j = 0; j < result.meetingRentComparableId.length; j++) {
                            if(properties[proI].recordId == result.meetingRentComparableId[j].Pipeline_Property__c){
                                if(result.meetingRentComparableId[j].Id)
                                var rentId = result.meetingRentComparableId[j].Id;
                                if(result.meetingRentComparableId[j].Number__c)
                                var numberRent = result.meetingRentComparableId[j].Number__c;
                                if(result.meetingRentComparableId[j].Unit_Type__c)
                                var type = result.meetingRentComparableId[j].Unit_Type__c;
                                if(result.meetingRentComparableId[j].Other_Unit__c)
                                var othertype = result.meetingRentComparableId[j].Other_Unit__c;
                                if(result.meetingRentComparableId[j].Rent__c)
                                var Rent = result.meetingRentComparableId[j].Rent__c;
                                if(result.meetingRentComparableId[j].Source__c)
                                var source = result.meetingRentComparableId[j].Source__c;
                                if(result.meetingRentComparableId[j].Other_Source__)
                                var othersource = result.meetingRentComparableId[j].Other_Source__c;
                                if(result.meetingRentComparableId[j].Mailing_Address__c)
                                var address = result.meetingRentComparableId[j].Mailing_Address__c;
                                if(result.meetingRentComparableId[j].Mailing_Street__c)
                                var street = result.meetingRentComparableId[j].Mailing_Street__c;
                                if(result.meetingRentComparableId[j].Mailing_City__c)
                                var city = result.meetingRentComparableId[j].Mailing_City__c;
                                if(result.meetingRentComparableId[j].Mailing_State__c)
                                var state = result.meetingRentComparableId[j].Mailing_State__c;
                                if(result.meetingRentComparableId[j].Mailing_Country__c)
                                var country = result.meetingRentComparableId[j].Mailing_Country__c;
                                if(result.meetingRentComparableId[j].Mailing_Zip__c)
                                var zip = result.meetingRentComparableId[j].Mailing_Zip__c;
                                if(result.meetingRentComparableId[j].uniqueId__c)
                                var uniqueId = result.meetingRentComparableId[j].uniqueId__c;
                                var documentId = '';
                                var documentName = '';
                                var attachFile = true;
                                if(result.pipelineContentDocumentLink.length != null && result.pipelineContentDocumentLink.length >0){
                                    for (var k = 0; k < result.pipelineContentDocumentLink.length; k++){
                                        if(result.pipelineContentDocumentLink[k].LinkedEntityId == result.meetingRentComparableId[j].Id){
                                            documentId = result.pipelineContentDocumentLink[k].ContentDocumentId;
                                            documentName = result.pipelineContentDocumentLink[k].ContentDocument.Title;
                                            attachFile = false;
                                        }
                                    }
                                }
                                rentList.push({ rentId:rentId, numberRent: numberRent, type_Z: type, othertype: type, Rent: Rent, source: source, othersource: othersource, address: address, street: street, city: city, state: state, country: country, zip: zip, documentId: documentId, documentName: documentName, attachFile: attachFile,uniqueId:uniqueId  });
                            }
                        }
                        properties[proI].rentList = rentList;
                
                        var OtherIncome = [];
                        for (var j = 0; j < result.propertyOtherIncomeId.length; j++){
                            if(properties[proI].recordId == result.propertyOtherIncomeId[j].Pipeline_Property__c){
                                if(result.propertyOtherIncomeId[j].Id)
                                var otherincomeId = result.propertyOtherIncomeId[j].Id;
                                if(result.propertyOtherIncomeId[j].Amount__c)
                                var amount = result.propertyOtherIncomeId[j].Amount__c;
                                if(result.propertyOtherIncomeId[j].Category__c)
                                var category = result.propertyOtherIncomeId[j].Category__c;
                                OtherIncome.push({ otherincomeId:otherincomeId, amount: amount, category: category,uniqueId:'p0'});
                            }
                        }
                        properties[proI].OtherIncome = OtherIncome;
                
                        var OtherExpense = [];
                        for (var j = 0; j < result.propertyExpenseId.length; j++){
                            if(properties[proI].recordId == result.propertyExpenseId[j].Pipeline_Property__c){
                                if(result.propertyExpenseId[j].Id)
                                var otherExpenseId = result.propertyExpenseId[j].Id;
                                if(result.propertyExpenseId[j].Amount__c)
                                var amount = result.propertyExpenseId[j].Amount__c;
                                if(result.propertyExpenseId[j].Category__c)
                                var category = result.propertyExpenseId[j].Category__c;
                                OtherExpense.push({ otherExpenseId:otherExpenseId, amount: amount, category: category,uniqueId:'p0'});
                            }
                        }
                        properties[proI].OtherExpense = OtherExpense;
                
                        for (var j = 0; j < result.propertyIncomeExpensesIds.length; j++){
                            if(properties[proI].recordId == result.propertyIncomeExpensesIds[j].Pipeline_Property__c){
                                properties[proI].incomeExpensesId = result.propertyIncomeExpensesIds[j].Id;
                                properties[proI].TimePeriodforAll = result.propertyIncomeExpensesIds[j].Time_Period_for_All__c;
                                properties[proI].IncomeExpensesNotes = result.propertyIncomeExpensesIds[j].Income_Expenses_Notes__c;
                                properties[proI].Utilities = result.propertyIncomeExpensesIds[j].Utilities__c;
                                properties[proI].Insurance = result.propertyIncomeExpensesIds[j].Insurance__c;
                                properties[proI].Landscaping = result.propertyIncomeExpensesIds[j].Landscaping__c;
                                properties[proI].PestControl = result.propertyIncomeExpensesIds[j].Pest_Control__c;
                                properties[proI].RM = result.propertyIncomeExpensesIds[j].R_M__c;
                                properties[proI].OnSiteMgmt = result.propertyIncomeExpensesIds[j].On_Site_Mgmt__c;
                                properties[proI].OffSiteMgmt = result.propertyIncomeExpensesIds[j].Off_Site_Mgmt__c;
                                properties[proI].LoanBalance = result.propertyIncomeExpensesIds[j].Loan_Balance__c;
                                properties[proI].Yearlypayment = result.propertyIncomeExpensesIds[j].Yearly_payment__c;
                                properties[proI].CurrentTaxes = result.propertyIncomeExpensesIds[j].Current_Taxes__c;
                            }
                        }                                                
                        properties[proI].uniqueId = 'p'+proI;
                        if((result.propetyUnitsId.length != null && result.propetyUnitsId.length > 0) || (result.meetingRentComparableId.length != null && result.meetingRentComparableId.length > 0))
                        propertiesDetail.push(properties[proI]);
                    }
                    component.set("v.propertiesDetail", propertiesDetail);
                    var coAgent = [];
                    if(result.pipelineCoAgent.length>0){
                        for (var i = 0; i < result.pipelineCoAgent.length; i++) {
                            coAgent.push({ recordId: result.pipelineCoAgent[i].Id, coAgent: result.pipelineCoAgent[i].Agent__c ,Id:result.pipelineCoAgent[i].Id});
                            component.set("v.coAgent", coAgent);
                        }
                    }
                    else{
                        component.set("v.coAgent", []);
                    }
                    /*var propertiesDetail = [];

                    var unitList = [];
                    for (var i = 0; i < result.propetyUnitsId.length; i++) {
                        unitList.push({ recordId: result.propetyUnitsId[i].Id, numberUnity: (i + 1), type: '', othertype: '', currentRent: '', squareFootage: '', status: '', condition: '', moveInDate: '', marketRent: '', isShowFields: false });
                    }
                    propertiesDetail.unitList = unitList;
                    var rentList = [];
                    for (var i = 0; i < result.meetingRentComparableId.length; i++) {
                        rentList.push({ recordId: result.meetingRentComparableId[i].Id, numberRent: (i + 1), type: '', othertype: '', Rent: '', source: '', othersource: '', address: '', street: '', city: '', state: '', country: '', zip: '', documentId: '', documentName: '', attachFile: true });
                    }
                    propertiesDetail.rentList = rentList;
                    var OtherIncome = [];
                    for (var i = 0; i < result.propertyOtherIncomeId.length; i++) {
                        OtherIncome.push({ otherIncomeRecordId: result.propertyOtherIncomeId[i].Id, amount: "", category: "" });
                    }
                    propertiesDetail.OtherIncome = OtherIncome;
                    var OtherExpense = [];
                    for (var i = 0; i < result.propertyExpenseId.length; i++) {
                        OtherExpense.push({ otherExpenseRecordId: result.propertyExpenseId[i].Id, amount: "", category: "" });
                    }
                    propertiesDetail.OtherExpense = OtherExpense;
                    for (var i = 0; i < result.propertyIncomeExpensesIds.length; i++) {
                        propertiesDetail.push({ recordId: result.propertyIncomeExpensesIds[i].Id });
                    }*/

                }
            } else if (state === "INCOMPLETE") {
                // do something
            } else if (state === "ERROR") {
                var errors = response.getError();
                if (errors) {
                    if (errors[0] && errors[0].message) {
                        console.log("Error message of getID: " +
                            errors[0].message);
                    }
                } else {
                    console.log("Unknown error");
                }
            }
        });
        $A.enqueueAction(action);
    },
    /*getAllEvents: function(component) {
        var action = component.get("c.getEvent");
        action.setParams({});
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                if (result != null && result != '') {
                    component.set("v.events", result);
                    var eventListTemp = result;
                    var eventList = JSON.parse(eventListTemp);
                    console.log(eventList);
                    scheduler.parse(eventList);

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
    },*/
    fetchProperties_Owner: function(component) {
        var action = component.get("c.getPipleline_Prop_Owner");
        action.setParams({ pipeID: component.get("v.recordId") });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                component.set('v.propertyId', result.Property__c);
                component.set('v.ownerId', result.AccountId);
                var address = result.Account.BillingStreet + ' ' + result.Account.BillingCity + ' ' + result.Account.BillingState + ' ' + result.Account.BillingPostalCode;
                component.set('v.oownerAddress ', address);
                if (result.Property__c && result.Property__c != '') {
                    component.set('v.isProperty', true);
                    var properties = component.get("v.properties");
                    if (properties.length == 0) {
                        properties.push({ recordId: '', property: '', estimatedValue: '', feeValue: '', pid: result.Property__c, unitList: [],uniqueId:'p0' });
                        component.set("v.properties", properties);
                    }


                }
                if (result.Account.Primary_Phone__c && result.Account.Primary_Phone__c != '') {
                    component.set("v.phone", result.Account.Primary_Phone__c);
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
    },
    fetchOwnerName: function(component) {
        console.log('I am in fon');
        console.log('component.get("v.recordId") fon' + component.get("v.recordId"));
        var action = component.get("c.getName");
        action.setParams({ pipeID: component.get("v.recordId") });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                component.set('v.oownerFirstName', result.FirstName);
                component.set('v.oownerLastName', result.LastName);

            } else if (state === "INCOMPLETE") {
                // do something
            } else if (state === "ERROR") {
                var errors = response.getError();
                if (errors) {
                    if (errors[0] && errors[0].message) {
                        console.log("Error message in fon: " +
                            errors[0].message);
                    }
                } else {
                    console.log("Unknown error");
                }
            }
        });
        $A.enqueueAction(action);
    },
    getDirectorID: function(component) {
        var action = component.get("c.getUserID");
        action.setParams({ name: component.get("v.directorid") });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                component.set('v.directorid', result.Id);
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
    },
    fetchProperties: function(component) {
        var check = true;
        var propertiesIDs = [];
        var properties = component.get("v.properties");
        var previousProperties = component.get("v.previousProperties");
        var propertyDetail = component.get("v.propertiesDetail");
        var propertyDetails = [];
        if (previousProperties == null || previousProperties.length <= 0) {
            component.set("v.previousProperties", properties);
            
        } else {
            /*if (previousProperties.length == properties.length) {
                check = false;
            } else if (previousProperties.length < properties.length) {
                var a = properties.length - previousProperties.length;
                for (var proI = 0; proI < a; proI++) {
                    var b = 0;
                    b = properties.length - proI - 1;
                    propertiesIDs.push(properties[b].id);
                }
                check = true;
            }
            /else if(previousProperties.length > properties.length){
                for (var proI = 0; proI < properties.length; proI++) {
                    for (var proId = 0; proId < propertyDetail.length; proId++) {
                        if(previousProperties[proId].Name != properties[proI].Name){
                            propertiesIDs.push(properties[proI].id);
                        }
                    }
                }
                check = false;
            }*/
           // component.set("v.previousProperties", properties);
        }
        const letters = new Set();
        var checkLength = true;
        if(properties.length < propertyDetail.length){
            checkLength = false;
        }
        for (var proI = 0; proI < properties.length; proI++) {
            if(propertyDetail != null && propertyDetail.length >0){
                for(var proIi = 0; proIi < propertyDetail.length; proIi++){
                    if(propertyDetail[proIi].Id == properties[proI].pid || propertyDetail[proIi].Id == properties[proI].recordId ){
                        propertyDetails.push(propertyDetail[proIi]);
                        propertyDetail.splice(proIi, 1);
                        break;
                    }
                    else if(checkLength){
                        letters.add(properties[proI].pid);
                    }
                }
            }
            else{
                    if(properties[proI].pid){
                        propertiesIDs.push(properties[proI].pid);
                    }
                    else{
                        propertiesIDs.push(properties[proI].id);
                    }
                    
            }
            //propertiesIDs.push(properties[proI].id);
        }
        if(letters.size > 0){
            letters.forEach (function(value) {
                propertiesIDs.push(value);
            });
        }
        
        //component.set("v.propertiesDetail");
        
        if (check) {
            var action = component.get("c.getPropertiesDetails");
            action.setParams({ ProIds: propertiesIDs });
            action.setCallback(this, function(response) {
                var state = response.getState();
                if (state === "SUCCESS") {
                    var result = response.getReturnValue();
                    if (component.get("v.propertiesDetail") == null || component.get("v.propertiesDetail").length <= 0) {
                        var propertiesDetail = [];
                    }
                    else{
                        var propertiesDetail = component.get("v.propertiesDetail");
                    }
                    if (result.length > 0) {
                        for (var proI = 0; proI < result.length; proI++) {
                            result[proI].pid = result[proI].Id;
                            result[proI].Name = result[proI].Name.split(",")[0].trim() +', '+result[proI].Name.split(",")[1].trim()+', '+result[proI].Name.split(",")[2].trim()
                            var numberUnit = parseInt(result[proI].Title_Number_of_Units__c);
                            var unitList = [];
                            for (var i = 0; i < numberUnit; i++) {
                                unitList.push({ numberUnity: (i + 1), type_U: '', othertype: '', currentRent: '', squareFootage: '', status: '', condition: '', moveInDate: '', marketRent: '', isShowFields: false,uniqueId:'p'+'i' });
                            }
                            result[proI].unitList = unitList;
                            var rentList = [];
                            for (var i = 0; i < 3; i++) {
                                rentList.push({ numberRent: (i + 1), type_Z: '', othertype: '', Rent: '', source: '', othersource: '', address: '', street: '', city: '', state: '', country: '', zip: '', documentId: '', documentName: '', attachFile: true,uniqueId:'p'+i+' '+proI  });
                            }
                            result[proI].rentList = rentList;
                            var OtherIncome = [];
                            OtherIncome.push({ amount: "", category: "",uniqueId:'p0'});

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
                            OtherExpense.push({ amount: "", category: "",uniqueId:'p0'});
                            result[proI].OtherExpense = OtherExpense;
                            result[proI].LoanBalance = "";
                            result[proI].Yearlypayment = "";
                            result[proI].CurrentTaxes = "";
                            result[proI].uniqueId = 'p'+proI;
                            propertyDetails.push(result[proI]);
                        }
                        component.set("v.propertiesDetail", propertyDetails);
                        console.log('component.set("v.propertiesDetail", propertiesDetail);', component.get("v.propertiesDetail"));
                    }
                    else if(propertyDetails.length > 0 ){
                        component.set("v.propertiesDetail", propertyDetails);
                    }
                    /*} else {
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
                                result[proI].uniqueId = 'p'+proI;
                                propertiesDetail.push(result[proI]);
                            }
                            component.set("v.propertiesDetail", propertiesDetail);
                            console.log('component.set(v.propertiesDetail);', component.get("v.propertiesDetail"));
                        }
                    }*/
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
    },
    loadTemplates: function(component, event, helper) {
        var action = component.get("c.GetEmailTemplates");
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == 'SUCCESS') {
                var result = response.getReturnValue();
                component.set('v.templates', response.getReturnValue());
                if (result.length > 0) {
                    result.forEach(function(ele) {
                        component.set('v.letteremailBody', ele.HtmlValue);
                    });
                }
            }
        });
        $A.enqueueAction(action);
    },
    getOwner: function(component, event, helper) {
        var action = component.get("c.GetOwnerDetail");
        action.setParams({ aid: component.get("v.ownerId") });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == 'SUCCESS') {
                var result = response.getReturnValue();
                if (result.length > 0) {
                    result.forEach(function(ele) {
                        component.set('v.ownerName', ele.Name);
                        component.set('v.ownerFirstName', ele.Name);
                        component.set('v.ownerAddress', ele.BillingStreet);
                        component.set('v.ownerCity', ele.BillingCity);
                        component.set('v.ownerState', ele.BillingState);
                        component.set('v.ownerZip', ele.BillingPostalCode);
                        component.set('v.letterOwnerID', ele.Id);
                    });
                    //component.set("v.properties", properties);
                }
            }
        });
        $A.enqueueAction(action);
    },
    getPropertyName: function(component, event, helper) {
        var action = component.get("c.GetPropertyName");
        action.setParams({
            pid: component.get("v.propertyId")
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == 'SUCCESS') {
                var result = response.getReturnValue();
                if (result.length > 0) {
                    result.forEach(function(ele) {
                        component.set('v.proname', ele.Name);
                    })

                }
            }
        });
        $A.enqueueAction(action);
    },
    getCurrentUser: function(component, event, helper) {
        var action = component.get("c.GetCurrentUser");
        action.setParams({});
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == 'SUCCESS') {
                var result = response.getReturnValue();
                if (result) {
                    component.set('v.curreentuserfirstname', result.FirstName);
                    component.set('v.curreentuserlastname', result.LastName);
                    component.set('v.curreentuserMobilePhone', result.MobilePhone);
                    component.set('v.curreentuserphone', result.Phone);
                    component.set('v.curreentuseremail', result.MM_Email__c);
                    component.set('v.curreentuserLICENSE', result.LICENSE__c);
                    component.set('v.curreentuserBigTitle', result.BIG_Title__c);
                    component.set('v.curreentuserSignatureimg', result.Signature_img__c);
                    component.set('v.curreentuserSignature', result.Signature__c);
                }
            }
        });
        $A.enqueueAction(action);
    },
    getUser: function(component, event, helper) {
        var action = component.get("c.GetUser");
        action.setParams({ name: component.get("v.directorid") });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == 'SUCCESS') {
                var result = response.getReturnValue();
                if (result) {
                    component.set('v.directorid', result.Id);
                    component.set('v.userFirstName', result.FirstName);
                    component.set('v.userLastName', result.LastName);
                    component.set('v.userMobilePhone', result.MobilePhone);
                    component.set('v.userPhone', result.Phone);
                    component.set('v.userEmail', result.MM_Email__c);
                    component.set('v.userBigTitle', result.BIG_Title__c);
                    component.set('v.userLICENSE', result.LICENSE__c);
                    component.set('v.userSignatureimg', result.Signature_img__c);
                    component.set('v.userSignature', result.Signature__c);
                }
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
    },
    showToast: function(title, message, type) {
        var toastEvent = $A.get("e.force:showToast");
        toastEvent.setParams({
            "title": title,
            "message": message,
            type: type
        });
        toastEvent.fire();
    },
    insert: function(component) {

        if(component.get("v.deleteCoAgent") != null){
            var action = component.get("c.deleteCoAgent");
        action.setParams({
            ids: JSON.stringify(component.get("v.deleteCoAgent"))
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                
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
        if(component.get("v.deleteproperties") != null){
            var action = component.get("c.deleteproperties");
        action.setParams({
            deletepropertiesids: JSON.stringify(component.get("v.deleteproperties"))
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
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
        if(component.get("v.deleteRent") != null){
            var action = component.get("c.deleteRent");
        action.setParams({
            deleteRentids: JSON.stringify(component.get("v.deleteRent"))
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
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
        if(component.get("v.deleteUnit") != null){
            var action = component.get("c.deleteUnit");
        action.setParams({
            deleteUnitids: JSON.stringify(component.get("v.deleteUnit"))
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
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
        if(component.get("v.deleteOtherIncome") != null){
            var action = component.get("c.deleteOtherIncome");
        action.setParams({
            deleteOtherIncomeids: JSON.stringify(component.get("v.deleteOtherIncome"))
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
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
        if(component.get("v.deleteOtherExpense") != null){
            var action = component.get("c.deleteOtherExpense");
        action.setParams({
            deleteOtherExpenseids: JSON.stringify(component.get("v.deleteOtherExpense"))
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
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
        var recordTypeName = '';
        console.log("a", component.get("v.properties"))
        console.log("b", component.get("v.propertiesDetail"))
        if(component.get("v.pipelineStage") == 'Market Analysis'){
            recordTypeName = 'Proposal';  
        }
        else{
            recordTypeName = 'First Meeting';
        }
        var action = component.get("c.insertMeeting");
        action.setParams({
            recordType: recordTypeName,
            recordId: component.get("v.recordId"),
            meetingrecordId: component.get("v.recordIds"),
            propertyId: component.get("v.propertyId"),
            ownerId: component.get("v.ownerId"),
            oownerAddress: component.get("v.oownerAddress"),
            oownerFirstName: component.get("v.oownerFirstName"),
            oownerLastName: component.get("v.oownerLastName"),
            directorid: component.get("v.directorid"),
            meetingNotes: component.get("v.meetingNotes"),
            startDates: component.get("v.startDates"),
            endTime: component.get("v.endTime"),
            endDates: component.get("v.endDates"),
            meetingType: component.get("v.meetingType"),
            meetingProbability: component.get("v.meetingProbability"),
            meetingStatus: component.get("v.meetingStatus"),
            meetingLocation: component.get("v.meetingLocation"),
            meetingAddress: component.get("v.meetingAddress"),
            meetingStreet: component.get("v.meetingStreet"),
            meetingCity: component.get("v.meetingCity"),
            meetingCountry: component.get("v.meetingCountry"),
            meetingProvince: component.get("v.meetingProvince"),
            meetingZip: component.get("v.meetingZip"),
            phone: component.get("v.phone"),
            properties: JSON.stringify(component.get("v.properties")),
            propertiesDetail: JSON.stringify(component.get("v.propertiesDetail")),
            coAgent:  JSON.stringify(component.get("v.coAgent")),
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                if(component.get('v.rescheduleMeeting') == true){
                    var compEvents = component.getEvent("componentEventFired");// getting the Instance of event
                    compEvents.setParams({ "message" : "Meeting Event Fired" });// setting the attribute of event
                    compEvents.fire();
                }
                else{
                    component.set('v.meetngEventId',result);
                    component.set('v.step', "Letter");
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
    },
})