({
    getCheckFirstMeeting: function(component, recId, event, helper, tar) {
        
        var data = event.dataTransfer.getData("text");   
        component.set("v.dataa", data);     
        var action = component.get("c.firstMeetingCreated");
        action.setParams({
            "recId": recId
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result;
                result = response.getReturnValue();
                if(result){
                    data = component.get("v.dataa");                    
                    tar.appendChild(document.getElementById(data));
                    helper.updatePickVal(component, data, component.get("v.kanbanPicklistField"), tar.getAttribute('data-Pick-Val'));
                }  
                else{
                    var action = component.get("c.checkDatePassed");
                    action.setParams({
                        "recId": recId
                    });
                    action.setCallback(this, function(response) {
                        var state = response.getState();
                        if (state === "SUCCESS") {
                            var result;
                            result = response.getReturnValue();
                            if(result){
                                component.set("v.tar", tar);
                                component.set("v.dataa", data);
                                component.set("v.datePassedModalOpen", true);
                                
                            }  
                            else{
                                component.set("v.tar", tar);
                                component.set("v.dataa", data);
                                component.set("v.isModalOpen", true);
                            }
                        }
                    });
                    $A.enqueueAction(action);
                    
                }
            }
        });
        $A.enqueueAction(action);
        
    },
    getOppPipelineProperty: function(component,event,oppId) {
        // var data = event.dataTransfer.getData("text");
        // component.set("v.dataa", data);
        var action = component.get("c.getOppPipelineProperty");
        action.setParams({
            "oppId": oppId
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result;
                result = response.getReturnValue();
                if(result){
                    //data = component.get("v.dataa");
                    //tar.appendChild(document.getElementById(data));
                    //helper.updatePickVal(component, data, component.get("v.kanbanPicklistField"), tar.getAttribute('data-Pick-Val'));
                
                    console.log('oppRelatedPipelineProperties>>>>>>>', result);
                    console.log('oppRelatedPipelinePropertiesPPNet_Fee__c>>>>>>>', result[0].Net_Fee__c);
                    component.set("v.oppRelatedPipelineProperties", result);
                }  
                else{
                    return null;
                }
            }
        });
        $A.enqueueAction(action);
        
    },
    getCheckDatePassed: function(component, recId, event, helper, tar) {
        var data = event.dataTransfer.getData("text");
        component.set("v.dataa", data);
        var action = component.get("c.checkDatePassed");
        action.setParams({
            "recId": recId
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result;
                result = response.getReturnValue();
                if(result){
                    //data = component.get("v.dataa");
                    //tar.appendChild(document.getElementById(data));
                    //helper.updatePickVal(component, data, component.get("v.kanbanPicklistField"), tar.getAttribute('data-Pick-Val'));
                
                    component.set("v.tar", tar);
                    component.set("v.dataa", data);
                    component.set("v.datePassedModalOpen", true);
                    
                }  
                else{
                    data = component.get("v.dataa");
                    tar.appendChild(document.getElementById(data));
                    helper.updatePickVal(component, data, component.get("v.kanbanPicklistField"), tar.getAttribute('data-Pick-Val'));
                }
            }
        });
        $A.enqueueAction(action);
        
    },
    updatePickVal: function(component, recId, pField, pVal) {
        //Id recId, String kanbanField, String kanbanNewValue
        var action = component.get("c.getUpdateStage");
        action.setParams({
            "recId": recId,
            "kanbanField": pField,
            "kanbanNewValue": pVal
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                this.updatekanban(component);
                component.set('v.recordId', recId);
                if (pVal == 'First Meeting' && component.get("v.perviousStatus") != 'First Meeting') {
                    component.set('v.isReschedule', false);
                    component.set('v.showPipeline', true);
                    
                } else if ((pVal == 'Market Analysis') && component.get('v.perviousStatus') != 'Market Analysis' ) {
                    component.set('v.isReschedule', false);
                    component.set('v.showPipeline', true);
                    
                }
                console.log(response.getReturnValue());
                document.getElementById(recId).style.backgroundColor = "#04844b";
                setTimeout(function() {
                    document.getElementById(recId).style.backgroundColor = "";
                    component.set("v.isModalOpen", false);
                }, 300);
            }
        });
        $A.enqueueAction(action);

    },
    updatekanban: function(component) {
        var action = component.get("c.getKanbanWrap");
        action.setParams({
            "objName": component.get("v.objName"),
            "objFields": component.get("v.objFields"),
            "kanbanField": component.get("v.kanbanPicklistField")
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var stageAmount = response.getReturnValue();
                stageAmount.pickVals = stageAmount.pickVals.map(function (e) {
                    var s = {};
                    s.val = e;
                    s.amount = stageAmount.OppStageMap[e];
                    if(e == 'Meaningful Discussion'){
                        s.class = 'slds-path__item slds-is-current-yellow slds-is-active-yellow';
                    }
                    else if(e == 'First Meeting'){
                        s.class = 'slds-path__item slds-is-current-blue slds-is-active-blue'; 
                    }
                    else if(e == 'Market Analysis'){
                        s.class = 'slds-path__item slds-is-current-orange slds-is-active-orange';
                    }
                    return s;
                    
                })
                var custs = [];
                var conts = stageAmount.cvMap;
                for(var key in conts){
                    custs.push({value:conts[key], key:key});
                }
                component.set("v.customers", custs);
                var meet = [];
                var meets = stageAmount.meMap;
                for(var key in meets){
                    meet.push({value:meets[key], key:key});
                }
                component.set("v.meetings", meet);
                var lastC = [];
                var lastCs = stageAmount.osMap;
                for(var key in lastCs){
                    lastC.push({value:lastCs[key], key:key});
                }

                component.set("v.lastContactDate", lastC);
                component.set("v.kanbanData", stageAmount);
            }
        });
        $A.enqueueAction(action);
    },
    expandTable: function (component,isRight) {
        if (isRight == true) {
            component.set("v.iconStyle", "width: 22%");
            var cmpTarget = component.find('tableDiv');
            $A.util.addClass(cmpTarget, 'slds-size_7-of-12');
            var cmpTarget = component.find('tableDiv');
            $A.util.removeClass(cmpTarget, 'slds-size_12-of-12');
            
        } else {
            component.set("v.iconStyle", "width: 13%");
            var cmpTarget = component.find('tableDiv');
            $A.util.addClass(cmpTarget, 'slds-size_12-of-12');
            var cmpTarget = component.find('tableDiv');
            $A.util.removeClass(cmpTarget, 'slds-size_7-of-12');
        }

    },
    unexpandTable: function (component) {
        component.set("v.iconStyle", "width: 13%");
        var cmpTarget = component.find('tableDiv');
            $A.util.addClass(cmpTarget, 'slds-size_12-of-12');
            var cmpTarget = component.find('tableDiv');
            $A.util.removeClass(cmpTarget, 'slds-size_7-of-12');
    },
    showHideFilter: function (component, event, helper) {
        if (component.get('v.isFIlterShow')) {
            helper.unexpandTable(component);
        } else {
            helper.expandTable(component,false);
        }
        component.set('v.isFIlterShow', !component.get('v.isFIlterShow'))
        var cmpTarget = component.find('openSideBar');
        $A.util.addClass(cmpTarget, 'slds-hide');
    },
    openSideBar: function (component, event, helper,propId,ownerId,pname,stagename,oppId,pipelinePropertyId){
        component.set('v.selectedpropertyid', propId);
        helper.expandTable(component,true);
       
            var cmpTarget = component.find('openSideBar');
            $A.util.removeClass(cmpTarget, 'slds-hide');
        setTimeout(
            function() {
                component.find('childownerdetaillwc').handleAction(
                        propId,
                        ownerId,
                        pname,
                        true,
                        '',
                        '',
                        stagename,
                        oppId,
                        pipelinePropertyId
                        );
                component.find('childlwc').zoomToPin(propId);
            }.bind(this),
            1000
        );
    
        
    },
    getPipeLineData: function(component){
        var action = component.get("c.getKanbanWrap");
        action.setParams({
            "objName": component.get("v.objName"),
            "objFields": component.get("v.objFields"),
            "kanbanField": component.get("v.kanbanPicklistField")
        });

        action.setCallback(this, function (response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                console.log(response, ' response value ???');
                var stageAmount = response.getReturnValue();
                stageAmount.pickVals = stageAmount.pickVals.map(function (e) {
                    var s = {};
                    s.val = e;
                    s.amount = stageAmount.OppStageMap[e];
                    if(e == 'Meaningful Discussion'){
                        s.class = 'slds-path__item slds-is-current-yellow slds-is-active-yellow';
                    }
                    else if(e == 'First Meeting'){
                        s.class = 'slds-path__item slds-is-current-blue slds-is-active-blue'; 
                    }
                    else if(e == 'Market Analysis'){
                        s.class = 'slds-path__item slds-is-current-orange slds-is-active-orange';
                    }
                    return s;
                    
                })
                var custs = [];
                var conts = stageAmount.cvMap;
                for(var key in conts){
                    custs.push({value:conts[key], key:key});
                }
                var meet = [];
                var meets = stageAmount.meMap;
                for(var key in meets){
                    if(meets[key][0].MeetingStatus != '2'){
                        if(meets[key][0].MeetingStatus == 'Completed'){
                            meets[key][0].class = 'slds-is-blue';
                        }
                        else if(meets[key][0].MeetingStatus == 'Date Passed - Need to Complete'){
                            meets[key][0].class = 'slds-is-red';
                        }
                    }
                    else{
                        if(meets[key][0].MeetingStanding == 'Confirmed'){
                            meets[key][0].class = 'slds-is-green';
                        }
                        else{
                            meets[key][0].class = 'slds-is-yellow';
                        }
                    }
                    console.log('meetsMap>>>>>>',meets[key]);
                    meet.push({value:meets[key], key:key});
                }
                var lastC = [];
                var lastCs = stageAmount.osMap;
                for(var key in lastCs){
                    lastC.push({value:lastCs[key], key:key});
                }

                console.log('stageAmount>>>>>>',stageAmount);
                console.log('meet>>>>>>',meet);
                component.set("v.lastContactDate", lastC);
                component.set("v.meetings", meet);
                component.set("v.customers", custs);
                var check = false;
                for(var k = 0 ; k < stageAmount.OwnermapList.length; k++)
                {
                    check = false;
                    if(stageAmount.OwnermapList[k].record.StageName != 'Meaningful Discussion'){
                        for(var i = 0; i < meet.length; i++){
                            if(meet[i].key == stageAmount.OwnermapList[k].record.oppId ){
                                check = true; 
                            }
                        }
                    }
                    if(!check){
                        if(stageAmount.OwnermapList[k].record.StageName != 'Meaningful Discussion'){
                            stageAmount.OwnermapList.splice(k, 1);
                            k = k-1;
                        }
                        
                    }
                }
                component.set('v.showMap', true);
                component.set('v.showBucketBar', true);
                
                setTimeout(
                    function() { 
                        component.find('childlwc').forEach(element => {
                            element.showMap(stageAmount.OwnermapList);
                        });
                    }.bind(this),
                    1000
                );
                
                component.set("v.kanbanData", stageAmount);
                component.set("v.HideSpinner", false);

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
    handleUpdateproposal: function(component,recordId) {
        console.log('update Market Analysis record id: ' + recordId);
        component.set('v.recordId', recordId);
        component.set('v.isReschedule', false);
        component.set('v.showPipeline', true);
      }
})