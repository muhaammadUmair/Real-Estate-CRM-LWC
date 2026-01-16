import { LightningElement, track, wire, api } from "lwc";
import updatePhoneStatus from "@salesforce/apex/MasterPropertySearchPageController.updatePhoneStatus";
import updatePrimaryPhone from "@salesforce/apex/MasterPropertySearchPageController.updatePrimaryPhone";
import updatePhoneNote from "@salesforce/apex/MasterPropertySearchPageController.updatePhoneNote";
import updatePhoneType from "@salesforce/apex/MasterPropertySearchPageController.updatePhoneType";
import updateAttempt from "@salesforce/apex/MasterPropertySearchPageController.updateAttempt";
import GetCurrentUserProfile from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCurrentUserProfile";
// Import message service features required for publishing and the message channel
//import { publish, MessageContext } from 'lightning/messageService';
//import ChatterFeedMessageChannel from '@salesforce/messageChannel/ChatterFeedMessageChannel__c';

import { hideSpinner, showSpinner } from 'c/util';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { timeDifference } from 'c/util';


export default class GetOwnerPhonesChild extends LightningElement {
    @track isNote
    @track notes = "";
    @track onNoteChange;
    @track externalid;
    @track primaryCheckValue;
    @track phone;
    @track primary = false;
    @track ownerphonelist = "";
    @track propertyid = "";
    @track phoneStatus;
    @track isPhone = false;
    @track isPrimary;
    @track phoneType = "";
    @track attemptDate = "";
    @track showPrimary = true;
    @track user;
    @api accphone;
    @api accind;
    @api ownerlayout;
    //@api ownerlist;
    @track currentupdatedproperty;
    @track showInsert = false;
    @track noteChange = null;
    @track showError = false;
    @track checkStatus = true;
    @track userPhotoURL;
    @track userName;
    @track accHrefUser;
    @track showUser = true;
    @track ownerIds;

    @track currentUserProfile;
    @track communitySetting;

    @api
    ownerPhones(Proid, ownersDetails, currentProfile, communitySetting) {
        this.currentUserProfile = currentProfile;
        console.log("ownerlist???????????????????????????????????????", this.accphone);
        hideSpinner(this);
        this.currentupdatedproperty = Proid;
        if (this.accphone.LastModifiedUser__r != null && this.accphone.LastModifiedUser__r != '') {
            this.showUser = true;
            this.userPhotoURL = this.accphone.LastModifiedUser__r.SmallPhotoUrl
            this.userName = this.accphone.LastModifiedUser__r.Name;
            if (this.currentUserProfile == "Partner Community User") {
                this.accHrefUser = 'https://bigrealestate.force.com/homepage/s/profile/' + this.accphone.LastModifiedUser__r.Id;
            } else {
                this.accHrefUser = '/' + this.accphone.LastModifiedUser__r.Id;
            }


        } else {
            this.showUser = false;
        }
        if (this.accphone.ISPublic__c == true) {
            this.showPrimary = true;
            ////console.log("this.showPrimary", this.showPrimary);
        } else
        if (this.accphone.ISPublic__c == false) {
            this.showPrimary = false;
            ////console.log("this.showPrimary", this.showPrimary);
        }
        if (this.accphone.Attempt_Date__c != null && this.accphone.Attempt_Date__c != '') {
            var current = new Date();
            this.attemptDate = timeDifference(current, new Date(this.accphone.Attempt_Date__c));
        } else {
            this.attemptDate = "";
        }
        if (this.accphone.Phone_Type__c != null && this.accphone.Phone_Type__c != '') {
            this.phoneType = this.accphone.Phone_Type__c;
        } else {
            this.phoneType = "";
        }
        if (this.accphone.Notes__c != null && this.accphone.Notes__c != '') {
            this.notes = this.accphone.Notes__c;
            //console.log("this.notes", this.notes);
        } else {
            this.notes = "";
            //console.log("this.notes", this.notes);
        }
        if (this.accphone.Phone__c != null && this.accphone.Phone__c != '') {
            this.phone = this.accphone.Phone__c;
            this.isPhone = true;
        }
        if (this.accphone.Phone_Status__c != null && this.accphone.Phone_Status__c != '') {
            this.phoneStatus = this.accphone.Phone_Status__c;
        }
        if (this.accphone.Phone_Status__c == "Good") {
            this.primary = true;
        } else {
            this.primary = false;
        }
        if (this.accphone.IsPrimary__c == true) {
            this.primaryCheckValue = '1';
            //console.log("this.primaryCheckValue", this.primaryCheckValue);
        } else {
            this.primaryCheckValue = '0';
            //console.log("this.primaryCheckValue", this.primaryCheckValue);
        }
        if (this.accphone.External_ID__c != null && this.accphone.External_ID__c != '') {
            this.externalid = this.accphone.External_ID__c;
        }
        if (ownersDetails != null && ownersDetails != '') {
            this.ownerIds = ownersDetails;
        }

    }

    /*@wire(MessageContext)
    messageContext;*/

    get Primaryoptions1() {
        return [
            { label: 'Primary', value: "1" }
        ];
    }
    get OwnerPhoneoptions() {
        return [
            { label: "Good", value: "Good" },
            { label: "Bad", value: "Bad" },
            { label: "New", value: "New" }
        ];
    }
    get returnOptions() {
        return [
            { label: "None", value: "None" },
            { label: "Home", value: "Home" },
            { label: "Cell", value: "Cell" },
            { label: "Work", value: "Work" },
            { label: "Spouse", value: "Spouse" },
            { label: "Child", value: "Child" },
            { label: "Relative", value: "Relative" },
            { label: "Agent", value: "Agent" },
            { label: "Management Company", value: "Management Company" },
            { label: "Researched", value: "Researched" }
        ];
    }
    showFeedClick(event) {
        var opid = event.currentTarget.dataset.id;
        console.log(opid, '???opid')
        const selectedEvent = new CustomEvent("feedclick", {
            detail: opid
        });
        this.dispatchEvent(selectedEvent);
        //console.log(opid, '???opid?????')
        //const payload = { recordId: opid };
        //publish(this.messageContext, ChatterFeedMessageChannel, payload);

        /*showSpinner(this);
        setTimeout(
            function() {
                //console.log('this.selectedOwnerID4' + opid)
                this.template.querySelectorAll("c-chatter-feed").forEach((element) => {
                    element.openChatter(opid);
                });
            }.bind(this),
            1000
        );
        hideSpinner(this);*/
    }
    attemptClick(event) {
        var today = new Date();
        //console.log('today' + today);
        updateAttempt({
                ExternalId: this.externalid,
                Today: today
            })
            .catch((error) => {
                //console.log(error);
            });

        setTimeout(
            function() {
                const selectedEvent = new CustomEvent("primaryphonechange", {
                    detail: this.externalid + ',attempt'
                });
                this.dispatchEvent(selectedEvent);

            }.bind(this),
            2000
        );
    }
    @track eventValue;
    handleChangestatus(event) {

        if (this.phoneStatus == "Good") {
            showSpinner(this);
            this.showInsert = true;
            this.phoneStatus = event.detail.value;
            this.checkStatus = false;
        } else {
            if (this.checkStatus == true) {
                this.phoneStatus = event.detail.value;
            }

        }
        //console.log("this.showInsert1", this.showInsert);
        if (this.showInsert == false) {
            this.updateStatus();
            /*setTimeout(
                function() {
                    const selectedEvent = new CustomEvent("primaryphonechange", {
                        detail: 'pprimarychange'
                    });
                    this.dispatchEvent(selectedEvent);

                }.bind(this),
                2000
            );*/
            /*showSpinner(this);
            if (this.currentupdatedproperty != null && this.currentupdatedproperty != '') {
                if (this.phoneStatus == "Good") {
                    this.primary = true;
                } else {
                    this.primary = false;
                }
                //console.log("this.currentupdatedproperty", this.currentupdatedproperty);
                updatePhoneStatus({
                        ExternalId: this.externalid,
                        Status: this.phoneStatus,
                        currentUpdatedProperty: this.currentupdatedproperty
                    }).then((result) => {
                        const ev = new ShowToastEvent({
                            title: 'Phone Status has been ' + this.phoneStatus,
                            variant: 'success',
                            message: this.phoneStatus,
                        });
                        this.dispatchEvent(ev);
                        //this.UpdateMultiSelectOptions(result);
                    })
                    .catch((error) => {
                        const ev = new ShowToastEvent({
                            title: 'Something went wrong',
                            variant: 'error',
                            message: error,
                        });
                        this.dispatchEvent(ev);

                        //console.log(error);
                    });
                this.checkStatus = true;
                
            }*/
        }


        /*//console.log("this.externalid", this.externalid);
        //console.log("this.phoneStatus1", this.phoneStatus);
        //console.log("accind", this.accind);*/
    }
    updateStatus() {
        showSpinner(this);
        if (this.currentupdatedproperty != null && this.currentupdatedproperty != '') {
            if (this.phoneStatus == "Good") {
                this.primary = true;
            } else {
                this.primary = false;
            }
            //console.log("this.currentupdatedproperty", this.currentupdatedproperty);
            updatePhoneStatus({
                    ExternalId: this.externalid,
                    Status: this.phoneStatus,
                    currentUpdatedProperty: this.currentupdatedproperty
                }).then((result) => {
                    const ev = new ShowToastEvent({
                        title: 'Phone Status has been ' + this.phoneStatus,
                        variant: 'success',
                        message: this.phoneStatus,
                    });
                    this.dispatchEvent(ev);
                    hideSpinner(this);
                    //this.UpdateMultiSelectOptions(result);
                })
                .catch((error) => {
                    const ev = new ShowToastEvent({
                        title: 'Something went wrong',
                        variant: 'error',
                        message: error,
                    });
                    this.dispatchEvent(ev);

                    //console.log(error);
                });
            this.checkStatus = true;
            var opid = false;
            setTimeout(
                function() {
                    const selectedEvent = new CustomEvent("primaryphonechange", {
                        detail: 'pprimarychange'
                    });
                    this.dispatchEvent(selectedEvent);

                }.bind(this),
                2000
            );
        }
    }
    handleClosePopup() {
        this.phoneStatus = 'Good';
        this.showInsert = false;
        setTimeout(
            function() {
                const selectedEvent = new CustomEvent("primaryphonechange", {
                    detail: 'pprimarychange'
                });
                this.dispatchEvent(selectedEvent);

            }.bind(this),
            2000
        );
        //this.updateStatus();
        hideSpinner(this);

    }
    handleChangeprimaryphone1(event) {
            this.primaryCheckValue = '1';
            this.isPrimary = event.detail.value;
            updatePrimaryPhone({
                    ExternalId: this.externalid,
                    IsPrimary: this.isPrimary,
                    OwnerId: this.accphone.Owner__c,
                    currentUpdatedProperty: this.currentupdatedproperty
                }).then((result) => {
                    const ev = new ShowToastEvent({
                        title: 'Phone has been set primary',
                        variant: 'success',
                        message: 'Primary.',
                    });
                    this.dispatchEvent(ev);
                    //this.UpdateMultiSelectOptions(result);
                })
                .catch((error) => {
                    const ev = new ShowToastEvent({
                        title: 'Something went wrong',
                        variant: 'error',
                        message: error,
                    });
                    this.dispatchEvent(ev);

                    //console.log(error);
                });
            setTimeout(
                function() {
                    const selectedEvent = new CustomEvent("primaryphonechange", {
                        detail: 'pprimarychange'
                    });
                    this.dispatchEvent(selectedEvent);

                }.bind(this),
                2000
            );

        }
        /*handleChangeNotes(event) {
            //console.log("event.detail", event.detail);
            this.onNoteChange = event.detail.value;
            //console.log("this.onNoteChange", this.onNoteChange);
        }
        handleSaveNotes(event) {
            //console.log("this.onNoteChange", this.onNoteChange);
            updatePhoneNote({
                ExternalId: this.externalid,
                Note: this.onNoteChange,
                currentUpdatedProperty: this.currentupdatedproperty
            })
        }*/
    handleChangePhoneType(event) {
        this.phoneType = event.detail.value;
        console.log("this.phoneType", this.phoneType);
        if (this.phoneType == 'Researched') {
            const ev = new ShowToastEvent({
                title: 'Your are not able to select Researched ',
                variant: 'error'
            });
            this.dispatchEvent(ev);
            this.phoneType = 'None';
            console.log("this.phoneType", this.phoneType);
        } else {
            updatePhoneType({
                ExternalId: this.externalid,
                PhoneType: this.phoneType,
                currentUpdatedProperty: this.currentupdatedproperty
            })
        }

        //console.log("this.phoneType1", this.phoneType);
    }

    handleNoteChnage(event) {
        this.noteChange = event.detail.value;
        //console.log('this.noteChange', this.noteChange);
    }
    handleOnClick() {
        //console.log('this.noteChange', this.noteChange);
        if (this.noteChange != null && this.noteChange != '') {
            //console.log(this.phoneStatus);
            updatePhoneNote({
                ExternalId: this.externalid,
                Note: this.noteChange
            })
            this.showInsert = false;
            this.updateStatus();
            //hideSpinner(this);
        } else if (this.noteChange == null || this.noteChange == '') {
            //console.log('this.noteChange', this.noteChange);
            this.showError = true;
        }
    }
    handleOnClickOK() {
        this.showError = false;
    }

}