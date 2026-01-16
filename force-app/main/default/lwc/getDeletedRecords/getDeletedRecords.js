import { LightningElement, track, wire, api } from 'lwc';
import getDeletedRecords from "@salesforce/apex/GetDeletedRecords.getDeletedRecords";
import getDeletedRecordsByOwnerID from "@salesforce/apex/GetDeletedRecords.getDeletedRecordsByOwnerID";

//Setting up coumns for table
const deletedColumns = [
    { label: "Owner Name", fieldName: "Owner_Name__c" },
    { label: "Name", fieldName: "Name" },
    { label: "Comments", fieldName: "Comments__c" },
    { label: "Outcome", fieldName: "Outcome__c" },
    { label: "Deletion Date", fieldName: "LastModifiedDate" }    
];

export default class GetDeletedRecods extends LightningElement {
    @track deletedColumns = deletedColumns;
    @track deletedRecords = '';
    @api ownerID;

    //Method used to get the deleted records from Log_a_call object
    @wire(getDeletedRecords)
    wiredgetDeletedRecords({ error, data }) {
        if (data) {
            this.deletedRecords = data;
        } else if (error) {
            this.error = error;
        }
    }

    //Method used to get the deleted records by owner name from Log_a_call object
    @api 
    getRecordsByOwner(oID) {
        this.ownerID = oID;
        getDeletedRecordsByOwnerID({ownerID: this.ownerID}).then((result) => {
            this.deletedRecords = result;
        })
        .catch((error) => {
            console.log(error);
        });
    }
    
}