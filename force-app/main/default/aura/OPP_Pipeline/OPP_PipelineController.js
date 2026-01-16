({
    init: function(component, event, helper) {
        helper.getData(component);

    },
    handleAccountName: function(component, event, helper) {
        component.set('v.AccountName', component.find('AccountName').get('v.value'));
    },
    handleStageName: function(component, event, helper) {
        component.set('v.StageName', component.find('StageName').get('v.value'));
    },
    handleName: function(component, event, helper) {
        component.set('v.Name', component.find('Name').get('v.value'));
    },
    handleType: function(component, event, helper) {
        component.set('v.Type', component.find('Type').get('v.value'));
    },
    handlePrimaryCampaignSource: function(component, event, helper) {
        component.set('v.PrimaryCampaignSource', component.find('PrimaryCampaignSource').get('v.value'));
    },
    handleBudgetConfirmed: function(component, event, helper) {
        component.set('v.BudgetConfirmed', component.find('BudgetConfirmed').get('v.value'));
    },
    handleDiscoveryCompleted: function(component, event, helper) {
        component.set('v.DiscoveryCompleted', component.find('DiscoveryCompleted').get('v.value'));
    },
    handleROIAnalysisCompleted: function(component, event, helper) {
        component.set('v.ROIAnalysisCompleted', component.find('ROIAnalysisCompleted').get('v.value'));
    },
    handleLossReason: function(component, event, helper) {
        component.set('v.LossReason', component.find('LossReason').get('v.value'));
    },
    handleProperty: function(component, event, helper) {
        component.set('v.Property', component.find('Property').get('v.value'));
    },
    handleOwnerName: function(component, event, helper) {
        component.set('v.OwnerName', component.find('OwnerName').get('v.value'));
    },
    handleCloseDate: function(component, event, helper) {
        component.set('v.CloseDate', component.find('CloseDate').get('v.value'));
    },
    handleProbability: function(component, event, helper) {
        component.set('v.Probability', component.find('Probability').get('v.value'));
    },
    handleAmount: function(component, event, helper) {
        component.set('v.Amount', component.find('Amount').get('v.value'));
    },
    handleSave: function(component, event, helper) {
        helper.insert(component);
    },
    handleSectionToggle: function(cmp, event) {
        var openSections = event.getParam('openSections');

        if (openSections.length === 0) {
            cmp.set('v.activeSectionsMessage', "All sections are closed");
        } else {
            cmp.set('v.activeSectionsMessage', "Open sections: " + openSections.join(', '));
        }
    },
    handleBack: function(component, event, helper) {
        component.set('v.step', "draganddrop");
    },
    handleEdit: function(component, event, helper) {
        component.set('v.edit', true);
        helper.fetchStagePickListVal(component, 'StageName', 'stageIndustry');
        helper.fetchTypePickListVal(component, 'Type', 'typeIndustry');
        helper.fetchLossReasonPickListVal(component, 'Loss_Reason__c', 'lossReasonIndustry');
        helper.fetchLeadSourcePickListVal(component, 'LeadSource', 'leadSourceIndustry');
    },
    onStagePicklistChange: function(component, event, helper) {
        component.set('v.StageName', event.getSource().get("v.value"));
        //alert(event.getSource().get("v.value"));
    },
    onTypePicklistChange: function(component, event, helper) {
        component.set('v.Type', event.getSource().get("v.value"));
        //alert(event.getSource().get("v.value"));
    },
    onLossReasonPicklistChange: function(component, event, helper) {
        component.set('v.LossReason', event.getSource().get("v.value"));
        //alert(event.getSource().get("v.value"));
    },
    onLeadSourcePicklistChange: function(component, event, helper) {
        component.set('v.LeadSource', event.getSource().get("v.value"));
        //alert(event.getSource().get("v.value"));
    },
    handleCancel: function(component, event, helper) {
        component.set('v.edit', false);
        //alert(event.getSource().get("v.value"));
    },
    showAccountHints: function(component, event, helper) {
        component.set("v.showAccountHints", true);
        var inputTxt = component.get("v.inputTxtAccount");
        var objName = component.get("v.objNameAttr");
        console.log('here' + objName);

        var action = component.get('c.getRecords');

        action.setParams({
            inputTxt: inputTxt,
            objName: 'Account'
        })

        action.setCallback(this, function(response) {
            var recordsList = response.getReturnValue();
            console.log('recordsList' + JSON.stringify(recordsList));
            component.set("v.accountRecordsList", recordsList);
        })
        $A.enqueueAction(action);
    },
    selectRecord: function(component, event, helper) {
        var ctarget = event.currentTarget;

        var id_str = ctarget.dataset.value;
        var recordName = ctarget.innerHTML;

        // use browser inbuilt dom html parser to avoid encoding such as &amp; for & in record name
        var parser = new DOMParser;
        var dom = parser.parseFromString('<!doctype html><body>' + recordName, 'text/html');
        recordName = dom.body.textContent;

        component.set("v.AccountId", id_str);
        component.set("v.inputTxtAccount", recordName);
        component.set("v.showAccountHints", false);
        $('.records').hide();
    },
    showPcsHints: function(component, event, helper) {
        component.set("v.showPcsHints", true);
        var inputTxt = component.get("v.inputTxtPcs");
        var objName = component.get("v.objNameAttr");
        console.log('here' + objName);

        var action = component.get('c.getRecords');

        action.setParams({
            inputTxt: inputTxt,
            objName: 'Campaign'
        })

        action.setCallback(this, function(response) {
            var recordsList = response.getReturnValue();
            console.log('recordsList' + JSON.stringify(recordsList));
            component.set("v.pcsRecordsList", recordsList);
        })
        $A.enqueueAction(action);
    },
    selectPcsRecord: function(component, event, helper) {
        var ctarget = event.currentTarget;

        var id_str = ctarget.dataset.value;
        var recordName = ctarget.innerHTML;

        // use browser inbuilt dom html parser to avoid encoding such as &amp; for & in record name
        var parser = new DOMParser;
        var dom = parser.parseFromString('<!doctype html><body>' + recordName, 'text/html');
        recordName = dom.body.textContent;

        component.set("v.CampaignId", id_str);
        component.set("v.inputTxtPcs", recordName);
        component.set("v.showPcsHints", false);
        $('.records').hide();
    },
    showPropertyHints: function(component, event, helper) {
        component.set("v.showPropertyHints", true);
        var inputTxt = component.get("v.inputTxtProperty");
        var objName = component.get("v.objNameAttr");
        console.log('here' + objName);

        var action = component.get('c.getRecords');

        action.setParams({
            inputTxt: inputTxt,
            objName: 'Property__c'
        })

        action.setCallback(this, function(response) {
            var recordsList = response.getReturnValue();
            console.log('recordsList' + JSON.stringify(recordsList));
            component.set("v.propertyRecordsList", recordsList);
        })
        $A.enqueueAction(action);
    },
    selectPropertyRecord: function(component, event, helper) {
        var ctarget = event.currentTarget;
        var id_str = ctarget.dataset.value;
        var recordName = ctarget.innerHTML;

        // use browser inbuilt dom html parser to avoid encoding such as &amp; for & in record name
        var parser = new DOMParser;
        var dom = parser.parseFromString('<!doctype html><body>' + recordName, 'text/html');
        recordName = dom.body.textContent;

        component.set("v.PropertyId", id_str);
        component.set("v.inputTxtProperty", recordName);
        component.set("v.showPropertyHints", false);
        $('.records').hide();
    },

    MeaningfulContact: function(component, event, helper) {
        if (component.get("v.checkPath") == 'First Meeting') {
            component.set("v.FirstMeeting", 'true');
        } else if (component.get("v.checkPath") == 'Proposal') {
            component.set("v.Proposal", 'true');
            component.set("v.FirstMeeting", '');
        } else if (component.get("v.checkPath") == 'Listed') {
            component.set("v.Listed", 'true');
            component.set("v.Proposal", '');
            component.set("v.FirstMeeting", '');
        } else if (component.get("v.checkPath") == 'IN ESCROW') {
            component.set("v.InEscrow", 'true');
            component.set("v.Listed", '');
            component.set("v.Proposal", '');
            component.set("v.FirstMeeting", '');
        } else if (component.get("v.checkPath") == 'Closed') {
            component.set("v.Closed", 'true');
            component.set("v.Listed", '');
            component.set("v.InEscrow", '');
            component.set("v.Proposal", '');
            component.set("v.FirstMeeting", '');
        }
        component.set("v.MeaningfulContact", 'false');
    },
    trueMeaningfulContact: function(component, event, helper) {
        component.set("v.MeaningfulContact", 'false');
        component.set("v.FirstMeeting", 'not');
        component.set("v.Closed", 'not');
        component.set("v.Listed", 'not');
        component.set("v.InEscrow", 'not');
        component.set("v.Proposal", 'not');
    },

    FirstMeeting: function(component, event, helper) {
        if (component.get("v.checkPath") == 'Meaningful Contact') {
            component.set("v.MeaningfulContact", 'true');
        } else if (component.get("v.checkPath") == 'Proposal') {
            component.set("v.Proposal", 'true');
            component.set("v.MeaningfulContact", '');
        } else if (component.get("v.checkPath") == 'Listed') {
            component.set("v.Listed", 'true');
            component.set("v.Proposal", '');
            component.set("v.MeaningfulContact", '');
        } else if (component.get("v.checkPath") == 'IN ESCROW') {
            component.set("v.InEscrow", 'true');
            component.set("v.Listed", '');
            component.set("v.Proposal", '');
            component.set("v.MeaningfulContact", '');
        } else if (component.get("v.checkPath") == 'Closed') {
            component.set("v.Closed", 'true');
            component.set("v.InEscrow", '');
            component.set("v.Listed", '');
            component.set("v.Proposal", '');
            component.set("v.MeaningfulContact", '');
        }
        component.set("v.FirstMeeting", 'false');
    },
    trueFirstMeeting: function(component, event, helper) {
        component.set("v.MeaningfulContact", '');
        if (component.get("v.checkPath") == 'Proposal') {
            component.set("v.Proposal", 'true');
            component.set("v.Closed", 'not');
            component.set("v.Listed", 'not');
            component.set("v.InEscrow", 'not');
        } else if (component.get("v.checkPath") == 'Listed') {
            component.set("v.Listed", 'true');
            component.set("v.Closed", 'not');
            component.set("v.InEscrow", 'not');
            component.set("v.Proposal", '');
        } else if (component.get("v.checkPath") == 'IN ESCROW') {
            component.set("v.InEscrow", 'true');
            component.set("v.Closed", 'not');
            component.set("v.Listed", '');
            component.set("v.Proposal", '');
        } else if (component.get("v.checkPath") == 'Closed') {
            component.set("v.Closed", 'true');
            component.set("v.InEscrow", '');
            component.set("v.Listed", '');
            component.set("v.Proposal", '');
        } else {
            component.set("v.InEscrow", 'not');
            component.set("v.Closed", 'not');
            component.set("v.Listed", 'not');
            component.set("v.Proposal", 'not');
        }

        component.set("v.FirstMeeting", 'false');
    },
    notFirstMeeting: function(component, event, helper) {
        if (component.get("v.checkPath") == 'Meaningful Contact') {
            component.set("v.MeaningfulContact", 'true');
            component.set("v.Proposal", 'not');
            component.set("v.Listed", 'not');
            component.set("v.InEscrow", 'not');
            component.set("v.Closed", 'not');
        }
        /* else if (component.get("v.checkPath") == 'Proposal') {
                    component.set("v.Proposal", 'true');
                    component.set("v.MeaningfulContact", '');
                    component.set("v.Listed", 'not');
                    component.set("v.InEscrow", 'not');
                    component.set("v.Closed", 'not');
                } else if (component.get("v.checkPath") == 'Listed') {
                    component.set("v.Listed", 'true');
                    component.set("v.MeaningfulContact", '');
                    component.set("v.Proposal", 'not');
                    component.set("v.InEscrow", 'not');
                    component.set("v.Closed", 'not');
                } else if (component.get("v.checkPath") == 'IN ESCROW') {
                    component.set("v.InEscrow", 'true');
                } else if (component.get("v.checkPath") == 'Closed') {
                    component.set("v.Closed", 'true');
                }*/
        component.set("v.FirstMeeting", 'false');
    },

    Proposal: function(component, event, helper) {
        if (component.get("v.checkPath") == 'Meaningful Contact') {
            component.set("v.MeaningfulContact", 'true');
        } else if (component.get("v.checkPath") == 'First Meeting') {
            component.set("v.FirstMeeting", 'true');
            component.set("v.MeaningfulContact", '');
        } else if (component.get("v.checkPath") == 'Listed') {
            component.set("v.Listed", 'true');
            component.set("v.FirstMeeting", '');
            component.set("v.MeaningfulContact", '');
        } else if (component.get("v.checkPath") == 'IN ESCROW') {
            component.set("v.InEscrow", 'true');
            component.set("v.Listed", '');
            component.set("v.FirstMeeting", '');
            component.set("v.MeaningfulContact", '');
        } else if (component.get("v.checkPath") == 'Closed') {
            component.set("v.Closed", 'true');
            component.set("v.InEscrow", '');
            component.set("v.Listed", '');
            component.set("v.FirstMeeting", '');
            component.set("v.MeaningfulContact", '');
        }
        component.set("v.Proposal", 'false');
    },
    trueProposal: function(component, event, helper) {
        component.set("v.MeaningfulContact", '')
        component.set("v.FirstMeeting", '');
        if (component.get("v.checkPath") == 'Listed') {
            component.set("v.Listed", 'true');
            component.set("v.InEscrow", 'not');
            component.set("v.Closed", 'not');
        } else if (component.get("v.checkPath") == 'IN ESCROW') {
            component.set("v.InEscrow", 'true');
            component.set("v.Closed", 'not');
            component.set("v.Listed", '');
        } else if (component.get("v.checkPath") == 'Closed') {
            component.set("v.Closed", 'true');
            component.set("v.InEscrow", '');
            component.set("v.Listed", '');
        } else {
            component.set("v.InEscrow", 'not');
            component.set("v.Closed", 'not');
            component.set("v.Listed", 'not');
        }
        component.set("v.Proposal", 'false');
    },
    notProposal: function(component, event, helper) {
        if (component.get("v.checkPath") == 'Meaningful Contact') {
            component.set("v.MeaningfulContact", 'true');
            component.set("v.Listed", 'not');
            component.set("v.InEscrow", 'not');
            component.set("v.Closed", 'not');
            component.set("v.FirstMeeting", 'not')
        } else if (component.get("v.checkPath") == 'First Meeting') {
            component.set("v.FirstMeeting", 'true');
            component.set("v.MeaningfulContact", '');
            component.set("v.Listed", 'not');
            component.set("v.InEscrow", 'not');
            component.set("v.Closed", 'not');
        }
        /*else if (component.get("v.checkPath") == 'Listed') {
                   component.set("v.Listed", 'true');
               } else if (component.get("v.checkPath") == 'IN ESCROW') {
                   component.set("v.InEscrow", 'true');
               } else if (component.get("v.checkPath") == 'Closed') {
                   component.set("v.Closed", 'true');
               }*/
        component.set("v.Proposal", 'false');
    },

    Listed: function(component, event, helper) {
        if (component.get("v.checkPath") == 'Meaningful Contact') {
            component.set("v.MeaningfulContact", 'true');
        } else if (component.get("v.checkPath") == 'First Meeting') {
            component.set("v.FirstMeeting", 'true');
            component.set("v.MeaningfulContact", '');
        } else if (component.get("v.checkPath") == 'Proposal') {
            component.set("v.Proposal", 'true');
            component.set("v.FirstMeeting", '');
            component.set("v.MeaningfulContact", '');
        } else if (component.get("v.checkPath") == 'IN ESCROW') {
            component.set("v.InEscrow", 'true');
            component.set("v.Proposal", '');
            component.set("v.FirstMeeting", '');
            component.set("v.MeaningfulContact", '');
        } else if (component.get("v.checkPath") == 'Closed') {
            component.set("v.Closed", 'true');
            component.set("v.InEscrow", '');
            component.set("v.Proposal", '');
            component.set("v.FirstMeeting", '');
            component.set("v.MeaningfulContact", '');
        }
        component.set("v.Listed", 'false');
    },
    trueListed: function(component, event, helper) {
        component.set("v.MeaningfulContact", '')
        component.set("v.FirstMeeting", '');
        component.set("v.Proposal", '');
        if (component.get("v.checkPath") == 'IN ESCROW') {
            component.set("v.InEscrow", 'true');
            component.set("v.Closed", '');
        } else if (component.get("v.checkPath") == 'Closed') {
            component.set("v.Closed", 'true');
            component.set("v.InEscrow", '');
        } else {
            component.set("v.InEscrow", 'not');
            component.set("v.Closed", 'not');
        }
        component.set("v.Listed", 'false');
    },
    notListed: function(component, event, helper) {
        if (component.get("v.checkPath") == 'Meaningful Contact') {
            component.set("v.MeaningfulContact", 'true');
            component.set("v.FirstMeeting", 'not');
            component.set("v.Proposal", 'not');
            component.set("v.InEscrow", 'not');
            component.set("v.Closed", 'not');
        } else if (component.get("v.checkPath") == 'First Meeting') {
            component.set("v.FirstMeeting", 'true');
            component.set("v.MeaningfulContact", '');
            component.set("v.Proposal", 'not');
            component.set("v.InEscrow", 'not');
            component.set("v.Closed", 'not');
        } else if (component.get("v.checkPath") == 'Proposal') {
            component.set("v.Proposal", 'true');
            component.set("v.MeaningfulContact", '');
            component.set("v.FirstMeeting", '');
            component.set("v.InEscrow", 'not');
            component.set("v.Closed", 'not');
        }
        /*else if (component.get("v.checkPath") == 'IN ESCROW') {
                   component.set("v.InEscrow", 'true');
               } else if (component.get("v.checkPath") == 'Closed') {
                   component.set("v.Closed", 'true');
               }*/
        component.set("v.Listed", 'false');
    },

    InEscrow: function(component, event, helper) {
        if (component.get("v.checkPath") == 'Meaningful Contact') {
            component.set("v.MeaningfulContact", 'true');
        } else if (component.get("v.checkPath") == 'First Meeting') {
            component.set("v.FirstMeeting", 'true');
            component.set("v.MeaningfulContact", '');
        } else if (component.get("v.checkPath") == 'Proposal') {
            component.set("v.Proposal", 'true');
            component.set("v.FirstMeeting", '');
            component.set("v.MeaningfulContact", '');
        } else if (component.get("v.checkPath") == 'Listed') {
            component.set("v.Listed", 'true');
            component.set("v.Proposal", '');
            component.set("v.FirstMeeting", '');
            component.set("v.MeaningfulContact", '');
        } else if (component.get("v.checkPath") == 'Closed') {
            component.set("v.Closed", 'true');
            component.set("v.Listed", '');
            component.set("v.Proposal", '');
            component.set("v.FirstMeeting", '');
            component.set("v.MeaningfulContact", '');
        }
        component.set("v.InEscrow", 'false');
    },
    trueInEscrow: function(component, event, helper) {
        component.set("v.MeaningfulContact", '')
        component.set("v.FirstMeeting", '');
        component.set("v.Proposal", '');
        component.set("v.Listed", '');
        if (component.get("v.checkPath") == 'Closed') {
            component.set("v.Closed", 'true');
        } else {
            component.set("v.Closed", 'not');
        }
        component.set("v.InEscrow", 'false');
    },
    notInEscrow: function(component, event, helper) {
        if (component.get("v.checkPath") == 'Meaningful Contact') {
            component.set("v.MeaningfulContact", 'true');
            component.set("v.FirstMeeting", 'not');
            component.set("v.Proposal", 'not');
            component.set("v.Listed", 'not');
            component.set("v.Closed", 'not');
        } else if (component.get("v.checkPath") == 'First Meeting') {
            component.set("v.MeaningfulContact", '');
            component.set("v.Proposal", 'not');
            component.set("v.Listed", 'not');
            component.set("v.Closed", 'not');
            component.set("v.FirstMeeting", 'true');
        } else if (component.get("v.checkPath") == 'Proposal') {
            component.set("v.Proposal", 'true');
            component.set("v.MeaningfulContact", '');
            component.set("v.FirstMeeting", '');
            component.set("v.Listed", 'not');
            component.set("v.Closed", 'not');
        } else if (component.get("v.checkPath") == 'Listed') {
            component.set("v.Listed", 'true');
            component.set("v.MeaningfulContact", '');
            component.set("v.FirstMeeting", '');
            component.set("v.Proposal", '');
            component.set("v.Closed", 'not');
        } else if (component.get("v.checkPath") == 'Closed') {
            component.set("v.Closed", 'true');
            component.set("v.MeaningfulContact", '');
            component.set("v.FirstMeeting", '');
            component.set("v.Proposal", '');
            component.set("v.Listed", '');
        }
        component.set("v.InEscrow", 'false');
    },

    Closed: function(component, event, helper) {
        if (component.get("v.checkPath") == 'Meaningful Contact') {
            component.set("v.MeaningfulContact", 'true');
        } else if (component.get("v.checkPath") == 'Proposal') {
            component.set("v.Proposal", 'true');
            component.set("v.MeaningfulContact", '');
            component.set("v.FirstMeeting", '');
        } else if (component.get("v.checkPath") == 'Listed') {
            component.set("v.Listed", 'true');
            component.set("v.Proposal", '');
            component.set("v.MeaningfulContact", '');
            component.set("v.FirstMeeting", '');
        } else if (component.get("v.checkPath") == 'IN ESCROW') {
            component.set("v.InEscrow", 'true');
            component.set("v.Listed", '');
            component.set("v.Proposal", '');
            component.set("v.MeaningfulContact", '');
            component.set("v.FirstMeeting", '');
        } else if (component.get("v.checkPath") == 'First Meeting') {
            component.set("v.FirstMeeting", 'true');
            component.set("v.MeaningfulContact", '');
        }
        component.set("v.Closed", 'false');
    },
    trueClosed: function(component, event, helper) {
        component.set("v.MeaningfulContact", '');
        component.set("v.Proposal", '');
        component.set("v.Listed", '');
        component.set("v.InEscrow", '');
        component.set("v.FirstMeeting", '');

        component.set("v.Closed", 'false');
    },
    notClosed: function(component, event, helper) {
        if (component.get("v.checkPath") == 'Meaningful Contact') {
            component.set("v.MeaningfulContact", 'true');
            component.set("v.FirstMeeting", 'not');
            component.set("v.Proposal", 'not');
            component.set("v.Listed", 'not');
            component.set("v.InEscrow", 'not');
        } else if (component.get("v.checkPath") == 'Proposal') {
            component.set("v.Proposal", 'true');
            component.set("v.MeaningfulContact", '');
            component.set("v.FirstMeeting", '');
            component.set("v.Listed", 'not');
            component.set("v.InEscrow", 'not');
        } else if (component.get("v.checkPath") == 'Listed') {
            component.set("v.Listed", 'true');
            component.set("v.MeaningfulContact", '');
            component.set("v.FirstMeeting", '');
            component.set("v.Proposal", '');
            component.set("v.InEscrow", 'not');
        } else if (component.get("v.checkPath") == 'IN ESCROW') {
            component.set("v.InEscrow", 'true');
            component.set("v.MeaningfulContact", '');
            component.set("v.FirstMeeting", '');
            component.set("v.Proposal", '');
            component.set("v.Listed", '');
        } else if (component.get("v.checkPath") == 'First Meeting') {
            component.set("v.FirstMeeting", 'true');
            component.set("v.MeaningfulContact", '');
            component.set("v.Proposal", 'not');
            component.set("v.Listed", 'not');
            component.set("v.InEscrow", 'not');
        }
        component.set("v.Closed", 'false');
    },

    handlePathClick: function(component, event, helper) {
        if (component.get("v.MeaningfulContact") == 'false') {
            component.set("v.StageName", 'Meaningful Contact');
        } else if (component.get("v.FirstMeeting") == 'false') {
            component.set("v.StageName", 'First Meeting');
        } else if (component.get("v.Proposal") == 'false') {
            component.set("v.StageName", 'Proposal');
        } else if (component.get("v.Listed") == 'false') {
            component.set("v.StageName", 'Listed');
        } else if (component.get("v.InEscrow") == 'false') {
            component.set("v.StageName", 'IN ESCROW');
        } else if (component.get("v.Closed") == 'false') {
            component.set("v.StageName", 'Closed');
        } else {
            component.set("v.StageName", component.get('v.checkPath'));
        }
        component.set('v.checkPath', component.get("v.StageName"));
        helper.updateStageName(component);
    },



    /*viewRelatedList: function(component, event, helper) {

        var navEvt = $A.get("e.force:navigateToRelatedList");
        navEvt.setParams({
            "relatedListId": component.get("v.childRelName"),
            "parentRecordId": component.get("v.recordId")
        });
        navEvt.fire();
    },

    viewRecord: function(component, event, helper) {

        var navEvt = $A.get("e.force:navigateToSObject");
        var recId = event.getSource().get("v.value")
        navEvt.setParams({
            "recordId": recId
        });
        navEvt.fire();

    }*/

})