import { LightningElement, track, wire, api } from "lwc";
import Getletter from "@salesforce/apex/LetterController.Getletter";
import GetFilteredLetter from "@salesforce/apexContinuation/LetterController.GetFilteredLetter";
import ChangeSent from "@salesforce/apexContinuation/MasterPropertySearchPageController.ChangeSent";

export default class Letterhead extends LightningElement {
    @track letterList = [];
    @track error;
    @track checkboxcheck = false;
    @track filterSent = false;

    @wire(GetFilteredLetter)
    wireGetFilteredLetter;
    @wire(Getletter)
    wiredAccount({ error, data }) {

        GetFilteredLetter({ isSent: false }).then((result) => {
                this.letterList = result;

            })
            .catch((error) => {
                console.log(error);
            });
        this.error = undefined;

    }

    handleClick(event) {
        const accInd = event.target.name;
        //const accInd = parseInt(event.target.label);
        console.log("this.primary1" + accInd);

        window.open("https://bigrealestate--c.visualforce.com/apex/ParamentPDF?letterid=" + accInd); /* "https://bigrealestate--c.visualforce.com/apex/ParamentPDF?letterid=" + accInd);*/
        /*window.open(
            "https://bigrealestate--developerp--c.visualforce.com/apex/ParamentPDF?letterid=" +
            accInd
          );*/
    }
    handleClickEdit(event) {
        const accInd = event.target.name;
        //const accInd = parseInt(event.target.label);
        console.log("this.primary1" + accInd);
        window.open("/lightning/r/Letter_Email__c/" + accInd + "/view" /* "https://bigrealestate.lightning.force.com/lightning/r/Letter_Email__c/" + accInd + "/view"*/ );
    }
    handlecheckchange(event) {
        const accInd = parseInt(event.target.name);
        var thisletter = this.letterList[accInd];
        ChangeSent({ leid: thisletter.Id });

    }
    handleFilterSend(event) {
        this.filterSent = !this.filterSent;
        GetFilteredLetter({ isSent: this.filterSent }).then((result) => {
                this.letterList = result;

            })
            .catch((error) => {
                console.log(error);
            });
    }
}