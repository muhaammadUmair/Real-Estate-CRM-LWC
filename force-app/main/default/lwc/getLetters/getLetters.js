import { LightningElement, track, wire, api } from "lwc";
import GetLettersByPropertyOwner from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetLettersByPropertyOwner";
import { hideSpinner, showSpinner } from 'c/util';
const letterColumns = [
  { label: "Property", fieldName: "PropertyName" },
  { label: "Senior Director", fieldName: "SeniorDirectorName" },
  { label: 'Date', fieldName: 'SendDate'},
  { label: 'Status', fieldName: 'IsSent'}
];


export default class Logacallowners extends LightningElement {
  
  @track letterColumns = letterColumns;
  @track letterList = "";
  @api
  getLetter(ProId, CurrentOwnerId){
    this.propertyid = ProId;
    this.ownerid = CurrentOwnerId;
    this.handleLetter();
  }
  
  handleLetter() {
    showSpinner(this);
    GetLettersByPropertyOwner({
      pid: this.propertyid,
      oid: this.ownerid
    })
      .then((result) => {
        console.log(result);
        this.letterList = result;
        hideSpinner(this);
      })
      .catch((error) => {
        hideSpinner(this);
        console.log(error);
      });
    
  } 
}