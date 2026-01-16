import { LightningElement,wire,api  } from 'lwc';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';
import { getObjectInfo } from 'lightning/uiObjectInfoApi';
import { getPicklistValues } from 'lightning/uiObjectInfoApi';
import ContentVersion_OBJECT from '@salesforce/schema/ContentVersion';
import Category_FIELD from '@salesforce/schema/ContentVersion.Category__c';
import updateFileApex from "@salesforce/apexContinuation/ProposalClass.updateFile";
import getDueDiligenceFilesApex from "@salesforce/apexContinuation/ProposalClass.getDueDiligenceFiles";

const actions = [
    { label: 'Download', name: 'download' },
    { label: 'Share', name: 'share' },
    { label: 'Public Link', name: 'publiclink' },
    { label: 'View File Details', name: 'Viewfiledetails' },
    { label: 'Upload New Version', name: 'uploadnewversion' },
    { label: 'Edit File Details', name: 'editfiledetails' },
    { label: 'Delete', name: 'delete' },
];
const diligenceCols = [
    { label: "Title", fieldName: "title",cellAttributes: { iconName: { fieldName: 'fileIcon' } }},
    { label: "Category", fieldName: "category" },
    { label: "Uploaded By", fieldName: "createdByName" },
    { 
        label: 'Last Modified', 
        fieldName: 'lastModifiedDate', 
        type: 'date', 
        typeAttributes: {
          day: "numeric",
          month: "numeric",
          year: "numeric",
          hour: '2-digit',
          minute: '2-digit',
          hour12: true
        },
        sortable: false
    },
    { label: 'Size', fieldName: 'size'},
    { type:  'action', typeAttributes: { rowActions: actions } }
  ];
export default class DueDiligence extends LightningElement {
    @api recordId;
    categoryValue = 'Leases';
    DiligenceFilesData = [];
    @wire(getObjectInfo, { objectApiName: ContentVersion_OBJECT })
    contentVersionMetadata;
    // now retriving the Category picklist values of ContentVersion
    @wire(getPicklistValues,
        {
            recordTypeId: '$contentVersionMetadata.data.defaultRecordTypeId', 
            fieldApiName: Category_FIELD
        }
    )
    contentVersionPicklist;


    // connectedCallback(){
    //     this.getDueDiligence();

    //     console.log('dueRecordId>>>>' , this.recordId);
    // }
    
    get acceptedFormats() {
        return ['.pdf', '.png','.jpg','.jpeg','.xls','.xlsx','.docx'];
    }
    diligenceCols = diligenceCols;

    isShowUploadFileModal = false;
    showUploadFileModal() {
        // to open modal set isModalOpen tarck value as true
        this.isShowUploadFileModal = true;
        categoryValue = 'Leases';
    }
    closeUploadFileModal() {
        // to close modal set isModalOpen tarck value as false
        this.isShowUploadFileModal = false;
    }
    handleUploadFinished(event) {
        this.isShowUploadFileModal = false;
      
        // Get the list of uploaded files
        const uploadedFiles = event.detail.files;
        let uploadedFileNames = '';
        var updateFilesData = [];
        for(let i = 0; i < uploadedFiles.length; i++) {
            var updateFile = {};
            uploadedFileNames += uploadedFiles[i].name + ', ';
            updateFile.documentId = uploadedFiles[i].documentId;
            updateFile.category = this.categoryValue;
            updateFilesData.push(updateFile);

        }
        
        updateFileApex({ updateFiles: updateFilesData })
        .then(result => {
            if (result) {

                console.log('updated>>>>>');
            }
        })
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Success',
                message: uploadedFiles.length + ' Files uploaded Successfully: ' + uploadedFileNames,
                variant: 'success',
            }),
        );
        this.getDueDiligence();
    }
    handleCategoryChange(event) {
       this.categoryValue = event.detail.value;
    }

    @api
    getDueDiligence(recordId){
        console.log('dueRecordId>>>>' , this.recordId);
        console.log('in getDueDiligence>>>>');
        getDueDiligenceFilesApex({ recordId: recordId })
        .then(result => {
            if (result) {

                var dueDiligenceFileArr = [];

                for ( var i = 0; i < result.length; i++ ) {
                        var dueDiligenceFile = {};
                        dueDiligenceFile.title = result[i].Title;
                        dueDiligenceFile.category = result[i].Category__c;
                        dueDiligenceFile.createdByName = result[i].CreatedBy.Name;
                        dueDiligenceFile.lastModifiedDate = result[i].LastModifiedDate;
                        dueDiligenceFile.size = result[i].ContentSize + ' KB';

                        // Set file icon by extension
                        if(result[i].FileExtension == 'png' || result[i].FileExtension == 'jpg' || result[i].FileExtension == 'jpeg'){
                            dueDiligenceFile.fileIcon = 'doctype:image';
                        }
                        else if(result[i].FileExtension == 'pdf'){
                            dueDiligenceFile.fileIcon = 'doctype:pdf';
                        }
                        else if(result[i].FileExtension == 'xls' || result[i].FileExtension == 'xlsx'){
                            dueDiligenceFile.fileIcon = 'doctype:excel';
                        }
                        else if(result[i].FileExtension == 'docx'){
                            dueDiligenceFile.fileIcon = 'doctype:word';
                        }
                  
                  
                        dueDiligenceFileArr.push(dueDiligenceFile);
                }
                this.DiligenceFilesData = dueDiligenceFileArr;
            }
            else{
                this.DiligenceFilesData = null;
            }
        })
    }
}