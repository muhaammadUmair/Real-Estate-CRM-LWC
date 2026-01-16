import { LightningElement } from 'lwc';
import { loadScript, loadStyle } from 'lightning/platformResourceLoader';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import CODEBASE from '@salesforce/resourceUrl/codebase';

export default class JsCalendar extends LightningElement {
    renderedCallback() {
        Promise.all([
            loadScript(this, CODEBASE + '/codebase/dhtmlxscheduler.js'),
            loadStyle(this, CODEBASE + '/codebase/dhtmlxscheduler_material.css')
        ])
        .then(() => {
            this.init();
        })
        .catch(error => {
            console.log(error);
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error loading',
                    message: JSON.stringify(error) ,
                    variant: 'error'
                })
            );
        });
    }
    init() {
        scheduler.config.time_step = 30;
        scheduler.config.multi_day = true;
        scheduler.locale.labels.section_subject = "Subject";
        scheduler.config.first_hour = 6;
        scheduler.config.limit_time_select = true;
        scheduler.config.details_on_dblclick = true;
        scheduler.config.details_on_create = true;

        /*scheduler.templates.event_class=function(start, end, event){
            var css = "";

            if(event.subject) // if event has subject property then special class should be assigned
                css += "event_"+event.subject;

            if(event.id == scheduler.getState().select_id){
                css += " selected";
            }
            return css; // default return

            /*
                Note that it is possible to create more complex checks
                events with the same properties could have different CSS classes depending on the current view:

                var mode = scheduler.getState().mode;
                if(mode == "day"){
                    // custom logic here
                }
                else {
                    // custom logic here
                }
            
        };*/

        var subject = [
            { key: '', label: 'Appointment' },
            { key: 'english', label: 'English' },
            { key: 'math', label: 'Math' },
            { key: 'science', label: 'Science' }
        ];

        scheduler.config.lightbox.sections=[
            {name:"description", height:43, map_to:"text", type:"textarea" , focus:true},
            {name:"subject", height:20, type:"select", options: subject, map_to:"subject" },
            {name:"time", height:72, type:"time", map_to:"auto" }
        ];

        scheduler.init('scheduler_here', new Date(2017, 3, 20), "week");

        scheduler.parse([
            { start_date: "2017-04-18 09:00", end_date: "2017-04-18 12:00", text:"English lesson", subject: 'english' },
            { start_date: "2017-04-20 10:00", end_date: "2017-04-21 16:00", text:"Math exam", subject: 'math' },
            { start_date: "2017-04-21 10:00", end_date: "2017-04-21 14:00", text:"Science lesson", subject: 'science' },
            { start_date: "2017-04-23 16:00", end_date: "2017-04-23 17:00", text:"English lesson", subject: 'english' },
            { start_date: "2017-04-22 09:00", end_date: "2017-04-22 17:00", text:"Usual event" }
        ]);

    }
}