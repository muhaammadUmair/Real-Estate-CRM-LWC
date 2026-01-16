({
    fetchCalendlyDate: function(component) {
        /*var a = document.querySelector('div[data-id="details-highlighted-item"]');
        var divPlsit = a.innerHTML.split(">");
        divPlsit[divPlsit.length-1]*/
    },
    getAllEvents: function(component) {
        var action = component.get("c.getEvent");
        action.setParams({ pipelineID: component.get("v.recordId") });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var result = response.getReturnValue();
                if (result != null && result != '') {
                    component.set("v.events", []);
                    component.set("v.events", result);
                    var eventListTemp = result;
                    var eventList = JSON.parse(eventListTemp);
                    /*for (var i = 0; i < result.length; i++) {
                        document.getElementById("lastEventID").value = result[i].id;
                        component.set("v.properties", properties);
                    }*/
                    scheduler.parse(eventList);
                    for (var i = 0; i < eventList.length; i++) {
                        if (eventList[i].text != 'Not Avaliable') {
                            document.getElementById("lastEventID").value = eventList[i].id;
                        }
                    }
                    document.getElementsByClassName("dhx_cal_container").style.width = "100%";
                    document.getElementsByClassName("dhx_cal_container").style.height = "100%";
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