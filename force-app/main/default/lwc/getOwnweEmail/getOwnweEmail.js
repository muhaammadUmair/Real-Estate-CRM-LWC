import { LightningElement, track, api, wire } from 'lwc';
import getOwnerEmails from "@salesforce/apexContinuation/MasterPropertySearchPageController.getOwnerEmails";
import { hideSpinner, showSpinner } from "c/util";

export default class GetLeadSort extends LightningElement {
    @api OwnerID;
    @track ownerid;
    @track origin = 'Manual';
    @track isLoaded = false;
    @track ownerEmails = [];
    loadEmails() {
        showSpinner(this);
        getOwnerEmails({ OwnerID: this.OwnerID }).then((result) => {
            result.forEach(element => {
                if (this.currentUserProfile == "Partner Community User") {
                    element.ownerURL = communitySetting.Account_URL__c + element.Id;

                } else {
                    element.ownerURL = "/" + element.Id;
                }
                var res = element.Owner__r.Name.split(" ");
                console.log('res', res);
                if (res != null) {
                    element.firstName = res[0];
                    console.log('res[0]', res[0]);
                    element.lastName = res[1];
                    console.log('res[0]', res[0]);
                }


            });
            console.log('emailresult', result);
            this.ownerEmails = result;
            hideSpinner(this);
            //this.ownerEmails =  this.dupAccounts.sort(sortBy("Name", 'asc'));

        }).catch((error) => {

        });
    }
    @api
    getOwnerEmails(CurrentOwnerId, currentProfile, communitySetting) {
        this.currentUserProfile = currentProfile;
        this.communitySetting = communitySetting;
        console.log('emailCurrentOwnerId', CurrentOwnerId);
        this.OwnerID = CurrentOwnerId
        this.ownerid = CurrentOwnerId
        if (this.ownerid != null && this.ownerid != '') {
            this.loadEmails();
        }


    }

    @track showForm = false;

    handleClick() {
        this.showForm = !this.showForm;
    }
    handleSuccess() {
        this.showForm = false;
        const selectedEvent = new CustomEvent("emailupdate");
        this.dispatchEvent(selectedEvent);
    }
    @track isFix = false;
    @track isFixClass = '';
    clickFix(event) {
        this.isFix = true;
        this.isFixClass = 'fix-to-left';
        var opid = 'fix';
        console.log('fixx');
        const selectedEvent = new CustomEvent("emailupdate", {
            detail: opid
        });
        this.dispatchEvent(selectedEvent);
        console.log('error');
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
}