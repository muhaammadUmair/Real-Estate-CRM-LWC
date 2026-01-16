import { LightningElement } from 'lwc';

import jqueryResource from '@salesforce/resourceUrl/jsfile';
import LightPick from '@salesforce/resourceUrl/LightPick';

import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { loadStyle } from 'lightning/platformResourceLoader';
import { loadScript } from 'lightning/platformResourceLoader';



export default class DateRangeComponent extends LightningElement {

    fullCalenderInitialized = false;



    renderedCallback() {

        if (this.fullCalenderInitialized) {
            return;

        }
        this.fullCalenderInitialized = true

        /*Promise.all([

                loadScript(this, jqueryResource + "/moment.min.js"),
                loadScript(this, LightPick + "/dist/js/hotel-datepicker.js"),
                loadStyle(this, LightPick + "/dist/css/hotel-datepicker.css")
                loadScript(this, jqueryResource + "/jquery.min.js"),
                loadScript(this, jqueryResource + "/daterangepicker.min.js"),
                loadStyle(this, jqueryResource + "/daterangepicker.css")

            ]).then(() => {
                //this.initializeTime();

            })
            .catch(error => {
                var errorMsg = 'error';
                if (error) {
                    errorMsg = error.message;
                }
                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Error loading',
                        message: errorMsg,
                        variant: 'error'
                    })

                );
            });*/
    }

    initializeTime() {
        console.log('ssssss');

        /*$('input').daterangepicker({
            timePicker: true,
            startDate: moment().startOf('hour'),
            endDate: moment().startOf('hour').add(32, 'hour'),
            locale: {
                format: 'M/DD hh:mm A'
            }
        });*/
        /*var inputs = this.template.querySelectorAll('input'); //document.getElementsByTagName('input'); // getElementById('demo-3_1')
        var datepicker = new HotelDatepicker(inputs[0]);*/
    };






}