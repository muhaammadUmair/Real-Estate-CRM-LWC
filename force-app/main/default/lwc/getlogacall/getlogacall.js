import { LightningElement, track, wire, api } from "lwc";
import GetOwnerDetail from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetOwnerDetail";
import GetLogACallByPropertyOwner from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetLogACallByPropertyOwner";
import { hideSpinner, showSpinner } from 'c/util';
import GetEmailTemplates from "@salesforce/apex/MasterPropertySearchPageController.GetEmailTemplates";
import GetPropertyName from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetPropertyName";
import GetUser from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetUser";
import GetCurrentUser from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCurrentUser";
import letterPreview from "@salesforce/apexContinuation/MasterPropertySearchPageController.letterPreview";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import { submitLog } from 'c/logacallShared';

const callColumns = [{
        label: "Outcome",
        fieldName: "url__c",
        type: "url",
        sortable: true,
        typeAttributes: {
            label: { fieldName: "Outcome__c" },
            target: "_blank",
            tooltip: { fieldName: "Outcome__c" }
        }
    },
    { label: "Created Date", fieldName: "createddate__c" },
    {
        label: 'Comment',
        fieldName: 'Comments__c',
        title: "Comments__c",
        wrapText: true
    }

];


export default class Logacallowners extends LightningElement {
    @api logacallProgress = false;
    @api selectedpropertyid;
    @track ownerid = "";
    @track callColumns = callColumns;
    @track callList = "";
    @track genrateError = true;
    @track newLogaCall = true;
    @api
    getLogaCallsOnly(ProId, CurrentOwnerId) {
        this.propertyid = ProId;
        this.ownerid = CurrentOwnerId;
        //console.log("Child c-getlogacall");

        this.handleCallCreated();
    }
    handleCallCreated() {
        this.newLogaCall = true;
        showSpinner(this);
        GetLogACallByPropertyOwner({
                pid: this.propertyid,
                oid: this.ownerid
            })
            .then((result) => {
                console.log('resultOFLOGACALL', result)
                if (result != null) {
                    console.log('resultOFLOGACALL1', result)
                    if (this.callList) {
                        this.callList = result;
                    } else {
                        this.callList = result;
                    }
                    hideSpinner(this);
                    //this.openCallModal();
                } else {
                    this.newLogaCall = false;

                    hideSpinner(this);
                }
                /*else {
                                   console.log('resultOFLOGACALL2', result)
                                   console.log('genrateError', this.genrateError)
                                   if (this.genrateError == true) {
                                       const evt = new ShowToastEvent({
                                           title: "Something went wrong. Please try again.",
                                           message: "",
                                           variant: "error",
                                           mode: "dismissable"
                                       });
                                       this.dispatchEvent(evt);
                                       this.genrateError = false;
                                       setTimeout(
                                           function() {
                                               console.log('genrateError', this.genrateError)
                                               this.genrateError = true;
                                           }.bind(this),
                                           4000
                                       );
                                   }


                                   hideSpinner(this);
                               }*/
            })
            .catch((error) => {
                hideSpinner(this);
                console.log(error);
            });
    }
    handleCallCreated1() {
        this.handleCallCreated();
    }

}