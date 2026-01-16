import { LightningElement, api } from 'lwc';
import generateDoc from "@salesforce/apexContinuation/XLSXGenerator.generate";


export default class GenerateAnalysisBtn extends LightningElement {
    @api recordId;
    clickGenerate(event){
        generateDoc({textList:["test"], recordId: this.recordId}).then(result => {}).catch(error => {})
    }
}