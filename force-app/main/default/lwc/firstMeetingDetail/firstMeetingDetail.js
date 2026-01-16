import { LightningElement,track,api, wire} from 'lwc';
import cancelFirstMeeting from "@salesforce/apexContinuation/CancelMeeting.deleteOppertunity";
import statusUpdate from "@salesforce/apexContinuation/CancelMeeting.statusUpdate";
import rescheduleMeeting from "@salesforce/apexContinuation/CancelMeeting.rescheduleMeeting";
import getOldMeetingValues from "@salesforce/apexContinuation/CancelMeeting.getOldMeetingValues";
import getPipelineValues from "@salesforce/apexContinuation/CancelMeeting.getPipelineValues";
import saveNote from "@salesforce/apexContinuation/CancelMeeting.saveNote";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import { hideSpinner, showSpinner } from 'c/util';
//import cancelMeeting from "@salesforce/apexContinuation/MasterPropertySearchPageController.cancelMeeting";

export default class FirstMeetingDetail extends LightningElement {
    @api oppid;
    @track isFix = false;
    @track isFixClass = '';
    @track showEmail = false;
    @track showCancelMeeting = false;
    @track directorName = 'Director Name';
    @track probabilty = '100%';
    @track isRescheduleMeeting = false;
    @track timeDuration = '15';
    @track startDateTime;
    endDate;

    get duration() {
        return [
            { label: '15 mins', value: '15' },
            { label: '30 mins', value: '30' },
            { label: '45 mins', value: '45' },
            { label: '1 hour', value: '60' },
            { label: '1 hour 30 mins', value: '90' },
            { label: '2 hour', value: '120' },
            { label: '2 hour 30 mins', value: '150' },
            { label: '3 hour', value: '180' }
        ];
    }

    
    get options() {
        return [
            { label: 'Tentative', value: 'Tentative' },
            { label: 'Confirmed', value: 'Confirmed' },
            { label: 'Completed', value: '4' },
        ];
    }
    /*get firstMeetingTitle(){
        return 'First Meeting With ' + this.directorName + " (" + this.probabilty + ")";
    }*/
    statusValue;
    firstMeetingTitle ='First Meeting With ' + this.directorName + " (" + this.probabilty + ")";
    meetingNotes;
    firstMeetingNote;
    connectedCallback() {
        this.fromDragDrop = false;
        getPipelineValues({oppId: this.oppid})
        .then((result) => {
                if(result.Director__r){
                    this.directorName = result.Director__r.Name;
                }
                if(result.Meeting_Probability__c){
                    this.probabilty = result.Meeting_Probability__c;
                };
                if(result.Meeting_Status__c == '2'){
                    this.statusValue = result.Meeting_Standing__c;
                }
                else{
                    this.statusValue = result.Meeting_Status__c;
                }
                if(result.Meeting_Note__c){
                    this.meetingNotes = result.Meeting_Note__c;
                    this.firstMeetingNote = result.Meeting_Note__c;
                }
                this.firstMeetingTitle = 'First Meeting With ' + this.directorName + " (" + this.probabilty + ")";
        })
    }
    clickFix(event) {
        this.isFix = true;
        this.isFixClass = 'fix-to-left';

        var opid = 'fix';
        const selectedEvent = new CustomEvent("firstmeeting", {
            detail: opid
        });
        this.dispatchEvent(selectedEvent);
    }
    clickUnfix(event) {
        this.isFix = false;
        this.isFixClass = '';
    }
    @api
    unfixByComp(event) {
        console.log('call by Phone');
        this.isFix = false;
        this.isFixClass = '';
    }
    opporunityIdfromAura;

    fromDragDrop;
    @api
    handleAction(data,status){
        this.fromDragDrop = true;
        this.opporunityIdfromAura = data;
        if(status == 'CANCEL'){
            this.showCancelMeeting = true;
        }
        else if(status == 'RESCHEDULE'){
            let pubsubCmp = this.template.querySelector('.first-event');
                pubsubCmp.timeout = 1000;
                //hideSpinner(this);
                pubsubCmp.publish('RESCHEDULE');
            //this.isRescheduleMeeting = true;
        }
        
    }
    @api 
    handleReschedule(event){
        let pubsubCmp = this.template.querySelector('.first-event');
        pubsubCmp.timeout = 1000;
        //hideSpinner(this);
        pubsubCmp.publish('RESCHEDULE');
        //this.isRescheduleMeeting = true;
        //Method used to get the first meeting old value for start date
        /*getOldMeetingValues({meetingID: this.oppid})
        .then((result) => {
            result.forEach(element => {
                this.startDateTime = element.Start_Date__c;
                this.timeDuration = element.End_Time__c;
            });
        })*/
    }

    handleRescheduleFirstMeeting(event) {
        rescheduleMeeting({startDate: this.startDateTime, duration: this.timeDuration, opportunityID: this.oppid,endDates: this.endDate})
        .then((result) => {
            const ev = new ShowToastEvent({
                    title: 'Rescheduled Meeting Succesfully',
                    variant: 'success',
                    message: this.phoneStatus,
                });
                this.dispatchEvent(ev);
            console.log('Rescheduled Meeting Succesfully!');
                let pubsubCmp = this.template.querySelector('.first-event');
                pubsubCmp.timeout = 1000;
                //hideSpinner(this);
                pubsubCmp.publish('RESCHEDULE');
            
            
        }).catch((error) => {
            console.log(error);
        });
        this.isRescheduleMeeting = false;
    }

    handleCancel(event){
        this.showCancelMeeting = true;
    }
    @api handleClosePopup(event){
        this.showCancelMeeting = false;
        this.isRescheduleMeeting = false;
        let pubsubCmp = this.template.querySelector('.first-event');
                pubsubCmp.timeout = 1000;
                //hideSpinner(this);
                pubsubCmp.publish('closeDeleteModal')
                const storeEvent = new CustomEvent('closemodal', {});
                this.dispatchEvent(storeEvent);        
    }
    @api 
    handleCancelFMeeting(data){
        ///showSpinner(this);
        if(this.oppid == null || this.oppid ==''){
            this.oppid = this.opporunityIdfromAura;
        }
        
        console.log('this.oppid',this.oppid);
        cancelFirstMeeting({opportunityID: this.oppid})
        .then((result) => {
            if (result) {
                /*const ev = new ShowToastEvent({
                    title: 'Meeting has been canceled successfully',
                    variant: 'success',
                    message: this.phoneStatus,
                });
                this.dispatchEvent(ev);*/
                let pubsubCmp = this.template.querySelector('.first-event');
                pubsubCmp.timeout = 1000;
                //hideSpinner(this);
                pubsubCmp.publish('Fired Event from LWC.')
            }
        })
        this.showCancelMeeting = false;
    }
    handleChange(event ){
        this.timeDuration = event.detail.value;
        var ed = new Date(this.startDateTime);
        ed.setMinutes(ed.getMinutes() + parseInt(this.timeDuration));
        var now = ed.getFullYear() + "-" + ((ed.getMonth()) < 9 ? "0" + (ed.getMonth() + 1) : (ed.getMonth() + 1)) + "-" + ((ed.getDate()) <= 9 ? "0" + (ed.getDate()) : (ed.getDate())) + "T" + (ed.getHours() < 10 ? "0" + ed.getHours() : ed.getHours()) + ":" + (ed.getMinutes() < 10 ? "0" + ed.getMinutes() : ed.getMinutes()); //ev.end_date;
        this.endDate = now;
        
     }
    handleChangeDate(event){
        this.startDateTime = event.detail.value;
        var ed = new Date(this.startDateTime);
        ed.setMinutes(ed.getMinutes() + parseInt(this.timeDuration));
        var now = ed.getFullYear() + "-" + ((ed.getMonth()) < 9 ? "0" + (ed.getMonth() + 1) : (ed.getMonth() + 1)) + "-" + ((ed.getDate()) <= 9 ? "0" + (ed.getDate()) : (ed.getDate())) + "T" + (ed.getHours() < 10 ? "0" + ed.getHours() : ed.getHours()) + ":" + (ed.getMinutes() < 10 ? "0" + ed.getMinutes() : ed.getMinutes()); //ev.end_date;
        this.endDate = now;
    }
    @api handleChangeStatus(event){
        var status = event.detail.value;
        var payload= '' ;
        if(status != '4'){
            statusUpdate({opportunityID: this.oppid,status})
            .then((result) => {
                if (result) {
                    payload = '';
                    const ev = new ShowToastEvent({
                        title: 'Meeting Status has been changed successfully',
                        variant: 'success',
                        message: this.phoneStatus,
                    });
                    this.dispatchEvent(ev);
                    let pubsubCmp = this.template.querySelector('.statusChange-event');
                    pubsubCmp.timeout = 1000;
                    pubsubCmp.publish(payload);
                }
            })
        }
        else{
            status = '';
            statusUpdate({opportunityID: this.oppid,status})
            .then((result) => {
                if (result) {
                    payload = result.Id + ' ' + result.Meeting_Status__c + ' ' + this.oppid + ' '+result.Meeting_Status__c+' '+result.Meeting_Standing__c ;
                    let pubsubCmp = this.template.querySelector('.statusChange-event');
                    pubsubCmp.timeout = 1000;
                    pubsubCmp.publish(payload);
                }
            })
        }
    }
    meetingNoteChange = false;
    showSaveButton = false;
    handleNoteChange(event){
        this.meetingNoteChange = true;
        if(event.detail.value){
            if(this.firstMeetingNote != event.detail.value){
                this.meetingNotes = event.detail.value;
                this.showSaveButton = true;
            }
            else{
                this.showSaveButton = false;
            }
        }
        
    }
    saveMeetingNote(){
        saveNote({opportunityID: this.oppid,meetingNotes: this.meetingNotes})
        .then((result) => {
            const ev = new ShowToastEvent({
                    title: 'Meeting Note save Succesfully',
                    variant: 'success',
                    message: this.phoneStatus,
                });
                this.dispatchEvent(ev);
        }).catch((error) => {
            console.log(error);
        });
    }
}