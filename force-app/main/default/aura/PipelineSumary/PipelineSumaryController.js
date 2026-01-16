({
    backtoUnit: function(component, event, helper) {
        if (component.get('v.recordIds') && component.get('v.propDetail')) {

        }
        if (component.get('v.pipelineStage') == 'First Meeting') {
            component.set('v.step', "MeetingDetails");
        } else {
            component.set('v.step', "MeetingPropertiesDetails");
        }

    },
    continuetoletter: function(component, event, helper) {
        var check = component.get('v.Submit');
        if(check){
            component.set('v.Submit', false);
        }
        else{
            component.set('v.Submit', true);
        }
    },
})