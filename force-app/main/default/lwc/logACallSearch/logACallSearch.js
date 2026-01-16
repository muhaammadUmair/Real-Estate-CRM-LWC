import { LightningElement, wire, track } from 'lwc';
import GetLogACallByPropertyOwner from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetLogACallByPropertyOwner";
/*import GetOpp from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetOpp";
import InsertOpp from "@salesforce/apexContinuation/MasterPropertySearchPageController.InsertOpp";
import UpdateOpp from "@salesforce/apexContinuation/MasterPropertySearchPageController.UpdateOpp";*/
import getLogACallSearch from "@salesforce/apexContinuation/MasterPropertySearchPageController.getLogACallSearch";
import { ShowToastEvent } from "lightning/platformShowToastEvent";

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

/*const oppColumns = [{
        label: 'AccountId',
        fieldName: 'AccountId',
        title: "AccountId",
        wrapText: true
    },
    {
        label: 'StageName',
        fieldName: 'StageName',
        title: "StageName",
        wrapText: true
    }

];*/

const columns = [{
        label: "Outcome",
        fieldName: "OutcometURL",
        sortable: true,
        editable: false,
        type: "url",
        typeAttributes: {
            label: { fieldName: "Outcomet" },
            target: "_blank",
            tooltip: { fieldName: "Outcomet" }
        }
    },
    { label: 'Comments', fieldName: 'Commentss' },
    {
        label: "Owner",
        fieldName: "OwnerURL",
        sortable: true,
        editable: false,
        type: "url",
        typeAttributes: {
            label: { fieldName: "Owner" },
            target: "_blank",
            tooltip: { fieldName: "Owner" }
        }
    },
    {
        label: "Property",
        fieldName: "PropertyURL",
        sortable: true,
        editable: false,
        type: "url",
        typeAttributes: {
            label: { fieldName: "Property" },
            target: "_blank",
            tooltip: { fieldName: "Property" }
        }
    },
    { label: 'Created Date', fieldName: 'CreatedDate', type: 'date' }
];

export default class LogACallSearch extends LightningElement {
    @track ownerid = "";
    @track callColumns = callColumns;
    //@track oppColumns = oppColumns;
    @track callList = "";
    @track oppList = "";
    @track genrateError = true;
    @track newLogaCall = true;
    @track logACalls = [];
    @track searchText = '';
    columns = columns;
    /*@wire(getLogACallSearch)
    getLogACallSearch({ error, data }) {
        if (data) {
            this.logACalls = data;
            this.error = undefined;
        } else if (error) {
            this.logACalls = [];
            this.error = error;
        }
    }
    */
    @wire(getLogACallSearch)
    wiredContinuation;
    handleChange(event) {
        this.searchText = event.detail.value;
    }
    onSearch(event) {
        if (this.searchText == null || this.searchText == '') {
            const evt = new ShowToastEvent({
                title: "Enter Comments",
                message: "Enter Comments",
                variant: "error",
                mode: "dismissable"
            });
            this.dispatchEvent(evt);
            return false;
        }
        getLogACallSearch({
                filterText: this.searchText
            })
            .then((result) => {
                this.logACalls = [...result];
                console.log(this.logACalls);
            })
            .catch((error) => {
                this.logACalls = [];
                console.log(error);
            });
    }
    handleCallCreated() {
            console.log('resultOFLOGACALL');
            this.newLogaCall = true;
            console.log('this.newLogaCall' + this.newLogaCall);
            GetLogACallByPropertyOwner({
                    pid: 'a021k00000D8qF1AAJ',
                    oid: '0011k00000k2Rx2AAE'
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
                    } else {
                        this.newLogaCall = false;;
                    }
                })
                .catch((error) => {
                    console.log(error);
                });
        }
        /*handleOppCreated() {
            console.log('resultOFLOGACALL');
            this.newLogaCall = true;
            console.log('this.newLogaCall' + this.newLogaCall);
            GetOpp({})
                .then((result) => {
                    if (result != null) {
                        console.log('resultOFLOGACALL1', result)
                        if (this.opplList) {
                            this.oppList = result;
                        } else {
                            this.oppList = result;
                        }
                    } else {
                        this.newLogaCall = false;
                    }
                })
                .catch((error) => {
                    console.log(error);
                });
            InsertOpp({})
                .then((result) => {
                    if (result != null) {
                        console.log('resultOFLOGACALL12', result)
                    } else {
                        this.newLogaCall = false;
                    }
                })
                .catch((error) => {
                    console.log(error);
                });
            UpdateOpp({})
                .then((result) => {
                    if (result != null) {
                        console.log('resultOFLOGACALL123', result)
                    } else {
                        this.newLogaCall = false;
                    }
                })
                .catch((error) => {
                    console.log(error);
                });

        }*/
}