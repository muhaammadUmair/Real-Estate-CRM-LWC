import { LightningElement, wire } from 'lwc';
import { getPicklistValues, getPicklistValuesByRecordType, getObjectInfo } from 'lightning/uiObjectInfoApi';
import Pipeline from '@salesforce/schema/Opportunity';
import Stage from '@salesforce/schema/Opportunity.StageName';

export default class StagePageLayout extends LightningElement {
    something = false;
    recordId = '0061k000009BiP1AAK';


    @wire(getObjectInfo, { objectApiName: Pipeline })

    oppMetadata;

    // now get the industry picklist values

    @wire(getPicklistValues,

        {

            recordTypeId: '$oppMetadata.data.defaultRecordTypeId', 

            fieldApiName: Stage

        }

    )

    stagePicklist;

    // on select picklist value to show the selected value

    handleChange(event) {

        this.value = event.detail.value;
        if(this.value == 'IN ESCROW	') {
            something = true;
        }

    }


}