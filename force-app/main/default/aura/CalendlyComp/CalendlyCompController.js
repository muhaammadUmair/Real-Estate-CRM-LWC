({
    /*initCalendly : function(component, event, helper) {
        Calendly.initInlineWidget({
            url: 'https://calendly.com/'+ component.get("v.calendlyName"),
            parentElement: document.getElementById('calendlyDiv')
        });
        window.addEventListener(
            'message',
            function(e) {
                if (e.data.event &&
                    e.data.event.indexOf('calendly') === 0) {
                    console.log(e.data);
                    setTimeout(function(){
                        var calDiv = window.document.getElementById('page-region').firstChild.firstChild;
                        calDiv.style.marginTop = "0px";
                    },500);
                    
                }
            }
        );
        
    },
    updateCalendaly: function(component, event, helper){
        document.getElementById("calendlyDiv").innerHTML = "";
        Calendly.initInlineWidget({
            url: 'https://calendly.com/'+ component.get("v.calendlyName"),
            parentElement: document.getElementById('calendlyDiv')
        });
    },*/
    initCalendar: function(component, event, helper) {
        //helper.getAllEvents(component);//
        helper.getAllEvents(component);
        if (component.get('v.endTime') != undefined && component.get('v.endTime') != null && component.get('v.endTime') != '') {
            document.getElementById('selectedDate').value = component.get('v.endTime');
        }

        if (component.get("v.events") != null && component.get("v.events") != '') {
            var eventListTemp = component.get("v.events");
            var eventList = JSON.parse(eventListTemp);
        }

        var tDate = new Date();
        //tDate.setDate(tDate.getDate()-1);
        component.set("v.minDate", tDate.getFullYear() + "-" + ((tDate.getMonth()) < 9 ? "0" + (tDate.getMonth() + 1) : (tDate.getMonth() + 1)) + "-" + ((tDate.getDate()) <= 9 ? "0" + (tDate.getDate()) : (tDate.getDate())) + "T00:00");
        var html = function(id) { return document.getElementById(id); }; //just a helper
        scheduler.clearAll();
        scheduler.config.time_step = 30;
        scheduler.config.multi_day = true;
        scheduler.locale.labels.section_subject = "Subject";
        scheduler.config.first_hour = 6;
        scheduler.config.limit_time_select = true;
        scheduler.config.details_on_dblclick = true;
        scheduler.config.details_on_create = true;
        scheduler.config.limit_start = new Date(); // new Date(new Date().getFullYear(), 0, 1);
        scheduler.config.limit_end = new Date(new Date().getFullYear() + 2, 0, 1); //new Date();
        //scheduler.config.drag_create = false;
        scheduler.templates.event_class = function(start, end, event) {
            var css = "";
            if (event.text != 'Not Avaliable') // if event has subject property then special class should be assigned
            {
                css += "event_Completed " + event.type; //logid;#0288d1
            } else {
                css += "event_NotCompleted " + event.type; //logid;
            }

            return css;
        };
        scheduler.attachEvent("onLimitViolation", function(id, obj) {
            var toastEvent = $A.get("e.force:showToast");
            toastEvent.setParams({
                "title": "Warrning!",
                "message": "Selected date is not allowed.",
                type: 'warning'
            });
            toastEvent.fire();
            dhtmlx.message('The date is not allowed');
        });
        var d = new Date();
        var weekday = new Array(7);
        weekday[0] = "Sun";
        weekday[1] = "Mon";
        weekday[2] = "Tue";
        weekday[3] = "Wed";
        weekday[4] = "Thu";
        weekday[5] = "Fri";
        weekday[6] = "Sat";
        scheduler.templates.week_scale_date = function(date) {
            var day = weekday[date.getDay()];
            var dat = date.getDate();
            return day + ', ' + dat;
        }
        scheduler.init('scheduler_here', new Date(), "week");
        
        scheduler.showLightbox = function(id) {

            var lastEventID = document.getElementById("lastEventID");
            if (lastEventID.value == '' || (lastEventID.value != '' && id == null)) {
                if (id == null) {
                    if (document.getElementById("lastEventID").value != null && document.getElementById("lastEventID").value != '') {
                        id = parseInt(document.getElementById("lastEventID").value);
                    } else if (component.get('v.lastEventID') != undefined && component.get('v.lastEventID') != null && component.get('v.lastEventID') != '') {
                        id = component.get('v.lastEventID');
                    }
                }
                if (id != null) {
                    document.getElementById("lastEventID").value = id;
                    component.set('v.lastEventID', id);
                }


                var ev = scheduler.getEvent(id);
                if (ev == undefined) {
                    document.getElementById("lastEventID").value = '';
                    scheduler.startLightbox(id, document.getElementById("my_form"));
                    scheduler.endLightbox(false, document.getElementById("my_form"));
                } else {
                    var sd = ev.start_date;
                    var smin = sd.getMinutes();

                    var now = sd.getFullYear() + "-" + ((sd.getMonth()) < 9 ? "0" + (sd.getMonth() + 1) : (sd.getMonth() + 1)) + "-" + ((sd.getDate()) <= 9 ? "0" + (sd.getDate()) : (sd.getDate())) + "T" + (sd.getHours() < 10 ? "0" + sd.getHours() : sd.getHours()) + ":" + (sd.getMinutes() < 10 ? "0" + sd.getMinutes() : sd.getMinutes()); //ev.start_date;//new Date();
                    document.getElementById('eventStartDate').value = now;
                    //var ed = ev.start_date;
                    //ed.setMinutes(ed.getMinutes() + parseInt(document.getElementById('selectedDate').value));
                    //var now1 = ed.getFullYear() + "-" + ((ed.getMonth()) < 9 ? "0" + (ed.getMonth() + 1) : (ed.getMonth() + 1)) + "-" + ((ed.getDate()) <= 9 ? "0" + (ed.getDate()) : (ed.getDate())) + "T" + (ed.getHours() < 10 ? "0" + ed.getHours() : ed.getHours()) + ":" + (ed.getMinutes() < 10 ? "0" + ed.getMinutes() : ed.getMinutes()); //ev.end_date;
                    //document.getElementById('eventEndDate').value = now1;
                    //document.getElementById('min').value = document.getElementById('selectedDate').value;
                    var stage = component.get('v.pipelineStage');
                    if(stage != 'First Meeting'){
                        stage = 'Analysis Presentation';
                    }
                    document.getElementById("eventTitle").value =stage+ ' - '+component.get('v.oownerFirstName')+' '+component.get('v.oownerLastName');  
                    scheduler.startLightbox(id, document.getElementById("my_form"));
                }

            } else {
                scheduler.startLightbox(id, document.getElementById("my_form"));
                scheduler.endLightbox(false, document.getElementById("my_form"));
            }
            document.getElementsByClassName("dhx_cal_cover")[0].style.display = "none";

        }
            document.getElementsByClassName("dhx_cal_container").style.width = "100%";
            document.getElementsByClassName("dhx_cal_container").style.height = "100%";
        
        
        /*scheduler.addEvent({
            start_date: new Date(),
            end_date: new Date(),
            text: "Use single click to create and open details form of existing events"
        });*/
    },
    cancelClick: function(component, event, helper) {
        var event_id = document.getElementById("lastEventID").value;
        document.getElementById("lastEventID").value = '';
        scheduler.endLightbox(false, document.getElementById("my_form"));
        if (event_id != '') {
            scheduler.deleteEvent(parseInt(event_id));
        }

    },
    saveClick: function(component, event, helper) {
        var ev = scheduler.getEvent(scheduler.getState().lightbox_id);
            ev.text = document.getElementById("eventTitle").value;
            ev.start_date = new Date(document.getElementById("eventStartDate").value);
            var ed = new Date(document.getElementById("eventStartDate").value);
            ed.setMinutes(ed.getMinutes() + parseInt(60));
            var now = ed.getFullYear() + "-" + ((ed.getMonth()) < 9 ? "0" + (ed.getMonth() + 1) : (ed.getMonth() + 1)) + "-" + ((ed.getDate()) <= 9 ? "0" + (ed.getDate()) : (ed.getDate())) + "T" + (ed.getHours() < 10 ? "0" + ed.getHours() : ed.getHours()) + ":" + (ed.getMinutes() < 10 ? "0" + ed.getMinutes() : ed.getMinutes()); //ev.end_date;
            ev.end_date = new Date(now);
            //document.getElementById('selectedDate').value = document.getElementById('min').value;
            component.set('v.endTime', '60');
            component.set('v.startDate', document.getElementById("eventStartDate").value);
            component.set('v.endDate', now);
        /*if(component.get('v.fromDragAndDrop')){
            var action = component.get("c.rescheduleMeeting");
            action.setParams({
                "startDate": component.get("v.startDate"),
                "duration" : '60',
                "opportunityID" : component.get('v.recordId'),
                "endDates" : component.get('v.endDate')
            });
            action.setCallback(this, function (response) {
                var state = response.getState();
                if (state === "SUCCESS") {
                    var result = response.getReturnValue();
                    scheduler.endLightbox(true, document.getElementById("my_form"));
                }
            });
            $A.enqueueAction(action);
        }
        else{*/
            scheduler.endLightbox(true, document.getElementById("my_form"));
        //}
        
    },
})