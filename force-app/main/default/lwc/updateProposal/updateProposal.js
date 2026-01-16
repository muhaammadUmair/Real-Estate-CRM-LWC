import { LightningElement, api, track } from 'lwc';
import getRecordId from "@salesforce/apexContinuation/CancelMeeting.getRecordId";

export default class UpdateProposal extends LightningElement {
    @track isReadingFile = false;
    @track isDueDiligence = false;
    @track isRepAgreement = false;
    @track isfileUpload = false;
    @track fileType = '';
    fileName = '';
    @api oppertunityId;
    handlePDFFile() {
        this.isfileUpload = true;
        this.fileType = 'PDF File';
        this.fileName = 'PDF File';
        console.log('oppertunity id in update proposal: ' + this.oppertunityId);
    }

    handleRepAgreement() {
        this.isfileUpload = true;
        this.fileType = 'Rep Agreement File';
        this.fileName = 'Rep Agreement File';
    }

    handleDiligenceFiles() {
        this.isfileUpload = true;
        this.fileType = 'Due Diligence File';
        this.fileName = 'Due Diligence File';
    }

    handleClosePopup() {
        this.isfileUpload = false;
        setTimeout(
            function () {
                this.template
                    .querySelectorAll("c-first-meeting-detail")
                    .forEach((element) => {
                        element.handleClosePopup();
                    });
            }.bind(this),
            1000
        );
    }

    handleUploadFile() {
        this.isfileUpload = true;
        console.log('oppertunity id in update proposal: ' + this.oppertunityId);
        getRecordId({ opportunityID: this.oppertunityId })
            .then((result) => {
                if (result) {
                    this.recordId = result.Id;
                }
            });
        console.log('record id in quick links: ' + this.recordId);
    }

    @api scrollToCompo() {
        var myElement = document.getElementById('updateProposal');
        console.log("update proposal id:" + myElement);
        var topPos = myElement.offsetTop;
    }
}