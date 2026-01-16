import { LightningElement, track, api } from 'lwc';
import cancelFirstMeeting from "@salesforce/apexContinuation/CancelMeeting.deleteOppertunity";
import getRecordId from "@salesforce/apexContinuation/CancelMeeting.getRecordId";

export default class QuickLinks extends LightningElement {
    @track isFirstMeetingCalled = false;
    @track componentClicked = '';

    @api recordId;
    @api oppertunityId;

    @api rescheduleProposal;
    @api isRescheduleCompo = false;
    @track showCancelProposal = false;

    isProposal = false;
    isFirstMeeting = false;
    linkProposalSummary = 'Market Analysis';
    @api
    handleActionQuickLinks(isProposal,isFirstMeeting){
        this.isProposal = isProposal;
        this.isFirstMeeting = isFirstMeeting;
        console.log()

        if(this.isProposal){
            this.linkProposalSummary = 'Market Analysis';
        }

        if(this.isFirstMeeting){
            this.linkProposalSummary = 'First Meeting';
        }
        
    }

    handleCancelHoldProposal() {
        this.showCancelProposal = true;
        console.log('Oppertunity Id: ' + this.oppertunityId);
    }

    handleClosePopup() {
        this.showCancelProposal = false;
        this.isfileUpload = false;
        setTimeout(
            function () {
                this.template
                    .querySelectorAll("c-first-meeting-detail")
                    .forEach((element) => {
                        element.handleClosePopup();
                    });
            }.bind(this),
            1000
        );
    }

    opporunityIdfromAura;
    handleCancelProposal() {
        // if(this.oppertunityId == '' || this.oppertunityId == null) {
        //     this.oppertunityId = this.opporunityIdfromAura;
        // }
        this.showCancelProposal = false;
        setTimeout(
            function () {
                this.template
                    .querySelectorAll("c-first-meeting-detail")
                    .forEach((element) => {
                        element.handleCancelFMeeting();
                    });
            }.bind(this),
            1000
        );
    }

    @api logACallCompoId;
    isLogACall = false;
    isSendLetter;
    
    hidePopup(event) {
        this.isLogACall = false;
    }

    handleMarketAnalysis(event) {
        this.componentClicked = 'MarketAnalysis'; 
        const storeEvent = new CustomEvent('myevent', { detail: this.componentClicked,bubbles : true});
        this.dispatchEvent(storeEvent);
    }

    handleStatements(event) {
        this.componentClicked = 'Statements'; 
        const storeEvent = new CustomEvent('myevent', { detail: this.componentClicked,bubbles : true});
        this.dispatchEvent(storeEvent);
    }
    
    handleDueDiligence(event) {
        this.componentClicked = 'DueDiligence'; 
        const storeEvent = new CustomEvent('myevent', { detail: this.componentClicked,bubbles : true});
        this.dispatchEvent(storeEvent);
    }

    handlePhone(event) {
        this.componentClicked = 'Phone'; 
        const storeEvent = new CustomEvent('myevent', { detail: this.componentClicked,bubbles : true});
        this.dispatchEvent(storeEvent);
    }

    handleCall(event) {
        this.isLogACall = true;
        this.componentClicked = 'Call'; 
        const storeEvent = new CustomEvent('myevent', { detail: this.componentClicked,bubbles : true});
        this.dispatchEvent(storeEvent);
    }

    handleAnalysisHistory(event) {
        this.componentClicked = 'AnalysisHistory'; 
        const storeEvent = new CustomEvent('myevent', { detail: this.componentClicked,bubbles : true});
        this.dispatchEvent(storeEvent);
    }

    handleRelatedList(event) {
        this.componentClicked = 'RelatedList'; 
        const storeEvent = new CustomEvent('myevent', { detail: this.componentClicked,bubbles : true});
        this.dispatchEvent(storeEvent);
    }

    handleDeletedCalls(event) {
        this.componentClicked = 'DeletedCalls'; 
        const storeEvent = new CustomEvent('myevent', { detail: this.componentClicked,bubbles : true});
        this.dispatchEvent(storeEvent);
    }
}