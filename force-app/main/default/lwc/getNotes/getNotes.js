import { LightningElement, track, wire, api } from "lwc";
import getNotesByPropertyID from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetNotesByPropertyID";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import NOTE_OBJECT from "@salesforce/schema/Note__c";
import { hideSpinner, showSpinner } from 'c/util';

const noteActions = [
  { label: "Edit", name: "edit_note" },
  { label: "Delete", name: "delete" }
];

const noteColumns = [
  {
    label: "Title",
    fieldName: "url__c",
    type: "url",
    sortable: true,
    typeAttributes: {
      label: { fieldName: "Name" },
      target: "_blank",
      tooltip: { fieldName: "Name" }
    }
  },
  // { label: 'Title', fieldName: 'Name' },
  { label: "Content", fieldName: "Content__c" },
  {
    type: "action",
    typeAttributes: { rowActions: noteActions, menuAlignment: "right" }
  }
];

export default class Logacallowners extends LightningElement {
  @api selectedpropertyid;
  @track ownerid;
  @track propertyid;
  @track noteColumns = noteColumns;
  @track noteID = "";
  @track notesList = "";
  @track newNoteForm = false;
  noteObject = NOTE_OBJECT;
  @wire(getNotesByPropertyID)
  wiredContinuation;
  @wire(getNotesByPropertyID)
  wiredContinuation;

  @api
  getNotes(ProId, CurrentOwnerId){
  
    this.propertyid = ProId;
    this.ownerid = CurrentOwnerId;
    //console.log("this.propertyid1"+this.propertyid);
    //console.log("this.ownerid2"+this.ownerid);
    this.handleNoteCreated();
  }
  handleNoteCreated(){
    //console.log("this.propertyid3"+this.propertyid);
    //console.log("this.ownerid4"+this.ownerid);
    showSpinner(this);
    getNotesByPropertyID({ pid: this.ownerid })
      .then((result) => {
        //console.log(result);
        if (this.notesList) {
          this.notesList = result;;
        } else {
          this.notesList = result;
        }
        hideSpinner(this);
      })
      .catch((error) => {
        hideSpinner(this);
        console.log(error);
      });
  }


  handleNoteRowAction(event) {
    const nAction = event.detail.action;
    const row = event.detail.row;
    switch (nAction.name) {
      case "edit_note":
        this.noteID = row.Id;
        this.noteListShow = false;
        this.editNoteForm = true;
        this.newNoteForm = false;
        break;
    }
  }

  openNewNote() {
    this.noteListShow = false;
    this.editNoteForm = false;
    this.newNoteForm = true;
  }
}