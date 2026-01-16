import { LightningElement, api, track, wire } from 'lwc';
import getAccountsByPropertyID from "@salesforce/apex/PropertyOwnerController.getAccountsByPropertyID";
import { NavigationMixin } from 'lightning/navigation';
const actions = [
    { label: 'Show Owner Detail', name: 'show_details' },
    
];

const columns = [
    { label: 'Owner Name', fieldName: 'Name' },
    { label: 'Owner Phone', fieldName: 'Phone' },
    { label: 'Owner Email', fieldName: 'Email__c' },
    { type: 'action', typeAttributes: { rowActions: actions, menuAlignment: 'right' } }
 
];
export default class PropertyOwner extends NavigationMixin(LightningElement) {
    @api objectApiName;
    @api recordId;
    @track currenObjectName;
    @track currenRecordId;
    @track ownersList;
    @track error;
    @track selectRecID = '';
    @track showRecData = false;

    @wire(getAccountsByPropertyID,{pid: '$recordId'})
    wiredAccount({ error, data }) {
        if (data) {
            this.ownersList = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.record = undefined;
        }
    }
    
    @track columns = columns;
   
    navigateToObjectHome(event){
        const row = event.detail.row;
        this.selectRecID = row.Id;
        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
                recordId: this.selectRecID,
                objectApiName: 'Account',
                actionName: 'view',
            },
        });
    }
   /*navigateToObjectHome() {
    // Navigate to the account object home page.
    this[NavigationMixin.Navigate]({
        type: 'standard__objectPage',
        attributes: {
            objectApiName: 'Account',
            actionName: 'home'
        }
    });
}*/

   /* async connectedCallback() {
       this.currenRecordId = this.recordId;
        this.currenObjectName = this.objectApiName;
    }*/
}