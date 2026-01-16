import { LightningElement, track, api } from 'lwc';
import getProposalStatus from "@salesforce/apexContinuation/ProposalClass.getProposalStatus";
import getMeetingEventId from "@salesforce/apexContinuation/ProposalClass.getMeetingEventId";
import getPriceAndFee from "@salesforce/apexContinuation/ProposalClass.getPriceAndFee";
import getMeetingTypeAndProbability from "@salesforce/apexContinuation/ProposalClass.getMeetingTypeAndProbability";
import saveCoAgent from "@salesforce/apexContinuation/kanbanController.saveCoAgent";
import getRecordId from "@salesforce/apexContinuation/CancelMeeting.getRecordId";
//import MikeProfilePhoto from '@salesforce/resourceUrl/MikeProfilePhoto';
//import BogieGrayProfilePhoto from '@salesforce/resourceUrl/BogieGrayProfilePhoto';
import buttonPhoto from '@salesforce/resourceUrl/PlusButton';
import statusUpdate from "@salesforce/apexContinuation/CancelMeeting.statusUpdate";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import cancelFirstMeeting from "@salesforce/apexContinuation/CancelMeeting.deleteOppertunity";
import AddIcon from '@salesforce/resourceUrl/AddIcon';

export default class ProposalSummaryCompo extends LightningElement {
    @api oppertunityId;
    @track meetingType;
    @track meetingProbability;
    @track proposedValue;
    @track estimatedValue;
    @track netFee;
    @track likelyCommission;
    //@track mikeProfilePhoto = MikeProfilePhoto;
    //@track bogieGrayProfilePhoto = BogieGrayProfilePhoto;
    @track buttonphoto = buttonPhoto;
    @track startDate;
    @track startTime;
    @track meetingNotes;
    @track daysInProposal;
    @track isProposal;
    pipelinePropertyId;
    addIcon = AddIcon;
    get options() {
        return [
            { label: 'Tentative', value: 'Tentative' },
            { label: 'Confirmed', value: 'Confirmed' },
            { label: 'Completed', value: '4' },
        ];
    }
    @track statusValue;
    directorName = 'Director Name';
    directorSmallPhotoUrl = '';
    AgentName = '';
    AgentSmallPhotoUrl = '';
    CreatedByName = '';
    CreatedBySmallPhotoUrl = '';
    remainingShow = false;
    remainingCount;
    remainingTagShow = false;
    coAgents;
    coAgent = [];
    showNewAgent = false;
    meetingEventId;
    @track probabilty = '100%';
    firstMeetingTitle ='Proposal Meeting With ' + this.directorName + " (" + this.probabilty + ")";
    connectedCallback() {
        //this.loadProposalSummary();
    }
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
    loadProposalSummary(oppId,isProposal,pipelinePropertyId){
        this.oppertunityId = oppId;
        this.isProposal = isProposal
        this.pipelinePropertyId =pipelinePropertyId;
        var meetingId;
        getMeetingTypeAndProbability({ opportunityID: this.oppertunityId })
                .then(result => {
                    if (result) {
                        console.log('Meeting type and status: ' + JSON.stringify(result));
                        this.meetingType = result.Meeting_Type__c;
                        this.probabilty = result.Meeting_Probability__c;
                        this.statement = result.Statement__c;
                        this.directorName = result.Director__r.Name;
                        this.startDate = result.Meeting_Start_Date__c;
                        this.startTime = result.Name;
                        this.meetingNotes = result.Meeting_Note__c;
                        this.daysInProposal = result.Days_In_Proposal__c;
                        this.directorSmallPhotoUrl = result.Director__r.SmallPhotoUrl;
                        this.CreatedByName = result.CreatedBy.Name;
                        this.CreatedBySmallPhotoUrl = result.CreatedBy.SmallPhotoUrl;
                        if(result.Co_Agents__r.length > 0){
                            this.coAgents = result.Co_Agents__r;
                            this.remainingShow = true;
                            this.remainingCount = result.Co_Agents__r.length + ' ' +'Agent(s)';
                        }
                        this.meetingEventId = result.Id;
                        console.log('result.Meeting_Note__c',result.Meeting_Note__c);
                        // this.firstMeetingTitle ='Proposal Meeting With ' + this.directorName + " (" + this.probabilty + ")";
                        
                    }
                })
        setTimeout(
            function () {
                getProposalStatus({ opportunityID: this.oppertunityId })
                .then(result => {
                    if (result) {
                        this.statusValue = result.Meeting_Status__c;
                        console.log('status value in proposal summary' + this.statusValue);
                        if (this.statusValue == '2') {
                            var meetingStandinfStatus = result.Meeting_Standing__c;
                            console.log('Meeting standing value>>> ' + meetingStandinfStatus);
                            if (meetingStandinfStatus == 'Tentative') {
                                this.statusValue = meetingStandinfStatus;
                                this.colorClass = 'slds-is-yellow';
                            } else if (meetingStandinfStatus == 'Confirmed') {
                                this.statusValue = meetingStandinfStatus;
                                this.colorClass = 'slds-is-green';
                            } else if (meetingStandinfStatus == 'Not Scheduled') {
                                this.statusValue = meetingStandinfStatus;
                                
                            }
                        }
                        if(this.statusValue == '1'){
                            this.statusValue = 'Date Passed - Need to Complete';
                            this.colorClass = 'slds-is-red';
                        }
                        if(this.statusValue == '4'){
                            this.statusValue = 'Completed';
                            this.colorClass = 'slds-is-blue';
                        }
                    }
                })
            }.bind(this),
            1000
        );

        setTimeout(
            function () {
                getMeetingEventId({ opportunityID: this.oppertunityId })
                .then(result => {
                    if (result) {
                        meetingId = result.Meeting_Event__c;
                        console.log('meeting from quick link>>>>' + meetingId)
                    }
                })
            }.bind(this),
            1000
        );
        setTimeout(
            function () {
                getPriceAndFee({ pipelinePropertyId: this.pipelinePropertyId })
                .then(result => {
                    if (result) {
                        this.likelyCommission = result.Fee__c;
                        this.estimatedValue = result.Estimated_Value__c;
                        this.netFee = result.Net_Fee__c;
                        this.proposedValue = result.Proposed_Value__c;
                    }
                })
            }.bind(this),
            1000
        );

        // setTimeout(
        //     function () {
        //         getPriceAndFee({ opportunityID: this.oppertunityId })
        //         .then(result => {
        //             if (result) {
        //                 this.proposedValue = result.Fee__c;
        //                 this.estimatedValue = result.Estimated_Value__c;
        //             }
        //         })
        //     }.bind(this),
        //     1000
        // );

       /* setTimeout(
            function () {
                getMeetingTypeAndProbability({ opportunityID: this.oppertunityId })
                .then(result => {
                    if (result) {
                        console.log('Meeting type and status: ' + JSON.stringify(result));
                        this.meetingType = result.Meeting_Type__c;
                        this.probabilty = result.Meeting_Probability__c;
                        this.statement = result.Statement__c;
                        this.directorName = result.Director__r.Name;
                    }
                })
            }.bind(this),
            1000
        );*/
    }
    handleBadgeClick(){
        this.remainingTagShow = true;
    }
    closeModal(){
        this.remainingTagShow = false;
    }
    handleUpdateProposal() {
        var payload = '';
        payload =this.oppertunityId;
        let pubsubCmp = this.template.querySelector('.first-event');
        pubsubCmp.timeout = 1000;
        pubsubCmp.publish(payload+' '+'Update Propsal from LWC.')
        /*let pubsubCmp = this.template.querySelector('.proposal-event');
        pubsubCmp.timeout = 1000;
        pubsubCmp.publish(payload);*/
    }

    @api handleChangeStatus(event){
        var status = event.detail.value;
        var payload= '' ;
        if(status != '4'){
            statusUpdate({opportunityID: this.oppertunityId ,status})
            .then((result) => {
                if (result) {
                    this.statusValue = status;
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
            statusUpdate({opportunityID: this.oppertunityId,status})
            .then((result) => {
                if (result) {
                    payload = result.Id + ' ' + result.Meeting_Status__c + ' ' + this.oppertunityId + ' '+result.Meeting_Status__c+' '+result.Meeting_Standing__c+' '+this.isProposal ;
                    let pubsubCmp = this.template.querySelector('.statusChange-event');
                    pubsubCmp.timeout = 1000;
                    pubsubCmp.publish(payload);
                }
            })
        }
    }
    handleReschedule(event){
        let pubsubCmp = this.template.querySelector('.first-event');
        pubsubCmp.timeout = 1000;
        pubsubCmp.publish('RESCHEDULE');
        
    }
    showCancelMeeting = false;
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
        
        cancelFirstMeeting({opportunityID: this.oppertunityId})
        .then((result) => {
            if (result) {
                let pubsubCmp = this.template.querySelector('.first-event');
                pubsubCmp.timeout = 1000;
                pubsubCmp.publish('Fired Event from LWC.')
            }
        })
        this.showCancelMeeting = false;
    }
    handleAddMoreAgent(){
        this.showNewAgent = true;
        this.coAgent.push({ meetingEventId: this.meetingEventId, coAgent: '',cancel: false });
    }
    handleCancel(){
        this.showNewAgent = false;
        this.coAgent = [];
    }
    AddPipelinePropertyClick(){
        var coAgent = this.coAgent;
        coAgent.push({ meetingEventId: this.meetingEventId, coAgent: '',cancel: true });
        this.coAgent = [...coAgent];
    }
    removePipelinePropertyClick(event){
        var ind = parseInt(event.target.dataset.ind);
        var coAgent = this.coAgent;
        var index = 0;
        coAgent.indexOf(ind);
        coAgent.forEach(function(ele) {
            if (index == ind) {
               coAgent.splice(index, 1);
            }
            index++;
        });
        this.coAgent = [...coAgent];
    }
    handleChange(event){
        var coAgent = this.coAgent;
        var ind = event.target.dataset.ind;
        coAgent[ind].coAgent = event.target.value;
        this.coAgent = [...coAgent];
    }
    agentSaved(event) {
        var coAgent = this.coAgent;
        var check = true;
        coAgent.forEach(function(ele) {
            if(ele.coAgent == null || ele.coAgent == ''){
                check = false;
            }

        });
        if(check){
            this.showNewAgent = false;
            saveCoAgent({ meetingId: this.meetingEventId,
                          coAgent:  JSON.stringify(this.coAgent)
                        })
                        .then(result => {
                            if (result) {
                                this.coAgents = result.Co_Agents__r;
                                this.coAgent = [];
                                var payload = '';
                                payload =this.oppertunityId;
                                let pubsubCmp = this.template.querySelector('.first-event');
                                pubsubCmp.timeout = 1000;
                                pubsubCmp.publish(payload+' '+'Update Pipeline Data.')
                            }
                        })
        }
        else{
            const ev = new ShowToastEvent({
                title: 'Error',
                variant: 'Error',
                message: "Co-Agent is required",
            });
            this.dispatchEvent(ev);
        }
        
    }
}