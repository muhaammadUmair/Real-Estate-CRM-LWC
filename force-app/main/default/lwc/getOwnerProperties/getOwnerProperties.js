import { LightningElement, api, track, wire } from "lwc";
import getPropertiesByOwnerID from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetPropertiesByOwnerID";
import getReonomyLWCPropertyID from "@salesforce/apexContinuation/ReonomyPropertyDetialsController.getReonomyLWCPropertyID";
import GetCurrentUserProfile from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCurrentUserProfile";
import { hideSpinner, showSpinner } from 'c/util';

const propertyColumns = [
    { label: "Name", fieldName: "pName" },
    //{ label: 'Parcal', fieldName: 'parcal' , fixedWidth: 110},
    {
        label: "GBD",
        type: "button",
        typeAttributes: {
            //iconName: 'utility:note',
            label: "GBD",
            name: "getReonomy",
            title: "editTitle",
            disabled: false,
            value: "test"
        },
        fixedWidth: 100
    },
    {
        label: "Detail",
        type: "button",
        typeAttributes: {
            //iconName: 'utility:note',
            label: "Detail",
            name: "getDetail",
            title: "editTitle",
            disabled: false,
            value: "test"
        },
        fixedWidth: 100
    }
];
export default class GetOwnerProperties extends LightningElement {
    @track ownerProperties;
    @track propertyColumns = propertyColumns;

    @track currentUserProfile;
    @track communitySetting;

    @api
    getOwnerProperties(ProId, CurrentOwnerId, currentProfile, communitySetting) {
        this.currentUserProfile = currentProfile;
        this.communitySetting = communitySetting;
        this.propertyid = ProId;
        this.ownerid = CurrentOwnerId;
        console.log(this.ownerid);
        showSpinner(this);
        getPropertiesByOwnerID({ oid: this.ownerid })
            .then((result) => {
                if (this.ownerProperties) {
                    this.ownerProperties = result;
                } else {
                    this.ownerProperties = result;
                }
                hideSpinner(this);
            })
            .catch((error) => {
                hideSpinner(this);
                console.log(error);
            });
    }
    handlePropertyRowAction(event) {
        const pAction = event.detail.action;
        const row = event.detail.row;
        switch (pAction.name) {
            case "getReonomy":
                row.gbdstatus = "Pending";
                showSpinner(this);
                this.properties.gbdstatus = row.gbdstatus;
                this.properties = [...this.properties];
                getReonomyLWCPropertyID({ pid: row.ID })
                    .then((result) => {
                        if (result == "done") {
                            const evt = new ShowToastEvent({
                                title: "Record Update",
                                message: "GBD is updated",
                                variant: "success",
                                mode: "dismissable"
                            });
                            this.dispatchEvent(evt);
                        } else {
                            const evt = new ShowToastEvent({
                                title: "Something went wrong",
                                message: "Record not Update",
                                variant: "error",
                                mode: "dismissable"
                            });
                            this.dispatchEvent(evt);
                        }
                        hideSpinner(this);
                    })
                    .catch((error) => {
                        hideSpinner(this);
                        console.log(error);
                    });
                break;
            case "getDetail":

                if (this.currentUserProfile == "Partner Community User") {
                    window.open(
                        communitySetting.Account_URL__c + row.ID
                    );

                } else {
                    window.open(
                        '/' + row.ID
                    );
                }

                break;
        }
    }

}