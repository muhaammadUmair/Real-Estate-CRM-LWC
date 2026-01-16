import { LightningElement, track, api,wire } from 'lwc';
import myResource from '@salesforce/resourceUrl/PhoneImage';
import getAccountsByID from "@salesforce/apex/PropertyOwnerController.getAccountsByID";
import getMarkStatusResearched from "@salesforce/apexContinuation/PropertyOwnerController.getMarkStatusResearched";
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class OwnerPhoneList extends LightningElement {
    @track imgResource  = myResource;
    @api recordId; 
    @api objectApiName = 'Account';
    @track currentrecordid = this.recordId;
    @track ShowPimary1 = true;
    @track ShowPimary2 = true;
    @track ShowPimary3 = true;
    @track ShowPimary4 = true;
    @track ShowPimary5 = true;
    @track ShowPimary6 = true;
    @track ShowPimary7 = true;
    @track ShowPimary8 = true;
    @track ShowPimary9 = true;
    @track ShowPimary10 = true;
    
    @track value1 = '';
    @track value2 = '';
    @track value3 = '';
    @track value4 = '';
    @track value5 = '';
    @track value6 = '';
    @track value7 = '';
    @track value8 = '';
    @track value9 = '';
    @track value10 = '';
    
    @track phone1 = '';
    @track phone2 = '';
    @track phone3 = '';
    @track phone4 = '';
    @track phone5 = '';
    @track phone6 = '';
    @track phone7 = '';
    @track phone8 = '';
    @track phone9 = '';
    @track phone10 = '';
    
    @track primaryvalue1 = '';
    @track primaryvalue2 = '';
    @track primaryvalue3 = '';
    @track primaryvalue4 = '';
    @track primaryvalue5 = '';
    @track primaryvalue6 = '';
    @track primaryvalue7 = '';
    @track primaryvalue8 = '';
    @track primaryvalue9 = '';
    @track primaryvalue10 = '';

    @track primaryphone = '';
    @track Isprimary = false;;
    @track phone4formatted = '';
    @wire(getMarkStatusResearched)
    wiredContinuation;
    @wire(getAccountsByID,{aid: '$recordId'})
    wiredAccount({ error, data }) {
        if (data) {
            this.phone1 = data.Phone;
            this.phone2 = data.Title_Phone2__c;
            this.phone3 = data.Title_Phone3__c;
            this.phone4 = data.Title_Phone4__c;
            this.phone5 = data.Phone5__c;
            this.phone6 = data.Phone6__c;
            this.phone7 = data.Phone7__c;
            this.phone8 = data.Phone8__c;
            this.phone9 = data.Phone9__c;
            this.phone10 = data.Phone10__c;
            this.value1 = data.Phone_1_Status__c;
            this.value2 = data.Phone_2_Status__c;
            this.value3 = data.Phone_3_Status__c;
            this.value4 = data.Phone_4_Status__c;
            this.value5 = data.Phone_5_Status__c;
            this.value6 = data.Phone_6_Status__c;
            this.value7 = data.Phone_7_Status__c;
            this.value8 = data.Phone_8_Status__c;
            this.value9 = data.Phone_9_Status__c;
            this.value10 = data.Phone_10_Status__c;
            this.Isprimary = data.IsPrimary__c;
            this.primaryphone = data.Primary_Phone__c;
            console.log(this.primaryphone + 'primary phone');
            console.log("data "+data );
            if(this.value1 == 'Bad' || this.value1 == 'Unknown'){
                this.ShowPimary1 = false;
            }
            if(this.value2 == 'Bad' || this.value2 == 'Unknown'){
                this.ShowPimary2 = false;
            }
            if(this.value3 == 'Bad' || this.value3 == 'Unknown'){
                this.ShowPimary3 = false;
            }
            if(this.value4 == 'Bad' || this.value4 == 'Unknown'){
                this.ShowPimary4 = false;
            }
            if(this.value5 == 'Bad' || this.value5 == 'Unknown'){
                this.ShowPimary5 = false;
            }
            if(this.value6 == 'Bad' || this.value6 == 'Unknown'){
                this.ShowPimary6 = false;
            }
            if(this.value7 == 'Bad' || this.value7 == 'Unknown'){
                this.ShowPimary7 = false;
            }
            if(this.value8 == 'Bad' || this.value8 == 'Unknown'){
                this.ShowPimary8 = false;
            }
            if(this.value9 == 'Bad' || this.value9 == 'Unknown'){
                this.ShowPimary9 = false;
            }
            if(this.value10 == 'Bad' || this.value10 == 'Unknown'){
                this.ShowPimary10 = false;
            }
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.record = undefined;
        }
    }
    
    handleOnLoad() {
        
    }
    handleChangeprimaryphone(event) {
        console.log("label");
        console.log(event.target.label);       
        this.primaryphone = event.detail.value;
        this.Isprimary = true;
    }
    handleChangestatus1(event) {
        this.value1 = event.detail.value;
        if(this.value1 == 'Bad' || this.value1 == 'Unknown'){
            this.ShowPimary1 = false;
        }else{
            this.ShowPimary1 = true;
        }
        
    }
    handleChangestatus2(event) {
        this.value2 = event.detail.value;
        if(this.value2 == 'Bad' || this.value2 == 'Unknown'){
            this.ShowPimary2 = false;
        }else{
            this.ShowPimary2 = true;
        }
        
    }
    handleChangestatus3(event) {
        this.value3 = event.detail.value;
        if(this.value3 == 'Bad' || this.value3 == 'Unknown'){
            this.ShowPimary3 = false;
        }else{
            this.ShowPimary3 = true;
        }
        
    }
    handleChangestatus4(event) {
        this.value4 = event.detail.value;
        if(this.value4 == 'Bad' || this.value4 == 'Unknown'){
            this.ShowPimary4 = false;
        }else{
            this.ShowPimary4 = true;
        }
        
    }
    handleChangestatus5(event) {
        this.value5 = event.detail.value;
        if(this.value5 == 'Bad' || this.value5 == 'Unknown'){
            this.ShowPimary5 = false;
        }else{
            this.ShowPimary5 = true;
        }
        
    }
    handleChangestatus6(event) {
        this.value6 = event.detail.value;
        if(this.value6 == 'Bad' || this.value6 == 'Unknown'){
            this.ShowPimary6 = false;
        }else{
            this.ShowPimary6 = true;
        }
        
    }
    handleChangestatus7(event) {
        this.value7 = event.detail.value;
        if(this.value7 == 'Bad' || this.value7 == 'Unknown'){
            this.ShowPimary7 = false;
        }else{
            this.ShowPimary7 = true;
        }
    }
    handleChangestatus8(event) {
        this.value8 = event.detail.value;
        if(this.value8 == 'Bad' || this.value8 == 'Unknown'){
            this.ShowPimary8 = false;
        }else{
            this.ShowPimary8 = true;
        }
        
    }
    handleChangestatus9(event) {
        this.value9 = event.detail.value;
        if(this.value9 == 'Bad' || this.value9 == 'Unknown'){
            this.ShowPimary9 = false;
        }else{
            this.ShowPimary9 = true;
        }
        
    }
    handleChangestatus10(event) {
        this.value10 = event.detail.value;
        if(this.value10 == 'Bad' || this.value10 == 'Unknown'){
            this.ShowPimary10 = false;
        }else{
            this.ShowPimary10 = true;
        }       
    }

    get options1() {
        return [
            { label: 'Good', value: 'Good' },
            { label: 'Bad', value: 'Bad' },
            { label: 'Unknown', value: 'Unknown' }
        ];
    }

    get options2() {
        return [
            { label: 'Good', value: 'Good' },
            { label: 'Bad', value: 'Bad' },
            { label: 'Unknown', value: 'Unknown' }
        ];
    }

    get options3() {
        return [
            { label: 'Good', value: 'Good' },
            { label: 'Bad', value: 'Bad' },
            { label: 'Unknown', value: 'Unknown' }
        ];
    }

    get options4() {
        return [
            { label: 'Good', value: 'Good' },
            { label: 'Bad', value: 'Bad' },
            { label: 'Unknown', value: 'Unknown' }
        ];
    }

    get options5() {
        return [
            { label: 'Good', value: 'Good' },
            { label: 'Bad', value: 'Bad' },
            { label: 'Unknown', value: 'Unknown' }
        ];
    }

    get options6() {
        return [
            { label: 'Good', value: 'Good' },
            { label: 'Bad', value: 'Bad' },
            { label: 'Unknown', value: 'Unknown' }
        ];
    }

    get options7() {
        return [
            { label: 'Good', value: 'Good' },
            { label: 'Bad', value: 'Bad' },
            { label: 'Unknown', value: 'Unknown' }
        ];
    }

    get options8() {
        return [
            { label: 'Good', value: 'Good' },
            { label: 'Bad', value: 'Bad' },
            { label: 'Unknown', value: 'Unknown' }
        ];
    }

    get options9() {
        return [
            { label: 'Good', value: 'Good' },
            { label: 'Bad', value: 'Bad' },
            { label: 'Unknown', value: 'Unknown' }
        ];
    }

    get options10() {
        return [
            { label: 'Good', value: 'Good' },
            { label: 'Bad', value: 'Bad' },
            { label: 'Unknown', value: 'Unknown' }
        ];
    }

    

    get Primaryoptions1() {
        return [
            { label: ' Primary', value: this.phone1 }
        ];
    }

    get Primaryoptions2() {
        return [
            { label: ' Primary', value: this.phone2 }
        ];
    }

    get Primaryoptions3() {
        return [
            { label: ' Primary', value: this.phone3 }
        ];
    }

    get Primaryoptions4() {
        return [
            { label: ' Primary', value: this.phone4 }
        ];
    }

    get Primaryoptions5() {
        return [
            { label: ' Primary', value: this.phone5 }
        ];
    }

    get Primaryoptions6() {
        return [
            { label: ' Primary', value: this.phone6 }
        ];
    }

    get Primaryoptions7() {
        return [
            { label: ' Primary', value: this.phone7 }
        ];
    }

    get Primaryoptions8() {
        return [
            { label: ' Primary', value: this.phone8 }
        ];
    }

    get Primaryoptions9() {
        return [
            { label: ' Primary', value: this.phone9 }
        ];
    }

    get Primaryoptions10() {
        return [
            { label: ' Primary', value: this.phone10 }
        ];
    }
    get getrecordId() {
        return this.recordId;
    }

    handleSuccess(event){
        const ev = new ShowToastEvent({
            title: 'Phone Updated',
            variant:'success',
            message: 'Phone Updated successfully.',
        });
        this.dispatchEvent(ev);       
    }

    markStatusResearched(event){
        console.log(event.target);
        getMarkStatusResearched({ownerID: this.recordId})
        .then((result) => {
            const ev = new ShowToastEvent({
                title: 'Status is updated',
                variant:'success',
                message: 'Status is updated.',
            });
            this.dispatchEvent(ev);
            //this.UpdateMultiSelectOptions(result);
        })
        .catch((error) => {
            const ev = new ShowToastEvent({
                title: 'Something went wrong',
                variant:'error',
                message: error,
            });
            this.dispatchEvent(ev);
            
            console.log(error);
        });
    }
}