({
    init: function(component, event, helper) {
        /*var action = component.get("c.getOppStage");
        action.setParams({
            "oppId": component.get("v.recordId"),
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            console.log('return value');
            console.log(response.getReturnValue());
            if (state === "SUCCESS") {
                console.log(response.getReturnValue());

                if (response.getReturnValue() == true) {

                    component.set("v.boolean", true);
                } else {
                    component.set("v.boolean", false);
                }
            }
            console.log(component.get("v.boolean"));
        });

        $A.enqueueAction(action);*/

        /*helper.loadTemplates(component);
        helper.getOwner(component);
        helper.getCurrentUser(component);
        helper.getPropertyName(component);
        component.set('v.userId', component.find('seniordirector').get('v.value'));
        if (component.get('v.userId') != null && component.get('v.userId') != "") {
            helper.getUser(component);
        }*/
        component.set('v.meetingCheck', true);
        helper.getRecordId(component);
        helper.getRecordTypeId(component);
        component.set('v.emailBody', component.get('v.letteremailBody'))
    },
    backtoMain: function(component, event, helper) {
        component.set('v.letterStep', "MeetingDetails")
    },
    continueToUnitsClick: function(component, event, helper) {
        component.set('v.letterStep', "MeetingPropertiesDetails")
    },
    handleEmailOptionChange: function(component, evt, helper) {
        component.set('v.letteremailBody', component.find('letterTemplate').get('v.value'));
    },
    sendDateChange: function(component, event, helper) {
        var months = ['', 'January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
        component.set('v.LetterSendDate', component.find('lettersenddate').get('v.value'));
        var str = component.get('v.LetterSendDate');
        var res = str.split("-");
        var res1 = res[1].charAt(0);
        if (res1 == '0') {
            var month1 = months[res[1].charAt(1)];
        } else if (res1 != '0') {
            var month1 = months[res[1]];
        }
        component.set('v.lettersendDateLetter', month1 + " " + res[2] + ',' + " " + res[0]);
    },
    handleLetterBody: function(component, evt, helper) {
        //component.set('v.letteremailBody', component.find('letterbody').get('v.value'));
    },
    handleMailingName: function(component, evt, helper) {
        component.set('v.letterownerName', component.find('mailingname').get('v.value'));
    },
    handleMailingFirstName: function(component, evt, helper) {
        component.set('v.letterownerFirstName', component.find('mailingfirstname').get('v.value'));
    },
    handleAddress: function(component, evt, helper) {
        component.set('v.letterownerAddress', component.find('address').get('v.value'));
    },
    handleCity: function(component, evt, helper) {
        component.set('v.letterownerCity', component.find('city').get('v.value'));
    },
    handleState: function(component, evt, helper) {
        component.set('v.letterownerState', component.find('state').get('v.value'));
    },
    handleZip: function(component, evt, helper) {
        component.set('v.letterownerZip', component.find('zip').get('v.value'));
    },
    handleaddons: function(component, evt, helper) {
        var a = component.get("v.letteraddOns");
        component.set("v.letteraddOns", a);
    },
    handleSeniorDirector: function(component, evt, helper) {
        component.set('v.letteruserId', component.find('seniordirector').get('v.value'));
        if (component.get('v.letteruserId') != null && component.get('v.letteruserId') != "") {
            helper.getUser(component);
        }
    },
    emailPreview: function(component, evt, helper) {
        helper.previewEmail(component);
        helper.letterpreview(component);
        return true;
    },
    Success: function(component, event, helper) {
        component.set('v.letterSuccess', true);
        component.set('v.onloadletter', false);
        component.set('v.showPipeline', false);
        var compEvents = component.getEvent("componentEventFired");// getting the Instance of event
        compEvents.setParams({ "message" : "Child Event Fired," + component.get('v.meetingrecordId')});// setting the attribute of event
        compEvents.fire();// firing the event.

    },
    handleLetterCreated: function(component, event, helper) {
        component.set('v.letterSuccess', true);
        component.set('v.onloadletter', false);
        component.set('v.showPipeline', false);
        var compEvents = component.getEvent("componentEventFired");// getting the Instance of event
        compEvents.setParams({ "message" : "Child Event Fired," + component.get('v.meetingrecordId')});// setting the attribute of event
        compEvents.fire();// firing the event.
    },
    handleSubmitLetter: function(component, event, helper) {
        component.set('v.letterPreview', true)
        helper.previewEmail(component);
    },

})