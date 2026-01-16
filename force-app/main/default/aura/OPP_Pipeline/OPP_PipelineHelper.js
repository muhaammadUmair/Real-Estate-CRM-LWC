({
    getData: function(component) {
        var action = component.get("c.getOPPData");
        action.setParams({ oppID: component.get('v.recordId') });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                component.set('v.AccountName', result.Account.Name);
                component.set('v.StageName', result.StageName);
                if (result.StageName == 'Meaningful Contact') {
                    component.set('v.checkPath', result.StageName);
                    component.set('v.FirstMeeting', 'not');
                    component.set('v.Proposal', 'not');
                    component.set('v.Listed', 'not');
                    component.set('v.InEscrow', 'not');
                    component.set('v.Closed', 'not');

                } else if (result.StageName == 'First Meeting') {
                    component.set('v.checkPath', result.StageName);
                    component.set('v.Proposal', 'not');
                    component.set('v.Listed', 'not');
                    component.set('v.InEscrow', 'not');
                    component.set('v.Closed', 'not');

                } else if (result.StageName == 'Proposal') {
                    component.set('v.checkPath', result.StageName);
                    component.set('v.Listed', 'not');
                    component.set('v.InEscrow', 'not');
                    component.set('v.Closed', 'not');

                } else if (result.StageName == 'Listed') {
                    component.set('v.checkPath', result.StageName);
                    component.set('v.InEscrow', 'not');
                    component.set('v.Closed', 'not');

                } else if (result.StageName == 'IN ESCROW') {
                    component.set('v.checkPath', result.StageName);
                    component.set('v.Closed', 'not');

                } else if (result.StageName == 'Closed') {
                    component.set('v.checkPath', result.StageName);
                }
                component.set('v.Name', result.Name);
                component.set('v.CloseDate', result.CloseDate);
                component.set('v.Amount', result.Amount);
                component.set('v.OwnerName', result.Owner.Name);
                component.set('v.AccountId', result.AccountId);
                if (result.Campaign.Name != null && result.Campaign.Name != '') {
                    component.set('v.PrimaryCampaignSource', result.Campaign.Name);
                } else {
                    component.set('v.PrimaryCampaignSource', '');
                }
                component.set('v.Probability', result.Probability);
                component.set('v.BudgetConfirmed', result.Budget_Confirmed__c);
                component.set('v.DiscoveryCompleted', result.Discovery_Completed__c);
                component.set('v.ROIAnalysisCompleted', result.ROI_Analysis_Completed__c);
                component.set('v.LossReason', result.Loss_Reason__c);
                component.set('v.Property', result.Property__r.Name);
                component.set('v.Type', result.Type);
                component.set('v.LastModifiedByName', result.LastModifiedBy.Name);
                component.set('v.CreatedByName', result.CreatedBy.Name);
                component.set('v.LeadSource', result.LeadSource);
                component.set('v.Description', result.Description);
                component.set('v.NextStep', result.NextStep);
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
    insert: function(component) {
        var action = component.get("c.updateOpp");
        action.setParams({
            oppID: component.get('v.recordId'),
            AccountName: component.get("v.AccountId"),
            StageName: component.get("v.StageName"),
            Name: component.get("v.Name"),
            LeadSource: component.get("v.LeadSource"),
            Description: component.get("v.Description"),
            NextStep: component.get("v.NextStep"),
            Amount: component.get("v.Amount"),
            Probability: component.get("v.Probability"),
            CloseDate: component.get("v.CloseDate"),
            Property: component.get("v.PropertyId"),
            LossReason: component.get("v.LossReason"),
            ROIAnalysisCompleted: component.get("v.ROIAnalysisCompleted"),
            DiscoveryCompleted: component.get("v.DiscoveryCompleted"),
            BudgetConfirmed: component.get("v.BudgetConfirmed"),
            PrimaryCampaignSource: component.get("v.CampaignId"),
            Type1: component.get("v.Type"),
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                component.set('v.edit', false);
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
    updateStageName: function(component) {
        var action = component.get("c.updateStageName");
        action.setParams({
            oppID: component.get('v.recordId'),
            StageName: component.get("v.StageName"),
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                component.set('v.edit', false);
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
    fetchStagePickListVal: function(component, fieldName, elementId) {
        var action = component.get("c.getPicklistValues");
        action.setParams({
            "obj": component.get("v.objInfo"),
            "fld": fieldName
        });
        var opts = [];
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == "SUCCESS") {
                var allValues = response.getReturnValue();

                opts.push({
                    class: "optionClass",
                    label: "--- None ---",
                    value: ""
                });
                for (var i = 0; i < allValues.length; i++) {
                    opts.push({
                        class: "optionClass",
                        label: allValues[i],
                        value: allValues[i]
                    });
                }
                component.find(elementId).set("v.options", opts);
            }
        });
        $A.enqueueAction(action);
    },
    fetchTypePickListVal: function(component, fieldName, elementId) {
        var action = component.get("c.getPicklistValues");
        action.setParams({
            "obj": component.get("v.objInfo"),
            "fld": fieldName
        });
        var opts = [];
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == "SUCCESS") {
                var allValues = response.getReturnValue();

                opts.push({
                    class: "optionClass",
                    label: "--- None ---",
                    value: ""
                });
                for (var i = 0; i < allValues.length; i++) {
                    opts.push({
                        class: "optionClass",
                        label: allValues[i],
                        value: allValues[i]
                    });
                }
                component.find(elementId).set("v.options", opts);
            }
        });
        $A.enqueueAction(action);
    },
    fetchLossReasonPickListVal: function(component, fieldName, elementId) {
        var action = component.get("c.getPicklistValues");
        action.setParams({
            "obj": component.get("v.objInfo"),
            "fld": fieldName
        });
        var opts = [];
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == "SUCCESS") {
                var allValues = response.getReturnValue();

                opts.push({
                    class: "optionClass",
                    label: "--- None ---",
                    value: ""
                });
                for (var i = 0; i < allValues.length; i++) {
                    opts.push({
                        class: "optionClass",
                        label: allValues[i],
                        value: allValues[i]
                    });
                }
                component.find(elementId).set("v.options", opts);
            }
        });
        $A.enqueueAction(action);
    },
    fetchLeadSourcePickListVal: function(component, fieldName, elementId) {
        var action = component.get("c.getPicklistValues");
        action.setParams({
            "obj": component.get("v.objInfo"),
            "fld": fieldName
        });
        var opts = [];
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == "SUCCESS") {
                var allValues = response.getReturnValue();

                opts.push({
                    class: "optionClass",
                    label: "--- None ---",
                    value: ""
                });
                for (var i = 0; i < allValues.length; i++) {
                    opts.push({
                        class: "optionClass",
                        label: allValues[i],
                        value: allValues[i]
                    });
                }
                component.find(elementId).set("v.options", opts);
            }
        });
        $A.enqueueAction(action);
    },

})