import { LightningElement, track, wire } from 'lwc';
import getResearchedAcc from '@salesforce/apexContinuation/ResearchPage.getResearchedAcc';
import changeOwnerStatus from '@salesforce/apexContinuation/ResearchPage.changeOwnerStatus';
import getPhone from '@salesforce/apexContinuation/ResearchPage.getPhone';
import getEmails from '@salesforce/apexContinuation/ResearchPage.getEmails';
import getNotes from '@salesforce/apexContinuation/ResearchPage.getNotes';
import ChangeSent from '@salesforce/apexContinuation/ResearchPage.ChangeSent';
import GetFilteredPhones from '@salesforce/apexContinuation/ResearchPage.GetFilteredPhones';

//import fetchDataHelper from './fetchDataHelper';
const columns = [
    { label: 'Phone', fieldName: 'Phone__c', type: 'phone' },
    { label: 'Status', fieldName: 'Phone_Status__c' },
    { label: 'Type', fieldName: 'Phone_Type__c' }
];
const emailColumns = [
    { label: 'Email', fieldName: 'Email__c' },
    { label: 'Notes', fieldName: 'Notes__c' },
    { label: 'Type', fieldName: 'Email_Type__c' }
];
const noteColumns = [
    { label: 'Note', fieldName: 'Content__c' },
    /*{ label: 'Notes', fieldName: 'Notes__c' },
    { label: 'Type', fieldName: 'Email_Type__c' }*/
];
export default class DatatableWithInlineEdit extends LightningElement {

    @track data = [];
    @track emailData = [];
    @track noteData = [];
    @track columns = columns;
    @track emailColumns = emailColumns;
    @track noteColumns = noteColumns;
    @track ownersList = [];
    @track isLoaded = false;
    @track showInsertEmail = false;
    @track showInsertNote = false;
    @track showInsert = false;
    @track isPublic = true;
    @track origin = 'Individual';
    @track EmailOrigin = 'Individual';
    @track proId = '';
    @track Name;
    @track externalID;
    @track phone;
    @track phoneStatus = 'New';
    @track phoneType = 'Researched';
    /*@wire(getResearchedAcc)
    wiredSave({ error, data }) {
        if (data) {
            if (data != null && data > 0) {
                data.forEach((each) => {
                    each.Researched = false;
                });
                this.ownersList = data;
                console.log("this.ownersList", this.ownersList)
            }
            this.error = undefined;
        } else if (error) {
            this.error = error;
        }
    }*/
    loadAccounts() {
        console.log("this.ownersList", this.ownersList)
        console.log("this.filterSent", this.filterSent)
        GetFilteredPhones({ isSent: this.filterSent, pageNo: this.offset })
            .then((result) => {
                console.log("result", result)
                if (result != null && result.length > 0) {
                    this.ownersList = result;
                    console.log("result", result)
                    console.log("this.ownersList", this.ownersList)
                } else if (result == null || result.length == 0) {
                    this.ownersList = '';
                    console.log("result", result)
                    console.log("this.ownersList", this.ownersList)
                }
            })
            .catch((error) => {
                console.log(error);
                this.ownersList = '';
            });
        /*getResearchedAcc()
            .then((result) => {
                if (result != null && result.length > 0) {
                    result.forEach((each) => {
                        each.Researched = false;
                    });
                    this.ownersList = result;
                }
            })
            .catch((error) => {});*/
    }
    handleCallCreated1(event) {
        this.phone = '';
        const inputFields = this.template.querySelectorAll(
            '.phone'
        );
        if (inputFields) {
            inputFields.forEach(field => {
                field.reset();
            });
        }
        getPhone({ aid: this.ownerid })
            .then((result) => {
                if (result != null && result.length > 0) {
                    this.data = result;
                    console.log("data", this.data)
                }
            })
            .catch((error) => {});
    }

    handleNoteCreated() {
        getEmails({ aid: this.ownerid })
            .then((result) => {
                if (result != null && result.length > 0) {
                    this.dataEmail = result;
                    console.log("data", this.dataEmail)
                }
            })
            .catch((error) => {});
    }
    handleNewClick(event) {
        this.data = [];
        var selectedRow = this.ownersList[event.currentTarget.dataset.ind];
        console.log("this.ownersList[accInd].Id", selectedRow.Title_Owner__c);
        this.showInsert = true;
        selectedRow.Researched = false;
        this.ownerid = selectedRow.Title_Owner__c;
        getPhone({ aid: this.ownerid })
            .then((result) => {
                if (result != null && result.length > 0) {
                    this.data = result;
                    console.log("data", this.data)
                }
            })
            .catch((error) => {});

    }
    handleNewEmailClick(event) {
        this.data = [];
        var selectedRow = this.ownersList[event.currentTarget.dataset.ind];
        this.showInsertEmail = true;
        selectedRow.Researched = false;
        this.ownerid = selectedRow.Title_Owner__c;
        getEmails({ aid: this.ownerid })
            .then((result) => {
                if (result != null && result.length > 0) {
                    this.emailData = result;
                } else {
                    this.emailData = '';
                }
            })
            .catch((error) => {});

    }

    handleNewNoteClick(event) {
        this.data = [];
        var selectedRow = this.ownersList[event.currentTarget.dataset.ind];
        this.showInsertNote = true;
        selectedRow.Researched = false;
        this.proId = selectedRow.Id;
        this.ownerid = selectedRow.Title_Owner__c;
        getNotes({ aid: this.ownerid, ProId: selectedRow.Id })
            .then((result) => {
                if (result != null && result.length > 0) {
                    this.noteData = result;

                }
            })
            .catch((error) => {});

    }
    handleChangeStatus(event) {
        var selectedRow = this.ownersList[event.currentTarget.dataset.ind];
        selectedRow.Researched = true;
        console.log("selectedRow.Title_Owner__c", selectedRow.Title_Owner__c);
        this.ownerid = selectedRow.Title_Owner__c;
        changeOwnerStatus({ aid: this.ownerid })
    }
    handleClosePopup() {
        this.showInsert = false;
    }
    handleCloseEmailPopup() {
        this.showInsertEmail = false;
    }
    handleCloseNotePopup() {
        this.showInsertNote = false;
    }

    handlePhoneChange(event) {
        this.Name = event.detail.value;
        this.externalID = this.ownerid + ' ' + this.Name;
        console.log('this.externalID', this.externalID)
    }
    renderedCallback() {
        console.log("result1")
        if (this.isLoaded == false) {
            console.log("result2")
            this.isLoaded = true;
            this.filterSent = false;
            this.loadAccounts();
        }
    }
    handleFilterSend(event) {
        this.filterSent = !this.filterSent;
        this.offset = 0;
        this.displayPageNo = 1;
        this.isPreviousShow = false;
        console.log("this.filterSent1", this.filterSent)
        GetFilteredPhones({ isSent: this.filterSent, pageNo: this.offset }).then((result) => {
                console.log("result", result)
                if (result != null && result.length > 0) {
                    this.ownersList = result;
                    console.log("result", result)
                    console.log("this.ownersList", this.ownersList)
                } else if (result == null || result.length == 0) {
                    this.ownersList = '';
                    console.log("result", result)
                    console.log("this.ownersList", this.ownersList)
                }

            })
            .catch((error) => {
                console.log(error);
            });
    }
    handlecheckchange(event) {
        var selectedRow = this.ownersList[event.currentTarget.dataset.ind];
        this.ownerid = selectedRow.Title_Owner__c;
        console.log(this.ownerid, 'this.ownerid');
        ChangeSent({ leid: this.ownerid });
        changeOwnerStatus({ aid: this.ownerid })
    }

    @track displayPageNo = 1;
    @track isPreviousShow = false;
    @track showData1 = true;
    @track showData2 = false;
    @track offset = 0;
    nextPage() {
        this.showData2 = true;
        this.offset++;
        this.loadAccounts();
        this.displayPageNo++;
        this.isPreviousShow = true;

    }
    previousPage() {
        this.showData1 = true;
        console.log("this.offset", this.offset);

        if (this.offset >= 1) {

            if (this.offset == 1) {
                console.log("this.offset2", this.offset);
                this.offset -= 1;
                this.displayPageNo--;
                this.loadAccounts();
                this.isPreviousShow = false;
            } else if (this.offset >= 1) {
                console.log("this.offset1", this.offset);
                this.offset--;
                this.loadAccounts();
                this.displayPageNo--;
                this.isPreviousShow = true;
            }
        }

    }
}