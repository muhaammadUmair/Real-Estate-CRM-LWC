import { LightningElement, api, track, wire } from 'lwc';
import letterEmail from "@salesforce/apex/MasterPropertySearchPageController.letterEmail";
import { ShowToastEvent } from "lightning/platformShowToastEvent";

export default class Letterhtml extends LightningElement {
    @api recordId;
    @track emailBody;
    @track str;
    @track emailHTMLBody;
    @track error;
    @wire(letterEmail,{leid: '$recordId'})
    wiredMap({ error, data }) {
        if (data) {
            console.log( "this.recordId " +  this.recordId);
            this.emailBody = data.letter_url__c;
            this.emailHTMLBody = data.letter_url__c;
            console.log(this.emailBody);
            this.error = undefined;
        } else if (error) {
            this.error = error;
            console.log(">>> error... "+this.error);
            this.record = undefined;
        }
    }
    handleLetterBody(event){
        this.emailHTMLBody = event.detail.value;
        
    }
    handleSubmitLog(){
        this.emailHTMLBody = this.str;
        console.log(this.emailHTMLBody);
    }
    handleCallCreated1(){
        const ev = new ShowToastEvent({
            title: 'Change Saved',
            variant:'success',
            message: 'Changes have been saved successfully.',
        });
        this.dispatchEvent(ev); 
    }
}