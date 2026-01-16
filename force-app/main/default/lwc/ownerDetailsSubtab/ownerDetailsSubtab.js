import { LightningElement, track, wire, api } from "lwc";

export default class OwnerDetailsSubtab extends LightningElement {
    @track propertyid;
    @track ownerid;
    @track selectedTab = '';
    @track listofproperties = false;
    @track logacall = true;
    @track notes = false;
    @track letter = false;

    @track selectedLAG = 'brand';
    @track selectedPro = 'border-filled';
    @track selectedNote = 'border-filled';
    @track selectedLetter = 'border-filled';
    @track currentUserProfile;
    @track communitySetting;

    @api
    selectedpropertyid;
    @track progressValue = false;
    @api progressValue1 = false;

    @api
    ownerDetailHandleAction(CurrentOwnerId, ProId, currentProfile, communitySetting) {
        this.currentUserProfile = currentProfile;
        this.communitySetting = communitySetting;
        this.ownerid = CurrentOwnerId;
        this.propertyid = ProId;
        if (this.logacall == true) {
            this.calllogclass();
        } else if (this.letter == true) {
            this.callLetterclass();
        } else if (this.notes == true) {
            this.callNoteclass();
        } else if (this.listofproperties == true) {
            this.callPropertiesclass();
        }

    }

    calllogclass() {
        setTimeout(
            function() {
                this.template
                    .querySelectorAll("c-getlogacall")
                    .forEach((element) => {
                        element.getLogaCallsOnly(
                            this.propertyid,
                            this.ownerid,
                        );
                    });
            }.bind(this),
            1000
        );
    }
    callLetterclass() {
        setTimeout(
            function() {
                this.template
                    .querySelectorAll("c-get-letters")
                    .forEach((element) => {
                        element.getLetter(
                            this.propertyid,
                            this.ownerid,

                        );
                    });
            }.bind(this),
            1000
        );
    }
    callNoteclass() {
        setTimeout(
            function() {
                this.template
                    .querySelectorAll("c-get-notes")
                    .forEach((element) => {
                        element.getNotes(
                            this.propertyid,
                            this.ownerid
                        );
                    });
            }.bind(this),
            1000
        );
    }
    callPropertiesclass() {
        setTimeout(
            function() {
                var currentProfile = this.currentUserProfile;
                var communitySetting = this.communitySetting;
                this.template
                    .querySelectorAll("c-get-owner-properties")
                    .forEach((element) => {
                        element.getOwnerProperties(
                            this.propertyid,
                            this.ownerid,
                            currentProfile,
                            communitySetting
                        );
                    });
            }.bind(this),
            1000
        );
    }

    handleListOfProperties() {
        this.listofproperties = true;
        this.logacall = false;
        this.notes = false;
        this.letter = false;
        this.buttonSelector(2);
        this.callPropertiesclass();
    }
    handleLogACall(event) {
        this.listofproperties = false;
        this.notes = false;
        this.letter = false;
        this.logacall = true;
        ////console.log("handleLogACall");
        this.buttonSelector(1);
        this.calllogclass();
    }
    handleNotes() {
        this.listofproperties = false;
        this.letter = false;
        this.logacall = false
        this.notes = true;
        this.callNoteclass();
        this.buttonSelector(3);
    }
    handleLetter() {
        this.listofproperties = false;
        this.logacall = false
        this.notes = false;
        this.letter = true;
        this.buttonSelector(4);
        this.callLetterclass();
    }

    buttonSelector(selectorID) {
        this.selectedLAG = 'border-filled';
        this.selectedPro = 'border-filled';
        this.selectedNote = 'border-filled';
        this.selectedLetter = 'border-filled';

        if (selectorID == 1) { this.selectedLAG = 'brand'; }
        if (selectorID == 2) { this.selectedPro = 'brand'; }
        if (selectorID == 3) { this.selectedNote = 'brand'; }
        if (selectorID == 4) { this.selectedLetter = 'brand'; }

    }
    @track isFix = false;
    @track isFixClass = '';
    clickFix(event) {
        this.isFix = true;
        this.isFixClass = 'fix-to-left';
        var opid = 'fix';
        const selectedEvent = new CustomEvent("detailupdate", {
            detail: opid
        });
        this.dispatchEvent(selectedEvent);
    }
    clickUnfix(event) {
        this.isFix = false;
        this.isFixClass = '';
    }
    @api
    unfixByComp(event) {
            console.log('call by Phone');
            this.isFix = false;
            this.isFixClass = '';
        }
        /*hanldeProgressValueChange(event) {
          //console.log("refresh working2");
          this.progressValue = event.detail;
          if(this.progressValue == true){
            this.progressValue1 = true;
            // Creates the event with the data.
            const selectedEvent = new CustomEvent("progressvaluechange1", {
              detail: this.progressValue1
            });

            // Dispatches the event.
            this.dispatchEvent(selectedEvent);
          }
        }

        */
}