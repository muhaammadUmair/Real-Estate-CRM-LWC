import { LightningElement, api, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import getRecordId from "@salesforce/apexContinuation/CancelMeeting.getRecordId";
import insertFile from "@salesforce/apexContinuation/ProposalClass.insertFile";

export default class FileUpload extends LightningElement {
    @track myRecordId;

    @api oppertunityId;
    @api fileType;

    get encryptedToken() {
        //use apex to get
    }

    get acceptedFormats() {
        return ['.xlsx', '.xls', '.csv', '.doc', '.docx', '.pdf', '.png', '.jpeg'];
    }

    @track uploadFilesIds = '';
    handleUploadFinished(event) {
        console.log('opprtunity id in file upload: ' + this.oppertunityId);
        getRecordId({ opportunityID: this.oppertunityId })
            .then((result) => {
                if (result) {
                    this.myRecordId = result.Id;
                    console.log('My Record Id: ' + this.myRecordId);
                }
            });

        // Get the list of uploaded files
        const uploadedFiles = event.detail.files;
        uploadedFiles.forEach(file => {
            if (this.uploadFilesIds == '') {
                this.uploadFilesIds = file.contentVersionId;
            } else {
                this.uploadFilesIds += file.contentVersionId;
            }
        });

        setTimeout(
            function () {
                console.log('My Record Id: outer' + this.myRecordId);
                insertFile({ uploadedFilesIds: this.uploadFilesIds, recordId: this.myRecordId, fileType: this.fileType });
            }.bind(this),
            1000
        );
        const toastEvent = new ShowToastEvent({
            title: 'No. of files uploaded : ' + uploadedFiles.length,
            variant: "success"
        })
        this.dispatchEvent(toastEvent)
    }


}