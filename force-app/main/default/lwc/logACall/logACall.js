import { LightningElement, track, api } from 'lwc';

export default class LogACall extends LightningElement {
    @api recordId;
    @api objectApiName;
    @track LogACallID;
    @track isShowForm = false;
    @track AccountID = "";
    @track PropertyID = "";
    @track LogCallAValue = 'Open';
    @track PotentialMotivationtoSellValue = '';
    @track LookingforValue = '';
    @track BuyerLocationValue = '';
    areDetailsVisible = false;
    connectedCallback() {
        
        if(this.objectApiName == "Account"){
            this.AccountID = this.recordId;
        }
        if(this.objectApiName == "Property__c"){
            this.PropertyID = this.recordId;
        }
    }
    handleCallCreated(event) {
        this.LogACallID = event.detail.id;
        this.isShowForm = false;
    }

    handleClick(event) {
        console.log("this.isShowForm " + this.isShowForm);
        this.isShowForm = true;
    }
    handleChange(event) {
        if(event.detail.value === 'Left Message')
        {
            this.areDetailsVisible = true;
        }
        else if(event.detail.value === 'Follow up')
        {
            this.areDetailsVisible = true;
        }
        else if(event.detail.value === 'Meaningful Discussion')
        {
            this.areDetailsVisible = true;
        }
        else if(event.detail.value === 'Open')
        {
            this.areDetailsVisible = false;
        }
        else if(event.detail.value === 'Unreachable w/ Provided Info')
        {
            this.areDetailsVisible = false;
        }
    }
}