import { LightningElement, wire, track } from 'lwc';
import getDuplicatAccounts from "@salesforce/apexContinuation/MergeRecords.getDuplicatAccounts";
import mergeSelectedRecords from "@salesforce/apexContinuation/MergeRecords.mergeSelectedRecords";
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { hideSpinner, showSpinner, sortBy } from 'c/util';

import GetCurrentUserProfile from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCurrentUserProfile";
import GetCommunitySetting from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCommunitySetting";


export default class MergeOwners extends LightningElement {
    @track error;
    @track dupAccounts;
    @track isLoaded = false;
    @track pageNo = 0;
    @track displayPageNo = 1;
    @track isPreviousShow = false;

    @track currentUserProfile;
    @wire(GetCurrentUserProfile)
    wiredGetCurrentUserProfile({ error, data }) {
        GetCurrentUserProfile({})
            .then((result) => {
                this.currentUserProfile = result;
            })
            .catch((error) => {
                //console.log(error);
            });
    }
    @track communitySetting;
    @wire(GetCommunitySetting)
    wiredGetCommunitySetting({ error, data }) {
            GetCommunitySetting({})
                .then((result) => {
                    this.communitySetting = result;
                })
                .catch((error) => {
                    //console.log(error);
                });
        }
        /*@wire(getDuplicatAccounts)
        wiredGetDuplicatAccounts1({ error, data }) {
                
            if(data){
                this.dupAccounts = data;
                console.log(this.dupAccounts);
                
            }else if(error){
                this.error = undefined;
            }
            
            
        }*/
    loadAccounts() {
        getDuplicatAccounts({ pageNo: this.pageNo }).then((result) => {
            var pInd = 0;
            result.forEach(element => {
                var cInd = 0;
                element.forEach(ele => {
                    ele.MergBox = [{ label: 'Master', value: ele.Id }];
                    ele.ownerURL = "/" + ele.Id;
                    if (this.currentUserProfile == "Partner Community User") {
                        ele.ownerURL = communitySetting.Account_URL__c + ele.Id;
                    } else {
                        ele.ownerURL = '/' + ele.Id;
                    }
                    ele.variant = 'neutral';
                    ele.Ind = pInd + '-' + cInd;
                    ele.isSelected = false;
                    ele.isParentSelected = false;
                    cInd++;
                });
                element.Name = element[0].BillingStreet;
                element.SelectedParent = '';
                pInd++;
            });

            this.dupAccounts = result;
            this.dupAccounts = this.dupAccounts.sort(sortBy("Name", 'asc'));
        }).catch((error) => {

        });
    }
    renderedCallback() {
        if (this.isLoaded == false) {
            this.isLoaded = true;
            this.loadAccounts();
        }


    }
    handleChildClick(event) {
        var inde = event.target.dataset.ind;
        var indexes = inde.split('-');
        var isSelected = this.dupAccounts[parseInt(indexes[0])][parseInt(indexes[1])].isSelected;
        if (isSelected) {
            this.dupAccounts[parseInt(indexes[0])][parseInt(indexes[1])].isSelected = false;
            this.dupAccounts[parseInt(indexes[0])][parseInt(indexes[1])].variant = 'neutral';
        } else {
            this.dupAccounts[parseInt(indexes[0])][parseInt(indexes[1])].isSelected = true;
            this.dupAccounts[parseInt(indexes[0])][parseInt(indexes[1])].variant = 'brand';
        }

    }
    handleParentClick(event) {
        var inde = event.target.dataset.ind;
        var indexes = inde.split('-');

        var rID = event.target.dataset.recordid;
        this.dupAccounts[parseInt(indexes[0])].SelectedParent = rID;

        this.dupAccounts.forEach(element => {
            element.forEach(ele => {
                ele.isParentSelected = false;

            });

        });
        this.dupAccounts[parseInt(indexes[0])][parseInt(indexes[1])].isSelected = false;
        this.dupAccounts[parseInt(indexes[0])][parseInt(indexes[1])].variant = 'neutral';
        this.dupAccounts[parseInt(indexes[0])][parseInt(indexes[1])].isParentSelected = true;
    }
    handleMergeClick(event) {
        var ind = event.target.dataset.ind;
        var childRecordsID = [];
        var parentRecordID = '';
        this.dupAccounts[parseInt(ind)].forEach(ele => {
            if (ele.isSelected) {
                childRecordsID.push(ele.Id);
            }

            if (ele.isParentSelected) {
                parentRecordID = ele.Id;
            }


        });
        console.log("childRecordsID ", childRecordsID);
        console.log("parentRecordID ", parentRecordID);
        if (childRecordsID.length == 0) {
            const ev = new ShowToastEvent({
                title: 'Required Copy Record',
                variant: 'error',
                message: 'Please select atleast one record for copy',

            });
            this.dispatchEvent(ev);
            return null;
        }
        if (parentRecordID == '') {
            const ev = new ShowToastEvent({
                title: 'Required Master Record',
                variant: 'error',
                message: 'Please select Master Record',

            });
            this.dispatchEvent(ev);
            return null;
        }
        showSpinner(this);
        //Merge Records
        mergeSelectedRecords({ parentRecordID: parentRecordID, childRecordsID: childRecordsID }).then((result) => {
            hideSpinner(this);
            this, loadAccounts();
            const ev = new ShowToastEvent({
                title: 'Records are merged',
                variant: 'success',
                message: 'Records are merged',

            });
            this.dispatchEvent(ev);
        }).catch((error) => {
            console.log('error ', error);
        })

    }

    nextPage() {
        this.pageNo++;
        this.displayPageNo++;
        this.isPreviousShow = true;
        this.loadAccounts();
    }
    previousPage() {
        if (this.pageNo > 0) {
            this.pageNo--;
            this.displayPageNo--;
            this.isPreviousShow = true;
            this.loadAccounts();
        }
        if (this.pageNo == 0) {
            this.isPreviousShow = false;
        }

    }
}