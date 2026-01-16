import { LightningElement } from 'lwc';
import { hideSpinner, showSpinner } from 'c/util';

const statementCols = [
    { label: "Quarter", fieldName: "PropertyName" },
    { label: "Date Mailed", fieldName: "SeniorDirectorName" },
    { label: 'Director', fieldName: 'SendDate'},
    { label: 'Options', fieldName: 'IsSent'}
  ];

export default class PipelineStatements extends LightningElement {
    statementCols = statementCols;
    toggleBtnClicked = true; //defaulted to false

     // Handles click on the 'Show/hide content' button
     handleToggleClick() {
        this.toggleBtnClicked = !this.toggleBtnClicked; //set to true if false, false if true.
    }

    get cssClass(){
        return this.toggleBtnClicked ? 'toggle-on' : 'toggle-off';
    }
}