import { LightningElement, api, track } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import calendlySrc from '@salesforce/resourceUrl/calendly';
import { loadScript, loadStyle } from 'lightning/platformResourceLoader';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
//import DATA from './data';

export default class Calendly extends NavigationMixin(LightningElement) {
    @track error;
    @track successMessage = '';
    calendlyInitialized = false;
    renderedCallback() { // invoke the method when component rendered or loaded
        if(this.calendlyInitialized){
            return;
        }
        this.calendlyInitialized = true;
        Promise.all([
            //loadStyle(this, calendlyResource +'/calendly.css'), // CSS File
            loadScript(this, calendlySrc)  // calendly js file
            
        ])
        .then(() => { 
            this.error = undefined;
            // Call back function if scripts loaded successfully
            if(Calendly){
                console.log(Calendly);
                const c = Calendly;
                c.initInlineWidget({
                    url: 'https://calendly.com/muhaammad-umair'
                });
                window.addEventListener(
                    'message',
                    function(e) {
                        if (isCalendlyEvent(e)) {
                            console.log(e.data);
                        }
                    }
                );
                
            }
            //this.initCalendly();
        })
        .catch(error => {
            this.error = error;
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error!!',
                    message: error.message,
                    variant: 'error',
                }),
            );
        });
       
    }

    initCalendly(){
        var c = Calendly.initInlineWidget({
            url: 'https://calendly.com/muhaammad-umair'
        });
        window.addEventListener(
            'message',
            function(e) {
                if (isCalendlyEvent(e)) {
                    console.log(e.data);
                }
            }
        );
    }
    @api
    navigateNext() {
        if (this.d3Initialized) {
            return;
        }
        this.d3Initialized = true;

        Promise.all([
                loadScript(this, calendly)
            ])
            .then(() => {
                //this.initializeD3();
                this.calendly.Calendly.initInlineWidget({
                    url: 'https://calendly.com/muhaammad-umair'
                });
                window.addEventListener(
                    'message',
                    function(e) {
                        if (isCalendlyEvent(e)) {
                            console.log(e.data);
                        }
                    }
                );
            })
            .catch(error => {
                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Error loading D3',
                        message: error.message,
                        variant: 'error'
                    })
                );
            });
    }

    isCalendlyEvent(e) {
        return e.data.event &&
            e.data.event.indexOf('calendly') === 0;
    };
}