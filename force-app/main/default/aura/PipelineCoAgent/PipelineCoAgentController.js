({
    init: function(component, event, helper) {

    },
    AddPipelinePropertyClick: function(component, event, helper) {
        var coAgent = component.get("v.coAgent");
        coAgent.push({ recordId: '', coAgent: '',rId:'' });
        component.set("v.coAgent", coAgent);

    },
    removePipelinePropertyClick: function(component, event, helper) {
        var ind = parseInt(event.target.dataset.ind);
        var coAgent = component.get("v.coAgent");
        var index = 0;
        coAgent.indexOf(ind);
        coAgent.forEach(function(ele) {
            if (index == ind) {
                var deleteCoAgaent = component.get("v.deleteCoAgent");
                if(ele.recordId != null && ele.recordId != ''){
                    deleteCoAgaent.push({ Id:ele.recordId });
                }
               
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
    
})