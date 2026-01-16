import { LightningElement, api, wire, track } from 'lwc';
import GetCurrentUserProfile from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCurrentUserProfile";
// Import message service features required for subscribing and the message channel
/*import {
    subscribe,
    unsubscribe,
    APPLICATION_SCOPE,
    MessageContext
} from 'lightning/messageService';
import ChatterFeedMessageChannel from '@salesforce/messageChannel/ChatterFeedMessageChannel__c';*/

export default class ChatterFeed extends LightningElement {
    @track currentUserProfile;
    /*@wire(GetCurrentUserProfile)
    wiredGetMerketsDetails({ error, data }) {
            GetCurrentUserProfile({})
                .then((result) => {
                    this.currentUserProfile = result;
                })
                .catch((error) => {
                    //console.log(error);
                });
            if (data) {
                this.UpdateMultiSelectOptions(data);
                this.error = undefined;
            } else if (error) {
                this.error = error;
            }
        }*/
    //@wire(MessageContext)
    //messageContext;
    // Encapsulate logic for Lightning message service subscribe and unsubsubscribe
    /*subscribeToMessageChannel() {
        if (!this.subscription) {
            this.subscription = subscribe(
                this.messageContext,
                ChatterFeedMessageChannel,
                (message) => this.handleMessage(message), { scope: APPLICATION_SCOPE }
            );
        }
    }*/
    @track isFixClass = 'slds-hide';
    // Standard lifecycle hooks used to subscribe and unsubsubscribe to the message channel
    /*connectedCallback() {
        this.subscribeToMessageChannel();
    }*/

    // Handler for message received by component
    /*handleMessage(message) {
        this.recId = message.recordId;
        console.log('This.recId ' + this.recId);
        this.clickFix();
    }*/
    @track currentUserProfile;
    @track communitySetting;
    @api recId = '';
    @api
    openChatter(opid, currentProfile, communitySetting) {
        this.currentUserProfile = currentProfile;
        this.communitySetting = communitySetting;
        this.recId = opid;
        console.log('This.recId ' + this.recId);
        this.clickFix();
    }
    get fullUrl() {
        if (this.currentUserProfile == "Partner Community User") {
            return `https://bigrealestate.force.com/homepage/apex/chatterfeed?RecordId=${this.recId}`;
        } else {
            return `/apex/chatterfeed?RecordId=${this.recId}`;
        }

    }
    clickFix() {
        this.isFixClass = 'fix-to-left';
    }
    clickClose() {
        this.isFixClass = 'slds-hide';
    }
}