({
    doInit: function (component, event, helper) {
        component.set("v.HideSpinner", true);
        helper.getPipeLineData(component);
    },
    handleCancelMeeting: function (component, event, helper) {
        if(event.getParam('payload') == 'RESCHEDULE'){
            var action = component.get("c.getDataforCalendar");
            action.setParams({
                "recordOPPId": component.get("v.recordOPPId")
            });
            action.setCallback(this, function (response) {
                var state = response.getState();
                if (state === "SUCCESS") {
                    var result = response.getReturnValue();
                    if (result != null && result != '') {
                        component.set('v.isReschedule', true);
                        component.set('v.recordId', component.get("v.recordOPPId"));
                        component.set('v.showReschdule', true);
                        if(result.Account.Name){
                            const nameArray = result.Account.Name.split(" ");
                            component.set('v.oownerFirstName',nameArray[0]);
                            component.set('v.oownerLastName',nameArray[1]);
                            
                        }
                        if(result.StageName){
                            component.set('v.pipelineStage',result.StageName);
                        }
                        component.set('v.fromDragAndDrop', true);
                    }
                }
            });
            $A.enqueueAction(action);
            
        }
        else if(event.getParam('payload') == 'closeDeleteModal'){
            component.set("v.deleteModal", false);
            component.set("v.deleteModall", false);
            component.set("v.deleteModalll", false);
        } 
        else if(event.getParam('payload').includes("Update Propsal from LWC")){
            var recordId = event.getParam('payload').split(' ')[0];
            component.set("v.updateProposal", true);
            helper.handleUpdateproposal(component,recordId);
        }
        else if(event.getParam('payload').includes("Update Pipeline Data.")){
            helper.getPipeLineData(component);
        }
        else{
            component.set("v.HideSpinner", true);
            helper.showToast("Success!", "Meeting has been canceled successfully", "success");
            component.set('v.showSide', false);
            component.set('v.deleteModal', false);
            component.set("v.showMeetingOutcome", false);
            component.set('v.disabled',true);
            component.set('v.disabledMA', true);
            component.set("v.disabled", false);
            component.set("v.Meeting_Note__c", '');
            component.set("v.Attendance__c", '');
            component.set("v.Meeting_Probability__c",'');
            component.set("v.meetingStatus", '');
            component.set("v.deleteModal", false);
            component.set("v.deleteModall", false);
            component.set("v.deleteModalll", false);
            helper.unexpandTable(component);
            var cmpTarget = component.find('openSideBar');
            $A.util.addClass(cmpTarget, 'slds-hide');
            helper.getPipeLineData(component);
        }
        
    },
    handleChangeStatus: function (component, event, helper) {
        var result = event.getParam('payload');
        var status;
        var meetingId;
        if(result != ''){
            component.set("v.updateProposal", true);
            meetingId = result.split(" ")[0];
            status = result.split(" ")[1];
            component.set("v.recordOPPId",result.split(" ")[2]); 
            component.set("v.meetingStatus1",result.split(" ")[3]);  
            component.set("v.meetingStatus",result.split(" ")[4]);  
            component.set("v.isProposal",result.split(" ")[5]);
            component.set("v.meetingId", meetingId); 
            if(component.get("v.isProposal") == 'true'){
                component.set("v.showMarketOutcome", true);   
            }
            else{
                component.set("v.showMeetingOutcome", true);   
            }
            
        }
        component.set("v.HideSpinner", true);
         helper.getPipeLineData(component);
    },
    doneRendering: function (component, event, helper) {
        
        if (document.getElementsByClassName("slds-path__navv").length > 0) {
            var result = [];
            var numOfStages;
            result = component.get("v.kanbanData");
            if (result != null) {
                numOfStages = result.pickVals.length;

                var lengthOfPath = document.getElementsByClassName("slds-path__navv")[0].offsetWidth;
                lengthOfPath = lengthOfPath / numOfStages;
                lengthOfPath = Math.floor(lengthOfPath - 1.5);

                if (document.getElementsByClassName("stageContainer").length > 0) {
                    for (var i = 0; i < numOfStages; i++) {
                        document.getElementsByClassName("stageContainer")[i].style.width = lengthOfPath.toString() + 'px';
                    }
                }
            }

        }

    },
    showRelatedProperties: function (component, event, helper) {
        component.set("v.isShowRelatedPipelineProperties", true);
        console.log('inDragandDropController>>>>');
        var oppId = event.target.dataset.id;
        helper.getOppPipelineProperty(component, event, oppId);
        
    },
    doView: function (component, event, helper) {
        component.set("v.deleteModal", false);
        component.set('v.showSide', true);
        component.set("v.recordOPPId",event.target.dataset.id); 
        component.set('v.isFIlterShow',true);
        component.set('v.oppId',event.target.getAttribute("data-id"));
        component.set('v.propId',event.target.getAttribute("data-propid"));
        component.set('v.ownerId',event.target.getAttribute("data-ownerId"));
        component.set('v.stagename',event.target.getAttribute("data-stagename"));
        component.set('v.pipelinePropertyId',event.target.getAttribute("data-pipelinePropertyId"));
        helper.openSideBar(component, event, helper,component.get('v.propId'),component.get('v.ownerId'),component.get('v.pname'),component.get('v.stagename'),component.get('v.oppId'),component.get('v.pipelinePropertyId'));
        
    },

    showHideFilter: function (component, event, helper) {
        if (component.get('v.isFIlterShow')) {
            helper.unexpandTable(component);
            console.log('showHideFilter>>>>>>',component.get('v.isFIlterShow') );
        } else {
            helper.expandTable(component,false);
            console.log('showHideFilter2>>>>>>',component.get('v.isFIlterShow') );
        }
        component.set('v.isFIlterShow', false);
        var cmpTarget = component.find('openSideBar');
        $A.util.addClass(cmpTarget, 'slds-hide');
    },
    
    handleOpenSidePanel: function (component, event, helper) {
        component.set("v.deleteModal", false);
        component.set("v.showMeetingOutcome", false);
        component.set('v.disabled', true);
        component.set('v.disabledMA', true);
        component.set("v.disabled", false);
        component.set("v.Meeting_Note__c", '');
        component.set("v.Attendance__c", '');
        component.set("v.Meeting_Probability__c",'');
        component.set("v.meetingStatus", '');
        component.set("v.deleteModal", false);
        component.set("v.deleteModall", false);
        component.set("v.deleteModalll", false);
        component.set('v.showSide', true);
        console.log('event.detail in dragDrop',event.getParam('filters'));
        var mapdetail = event.getParam('filters');
        var propId = '';
        var ownerId = '';
        var pname = '';
        var pStage = '';
        mapdetail.forEach((ele, ind) => {
            propId = ele.proId;
            ownerId = ele.oId;
            pname = ele.pName;
            pStage = ele.pStage;
        });
        helper.openSideBar(component, event, helper,propId,ownerId,pname,pStage);
    },
    allowDrop: function (component, event, helper) {
        event.preventDefault();
    },

    drag: function (component, event, helper) {
        var tar = event.target;
        component.set('v.perviousStatus',tar.getAttribute('data-Pick-Val'));
        event.dataTransfer.setData("text", event.target.id);
    },

    drop: function (component, event, helper) {
        event.preventDefault();
        component.set("v.oppRecordId", event.dataTransfer.getData("text"));
        var data = event.dataTransfer.getData("text");
        var tar = event.target;
        component.set('v.stagename',tar.getAttribute('data-Pick-Val') );
        while (tar.tagName != 'ul' && tar.tagName != 'UL')
            tar = tar.parentElement;
            component.set('v.modalName',tar.getAttribute('data-Pick-Val'));
        if (tar.getAttribute('data-Pick-Val') != 'Meaningful Discussion' /*&& tar.getAttribute('data-Pick-Val') != 'First Meeting'*/) {
            if(tar.getAttribute('data-Pick-Val') != 'First Meeting'){
                if(component.get('v.perviousStatus') != 'Market Analysis')
                helper.getCheckFirstMeeting(component, data, event, helper, tar);
            }
            else{
                if(component.get('v.perviousStatus') == 'Market Analysis'){
                    var  meetingStatus;
                    component.get("v.meetings").forEach((ele) => {
                        var a = ele.key;
                        if(a == data ){
                            meetingStatus = ele.value[0].MeetingStatus
                        }
                    });
                    if(meetingStatus != 'Completed'){
                        component.set("v.deleteModal", true);
                        component.set("v.deleteModalll", true);
                        component.set("v.deleteModall", false);
                        setTimeout(
                            function() {
                                component.find('childfirstMeetingDetaillwcc').handleAction(
                                        data,'CANCEL'
                                        );
                            }.bind(this),
                            1000
                        );
                    }
                    else{
                        helper.showToast("Error!", "You can not cancel Completed First Meeting", "error");
                    }
                }
                else if(component.get('v.perviousStatus') != 'First Meeting'){
                    helper.getCheckDatePassed(component, data, event, helper, tar);
                }
                else{
                    var data = event.dataTransfer.getData("text");
                    tar.appendChild(document.getElementById(data));
                    helper.updatePickVal(component, data, component.get("v.kanbanPicklistField"), tar.getAttribute('data-Pick-Val'));
                
                }
            }

        } else if(component.get('v.perviousStatus') != 'Meaningful Discussion'){
            var  meetingStatus;
            component.get("v.meetings").forEach((ele) => {
                var a = ele.key;
                if(a == data ){
                    meetingStatus = ele.value[0].MeetingStatus
                }
            });
            if(meetingStatus != 'Completed'){
                component.set("v.deleteModal", true);
                component.set("v.deleteModall", true);
                component.set("v.deleteModalll", false);
                setTimeout(
                    function() {
                        component.find('childfirstMeetingDetaillwc').handleAction(
                                data,'CANCEL'
                                );
                    }.bind(this),
                    1000
                );
            }
            else{
                helper.showToast("Error!", "You can not cancel Completed First Meeting", "error");
            }
        }

    },
    openPopup: function (component, event, helper) {
        console.log("You clicked me...........");
    },

    closeModel: function (component, event, helper) {
        component.set("v.isModalOpen", false);
        component.set("v.datePassedModalOpen", false);
        
        
    },
    revertPipeline : function (component, event, helper) {
        component.set("v.showMeetingOutcome", false);
        component.set('v.disabled', true);
        component.set('v.disabledMA', true);
        component.set("v.Meeting_Note__c", '');
        component.set("v.Attendance__c", '');
        component.set("v.Meeting_Probability__c",'');
        component.set("v.meetingStatus", '');
        component.set("v.deleteModal", false);
        component.set("v.HideSpinner", true);
        var ind = event.currentTarget.dataset.ind;
        
        var action = component.get("c.revertMeeting");
        action.setParams({
            "recId": ind 
        });
        action.setCallback(this, function (response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                helper.showToast("Success!", "Property is removed from pipeline", "success");
                helper.getPipeLineData(component);
            }
        });
        $A.enqueueAction(action);
        
    },
    handleImgClick: function (component, event, helper) {
        var index = event.target.getAttribute("data-inde");
        var meeting = component.get("v.meetings");
        meeting[index].value[0].remainingTagShow = true;
        meeting = [...meeting];
        component.set("v.meetings",meeting);
    },
    closeModal: function (component, event, helper) {
        component.set("v.showNewAgent", false);
        var index = event.target.getAttribute("data-inde");
        var meeting = component.get("v.meetings");
        meeting[index].value[0].remainingTagShow = false;
        meeting = [...meeting];
        component.set("v.meetings",meeting);
        component.set("v.coAgent", []);
    },
    handleAddMoreAgent: function (component, event, helper) {
        component.set("v.showNewAgent", true);
        var ind = event.target.getAttribute("data-inde");
        component.set("v.indexofCoAgent", ind);
        var meeting = component.get("v.meetings");
        var coAgent = component.get("v.coAgent");
        coAgent.push({ meetingEventId: meeting[ind].value[0].Id, coAgent: '' });
        component.set("v.coAgent", coAgent);
    },
    handleCancel: function (component, event, helper) {
        component.set("v.showNewAgent", false);
        component.set("v.coAgent", []);
    },
    handleChange: function(component, event, helper) {
        var coAgent = component.get("v.coAgent");
        var ind = event.getSource().get('v.id');
        coAgent[ind].coAgent = event.getSource().get('v.value');
        component.set("v.coAgent", coAgent);
    },
    agentSaved: function (component, event, helper) {
        var coAgent = component.get("v.coAgent");
        var check = true;
        coAgent.forEach(function(ele) {
            if(ele.coAgent == null || ele.coAgent == ''){
                check = false;
            }

        });
        if(check){
            component.set("v.showNewAgent", false);
            var meeting = component.get("v.meetings");
            var action = component.get("c.saveCoAgent");
            action.setParams({
                "meetingId": meeting[component.get("v.indexofCoAgent")].value[0].Id,
                coAgent:  JSON.stringify(component.get("v.coAgent"))
            });
            action.setCallback(this, function(response) {
                var state = response.getState();
                if (state === "SUCCESS") {
                    var result = response.getReturnValue();
                    if (result != null && result != '') {
                        meeting[component.get("v.indexofCoAgent")].value[0].coAgent = result.Co_Agents__r;
                        meeting = [...meeting];
                        component.set("v.meetings",meeting);
                    }
                    component.set("v.coAgent", []);
                }
            });
            $A.enqueueAction(action);
        }
        else{
            helper.showToast("Error!", "Co-Agent is required", "Error");
        }
        
    },
    
    AddPipelinePropertyClick: function(component, event, helper) {
        var coAgent = component.get("v.coAgent");
        var meeting = component.get("v.meetings");
        coAgent.push({ meetingEventId: meeting[component.get("v.indexofCoAgent")].value[0].Id, coAgent: '' });
        component.set("v.coAgent", coAgent);

    },
    removePipelinePropertyClick: function(component, event, helper) {
        var ind = parseInt(event.target.dataset.ind);
        var coAgent = component.get("v.coAgent");
        var index = 0;
        coAgent.indexOf(ind);
        coAgent.forEach(function(ele) {
            if (index == ind) {
               coAgent.splice(index, 1);
            }
            index++;
        });
        component.set("v.coAgent", coAgent);
    },
    handleChange: function(component, event, helper) {
        var coAgent = component.get("v.coAgent");
        var ind = event.getSource().get('v.id');
        coAgent[ind].coAgent = event.getSource().get('v.value');
        component.set("v.coAgent", coAgent);
    },
    openSubStage: function (component, event, helper) {
        var ind = event.target.dataset.ind;
        component.set('v.recordId', ind);
        component.set('v.showSubStage', true);
    },
    subStageChange: function (component, event, helper) { },

    closePopup: function (component, event, helper) {
        component.set('v.showSubStage', false);
    },
    handleEvent : function(component, event, helper) {
        var name =event.getParam("message");// getting the value of event attribute
        if(name == 'Meeting Event Fired'){
            component.set('v.isReschedule', false);
            component.set('v.showReschdule', false);
            component.set('v.isFIlterShow',true);
            helper.showToast("Success!", "Your Meeting has been Reschedule Successfully", "Success");
            component.set('v.showSide', true);
            helper.openSideBar(component, event, helper,component.get('v.propId'),component.get('v.ownerId'),component.get('v.pname'),component.get('v.stagename'),component.get('v.oppId'),component.get('v.pipelinePropertyId'));
        }
        else{
            var oppId;
            if(name != null && name != ''){
                oppId = name.split(',')[1];
            }
            component.set('v.isFIlterShow',true);
            component.set('v.showPipeline', false);
            helper.showToast("Success!", "Your Meeting has been Scheduled Successfully", "Success");
            component.set('v.showSide', true);
            helper.openSideBar(component, event, helper,component.get('v.propId'),component.get('v.ownerId'),component.get('v.pname'),component.get('v.stagename'),oppId,component.get('v.pipelinePropertyId'));
        }
        helper.getPipeLineData(component);
    },
    closePipeline: function (component, event, helper) {
        component.set('v.showPipeline', false);
        if(component.get("v.updateProposal") == false){
            helper.updatePickVal(component, component.get("v.oppRecordId"), component.get("v.kanbanPicklistField"),component.get('v.perviousStatus'));
            helper.getPipeLineData(component);
        }
    },
    onSkip: function (component, event, helper) {
        var tar = component.get("v.tar");
        var data = component.get("v.dataa");
        tar.appendChild(document.getElementById(data));
        document.getElementById(data).style.backgroundColor = "#ffb75d";
        helper.updatePickVal(component, data, component.get("v.kanbanPicklistField"), tar.getAttribute('data-Pick-Val'));
    },
    closeMeetingOutcome: function (component, event, helper) {
        component.set("v.showMeetingOutcome", false);
        component.set('v.disabled', true);
        component.set('v.disabledMA', true);
        component.set("v.Meeting_Note__c", '');
        component.set("v.Attendance__c", '');
        component.set("v.Meeting_Probability__c",'');
        component.set("v.meetingStatus", '');
        component.set("v.deleteModal", false);
        component.set('v.meetingComplete', false);
        helper.getPipeLineData(component);
    },
    closeMarketOutcome: function (component, event, helper) {
        component.set("v.showMarketOutcome", false);
        component.set('v.disabled', true);
        component.set('v.disabledMA', true);
        component.set("v.Meeting_Note__c", '');
        component.set("v.Attendance__c", '');
        component.set("v.Meeting_Probability__c",'');
        component.set("v.meetingStatus", '');
        component.set("v.deleteModal", false);
        component.set('v.meetingComplete', false);
        helper.getPipeLineData(component);
    },
    closeReschdule: function (component, event, helper) {
        component.set("v.showReschdule", false);
        helper.getPipeLineData(component);
    },
    handleChangeMeetingStatus: function (cmp, event) {
        var selectedOptionValue = event.getParam("value");
        //cmp.set('v.meetingStatus', selectedOptionValue);
        if(selectedOptionValue == '4'){
            cmp.set('v.meetingComplete', true);
            cmp.set('v.disabled', true);
            cmp.set('v.meetingStatus1', selectedOptionValue);
            cmp.set('v.disabledMA', false);
            
        }
        else{
            cmp.set('v.meetingComplete', false);
            cmp.set('v.disabled', false);
            cmp.set('v.disabledMA', true);
            cmp.set('v.meetingStatus1', selectedOptionValue);
        }
        
    },
    meetingProbabilityChange: function(component, event, helper) {
        component.set('v.meetingProbability', component.find('meetingprobability').get('v.value'));
    },
    meetingAttendanceChange: function(component, event, helper) {
        component.set('v.meetingAttendance', component.find('meetingAttendance').get('v.value'));
    },
    meetingNoteChange: function(component, event, helper) {
        component.set('v.meetingNotes', component.find('meetingNote').get('v.value'));
    },
    rescheduleFM: function(component, event, helper) {
        component.set("v.rescheduleFM", true);
        component.set("v.backToMD", false);
        /*component.set("v.deleteModal", true);
        component.set("v.deleteModall", false);
            setTimeout(
                function() {
                    component.find('childfirstMeetingDetaillwc').handleAction(
                        component.get("v.recordOPPId"),'RESCHEDULE'
                            );
                }.bind(this),
                200
            );*/
    },
    moveToPM: function(component, event, helper) {
        component.set("v.moveToPM", true);
    },
    moveToMC: function(component, event, helper) {
        component.set("v.moveToMC", true);
    },
    updateMA: function(component, event, helper) {
        component.set("v.updateMA", true);
    },
    backToMD: function(component, event, helper) { 
        
        component.set("v.backToMD", true);
        /*component.set("v.deleteModal", true);
        component.set("v.deleteModall", false);
            setTimeout(
                function() {
                    component.find('childfirstMeetingDetaillwc').handleAction(
                        component.get("v.recordOPPId"),'CANCEL'
                            );
                }.bind(this),
                200
            );*/

    },
    onRecordSubmit: function(component, event, helper) {
        var isRequired = true;
        event.preventDefault(); // stop form submission
        var eventFields = event.getParam("fields");
        if(eventFields["Meeting_Status__c"] == undefined || eventFields["Meeting_Status__c"] == null || eventFields["Meeting_Status__c"] == ''){
            helper.showToast("Error!", "Meeting Status is required", "error");
            isRequired = false;
        }
        else if(eventFields["Meeting_Note__c"] == undefined || eventFields["Meeting_Note__c"] == null || eventFields["Meeting_Note__c"] == ''){
            helper.showToast("Error!", "Meeting Note is required", "error");
            isRequired = false;
        }
        if(component.get("v.meetingComplete")){
            if(eventFields["Meeting_Probability__c"] == undefined || eventFields["Meeting_Probability__c"] == null || eventFields["Meeting_Probability__c"] == ''){
                helper.showToast("Error!", "Meeting Probability is required", "error");
                isRequired = false;
            }
            if(eventFields["Director__c"] == undefined || eventFields["Director__c"] == null || eventFields["Director__c"] == ''){
                helper.showToast("Error!", "Director is required", "error");
                isRequired = false;
            }
            if(eventFields["Attendance__c"] == undefined || eventFields["Attendance__c"] == null || eventFields["Attendance__c"] == ''){
                helper.showToast("Error!", "Attendance is required", "error");
                isRequired = false;
            }
        }
        
        
        if(isRequired){
            component.find('completedForm').submit(eventFields);
            if(component.get("v.backToMD")){
                component.set("v.deleteModal", true);
                component.set("v.deleteModall", false);
                component.set("v.deleteModalll", false);
                    setTimeout(
                        function() {
                            component.find('childfirstMeetingDetaillwc').handleAction(
                                component.get("v.recordOPPId"),'CANCEL'
                                    );
                        }.bind(this),
                        200
                    );
            }
            if(component.get("v.moveToPM")){
                component.set("v.showMeetingOutcome", false); 
                component.set('v.disabled', true);
                component.set('v.disabledMA', true);
                component.set("v.disabled", false);
                component.set("v.Meeting_Note__c", '');
                component.set("v.Attendance__c", '');
                component.set("v.Meeting_Probability__c",'');
                component.set("v.meetingStatus", '');
                component.set("v.deleteModal", false);
                helper.updatePickVal(component, component.get("v.recordOPPId"), component.get("v.kanbanPicklistField"), 'Market Analysis');
            }
            if(component.get("v.rescheduleFM")){
                component.set("v.deleteModal", true);
                component.set("v.deleteModall", false);
                component.set("v.deleteModalll", false);
                component.set("v.showMeetingOutcome", false);
                component.set('v.disabled', true);
                component.set('v.disabledMA', true);
                setTimeout(
                    function() {
                        component.find('childfirstMeetingDetaillwc').handleAction(
                            component.get("v.recordOPPId"),'RESCHEDULE'
                                );
                    }.bind(this),
                    200
                );
            }   
            if(component.get("v.updateMA")){
                component.set("v.showMarketOutcome", false);
                component.set('v.recordId', component.get('v.recordOPPId'));
                component.set('v.isReschedule', false);
                component.set('v.showPipeline', true);
            } 
            if(component.get("v.moveToMC")){
                component.set("v.showMarketOutcome", false); 
                component.set('v.disabled', true);
                component.set('v.disabledMA', true);
                component.set("v.disabled", false);
                component.set("v.Meeting_Note__c", '');
                component.set("v.Attendance__c", '');
                component.set("v.Meeting_Probability__c",'');
                component.set("v.meetingStatus", '');
                component.set("v.deleteModal", false);
                helper.getPipeLineData(component);
            }         
        }
        
      },
      
})