import { LightningElement, wire,track } from 'lwc';
import { getPicklistValues } from 'lightning/uiObjectInfoApi';
import DISC from '@salesforce/schema/Log_A_Call__c.DISC_Values__c';

export default class TestDisc extends LightningElement {

    @track pickListvalues;
    @track error;
    

    @wire(getPicklistValues, { recordTypeId: '012000000000000AAA', fieldApiName: DISC})
    
    wiredPicklistvalues({ data, error }){
        if(data){
           console.log(`Picklist values are`, data.values);
            this.pickListvalues = data.values;
            this.error = undefined;
        }
        if(error){
            console.log(`Error while fetch Picklist Values ${error}`);
            this.error = error;
            this.pickListvalues = undefined;
        }
    }


    handlePLchange(event){
        var PLvalues = event.detail.value;
        console.log('This is your picklist value : ', PLvalues);
    }

/*
    value = '';

    get options() {
        return [
            { label: 'DOMINANCE', value: 'DOMINANCE' },
            { label: 'INFLUENCE', value: 'INFLUENCE' },
            { label: 'STEADINESS', value: 'STEADINESS' },
            { label: 'CONSCIENTIOUS', value: 'CONSCIENTIOUS' },
        ];
    }*/
}