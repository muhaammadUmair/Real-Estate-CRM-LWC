import { LightningElement, track, wire, api } from "lwc";
import { getPicklistValues } from 'lightning/uiObjectInfoApi';
import DISC from '@salesforce/schema/Log_A_Call__c.DISC_Values__c';
import GetOwnerDetail from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetOwnerDetail";
import GetLogACallByPropertyOwner from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetLogACallByPropertyOwner";
import GetEmailTemplates from "@salesforce/apex/MasterPropertySearchPageController.GetEmailTemplates";
import GetPropertyName from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetPropertyName";
import GetUser from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetUser";
import GetCurrentUser from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCurrentUser";
import letterPreview from "@salesforce/apexContinuation/MasterPropertySearchPageController.letterPreview";
import GetCurrentUserProfile from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCurrentUserProfile";
import GetObjectName from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetObjectName";

import { submitLog } from 'c/logacallShared';


const callColumns = [{
        label: "Outcome",
        fieldName: "url__c",
        type: "url",
        sortable: true,
        typeAttributes: {
            label: { fieldName: "Outcome__c" },
            target: "_blank",
            tooltip: { fieldName: "Outcome__c" }
        }
    },
    { label: "Created Date", fieldName: "createddate__c" },
    { label: 'Comment', fieldName: 'Comments__c' },

];

export default class Logacallform extends LightningElement {
    @api recordId;
    @api objectApiName;
    @api selectedpropertyid;
    @track logacalldone = false;
    @track PotentialSelectedOptionsValue = "";
    @track LookingSelectedOptionsValue = "";
    @track BuyerSelectedOptionsValue = "";
    @track Setps = false;
    @track isFix = false;
    @track isFixClass = '';
    @track ownersList = "";
    @track ownerid = "";
    @track billadd = "";
    @track ownerName = "";
    @track ownerFirstName = "";
    @track ownerAddress = "";
    @track ownerCity = "";
    @track ownerState = "";
    @track ownerZip = "";
    @track callColumns = callColumns;
    @track callList = "";
    @track letterList = "";
    @track noteListShow = false;
    @track opencallmodelv = false;
    @track callListShow = true;
    @track letterListShow = false;
    @track newCallForm = false;
    @track noteID = "";
    @track LogAValue = "Open";
    @track areDetailsVisible = true;
    @track SendVisible = false;
    @track PotentialMotivationtoSellValue = "";
    @track LookingforValue = "";
    @track BuyerLocationValue = "";
    @track notesList = "";
    @track isLetterSend = false;
    @track emailtemplates = [];
    @track emailBody = "";
    @track emailHTMLBody = "";
    @track str;
    @track propertyName = "";
    @track userData = "";
    @track userName = "";
    @track userEmail = "";
    @track userPhone = "";
    @track currentUser = "";
    @track curreentusername = "";
    @track curreentuserphone = "";
    @track curreentuseremail = "";
    @track LetterSendDate = "";
    @track proname = "";
    @track months = ['', 'January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    @track sendDateLetter = "";
    @track letterPre = [];
    @track newLogaCall = true;
    @track pickListvalues;
    @track error;
    @track PLvalues = "";
    @track objectName;
    @track selectOwnerFirst = true;
    @track selectOwnerFirstTrue;
    @track comment = '';
    @track outcome = '';
    @track spanishspeaker = false;
    @track followupdate = '';
    @track send = '';
    @track senddate = '';

    @wire(getPicklistValues, { recordTypeId: '012000000000000AAA', fieldApiName: DISC })

    wiredPicklistvalues({ data, error }) {
        if (data) {
            //console.log(`Picklist values are`, data.values);
            this.pickListvalues = data.values;
            this.error = undefined;
        }
        if (error) {
            //console.log(`Error while fetch Picklist Values ${error}`);
            this.error = error;
            this.pickListvalues = undefined;
        }
    }

    @track currentUserProfile;
    @track communitySetting;
    /*@wire(GetCurrentUserProfile)
    wiredGetMerketsDetails({ error, data }) {
        GetCurrentUserProfile({})
            .then((result) => {
                this.currentUserProfile = result;
            })
            .catch((error) => {
                //console.log(error);
            });
        if (data) {
            this.UpdateMultiSelectOptions(data);
            this.error = undefined;
        } else if (error) {
            this.error = error;
        }
    }*/

   /*@wire(letterPreview)
    wiredContinuation;*/



    @api ownerIdVF;
    @api propertyIdVF;
    @api
    getLogaCallsOnly(ProId, CurrentOwnerId, currentProfile, communitySetting) {
        if (this.ownerChange == false) {
            const inputFields = this.template.querySelectorAll(
                '.resetField'
            );
            if (inputFields) {
                inputFields.forEach(field => {
                    field.reset();
                });
            }
            this.outcome = 'Open';
            this.PLvalues = '';
            this.currentUserProfile = currentProfile;
            this.communitySetting = communitySetting;
            this.PotentialSelectedOptionsValue = "";
            this.LookingSelectedOptionsValue = "";
            this.BuyerSelectedOptionsValue = "";
            //this.newLogaCall = false;
            if (this.selectOwnerFirstTrue) {
                this.SendVisible = false;
                this.isLetterSend = false;
            } else {
                if (this.areDetailsVisible == true) {
                    //this.SendVisible = true;
                }

            }
        }

        this.propertyid = ProId;
        this.ownerid = CurrentOwnerId;
        console.log("this.ownerid", this.ownerid);
        GetOwnerDetail({ aid: this.ownerid })
            .then((result) => {
                console.log("this.oresult", result);
                result.forEach((ele) => {
                    this.ownerid = ele.Id;
                    this.billadd = ele.BillingAddress;
                    this.ownerName = ele.Name;
                    this.ownerFirstName = ele.Name;
                    this.ownerAddress = ele.BillingStreet;
                    this.ownerCity = ele.BillingCity;
                    this.ownerState = ele.BillingState;
                    this.ownerZip = ele.BillingPostalCode;
                });
                this.ownersList = result;
                this.newLogaCall = true;


            })
            .catch((error) => {
                console.log(error);
            });


        GetPropertyName({
                pid: this.propertyid
            })
            .then((result) => {
                this.propertyName = result;
                this.proname = this.propertyName.Name;
            })
            .catch((error) => {
                console.log(error);
            });

        GetCurrentUser({})
            .then((result) => {
                this.currentUser = result;
                this.curreentuserfirstname = this.currentUser.FirstName;
                this.curreentuserlastname = this.currentUser.LastName;
                this.curreentuserMobilePhone = this.currentUser.MobilePhone;
                this.curreentuserphone = this.currentUser.Phone;
                this.curreentuseremail = this.currentUser.MM_Email__c;
                this.curreentuserLICENSE = this.currentUser.LICENSE__c;
                this.curreentuserBigTitle = this.currentUser.BIG_Title__c;
                this.curreentuserSignatureimg = this.currentUser.Signature_img__c;
                this.curreentuserSignature = this.currentUser.Signature__c
            })
            .catch((error) => {
                console.log(error);
            });

        this.handleCallCreated();
    }

    connectedCallback() {
        this.newLogaCall = false;
        console.log(this.recordId);
        if (this.ownerIdVF != null && this.ownerIdVF != '' &&
            this.propertyIdVF != null && this.propertyIdVF != '') {
            this.ownerid = this.ownerIdVF;
            this.propertyid = this.propertyIdVF;
            console.log(this.propertyid);
            console.log(this.ownerid);
            this.ownerChange = false;
            this.getLogaCallsOnly(this.propertyid, this.ownerid);
        }
        if (this.recordId != null && this.recordId != '') {
            GetObjectName({
                    objid: this.recordId
                })
                .then((result) => {
                    console.log(result);
                    this.objectName = result;
                    console.log('this.objectName', this.objectName);
                    if (this.objectName != 'Property__c') {
                        this.ownerid = this.recordId;
                        this.propertyid = '';
                        this.ownerChange = false;
                        this.getLogaCallsOnly(this.propertyid, this.ownerid);
                    } else {
                        this.ownerid = '';
                        this.propertyid = this.recordId;
                        this.selectOwnerFirst = false;
                        this.newLogaCall = true;
                    }
                    console.log(this.ownerid);


                })
                .catch((error) => {
                    console.log(error);
                });

        }

    }
    @track ownerChange = false;
    handleOwnerChange(event) {
        this.ownerid = event.detail.value;
        console.log("this.ownerid", this.ownerid);
        if (this.ownerid != '') {
            this.selectOwnerFirst = true;
            this.selectOwnerFirstTrue = false;
            var a = this.ownerid[0];
            console.log("this.ownerid", a);
            this.ownerChange = true;
            this.getLogaCallsOnly(this.propertyid, a);
        } else if (this.ownerid == '') {
            this.selectOwnerFirst = false;
            this.selectOwnerFirstTrue = true;
            this.isLetterSend = false;
        }

    }
    get emailTemplateOption() {
        var options = [];
        this.emailtemplates.forEach((ele, ind) => {
            options.push({ label: ele.Name, value: "" + ind });
        });
        return options;
    }
    @wire(GetEmailTemplates)
    wiredGetEmailTemplates({ error, data }) {
        if (data) {
            this.emailtemplates = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
        }
    }

    handleEmailOptionChange(event) {
        console.log(event.detail.value);
        var selectedTemplate = this.emailtemplates[event.detail.value];
        console.log(selectedTemplate);
        this.emailBody = selectedTemplate.HtmlValue;
        /*this.str = selectedTemplate.HtmlValue;
          this.str = this.str.replace('<!DOCTYPE html>',"");
          this.str = this.str.replace('<html>',"");
          this.str = this.str.replace('<head>',"");
          this.str = this.str.replace('</head>',"");
          this.str = this.str.replace('<body>',"");
          this.str = this.str.replace('<div>',"");
          this.str = this.str.replace('</div>',"");
          this.str = this.str.replace('</body>',"");
          this.str = this.str.replace('</html>',"");
          this.str =  this.str.trim();
          this.emailBody = this.str;*/
    }
    emailPreview(event) {
        this.str = submitLog(this.emailBody, this.sendDateLetter, this.ownerName, this.ownerFirstName, this.ownerAddress, this.ownerCity,
            this.ownerState, this.ownerZip, this.proname, this.curreentuserSignature, this.curreentuserSignatureimg,
            this.userSignature, this.userSignatureimg, this.curreentuserMobilePhone, this.curreentuseremail,
            this.curreentuserfirstname, this.curreentuserlastname, this.curreentuserphone, this.curreentuserLICENSE,
            this.curreentuserBigTitle, this.userFirstName, this.userLastName, this.userMobilePhone, this.userPhone, this.userEmail,
            this.userLICENSE, this.userBigTitle
        );
        letterPreview({
                str: this.str,
                externalid: this.curreentuserfirstname + this.curreentuserlastname
            }).then((result) => {
                if (this.letterPre) {
                    this.letterPre = result;
                    console.log(this.letterPre + "this.letterPre");
                    console.log(result.Id);

                    if (this.currentUserProfile == "Partner Community User") {
                        window.open(
                            "https://bigrealestate.force.com/homepage/apex/ParamentPDF?letter=" +
                            result.Id
                        );
                    } else {
                        window.open(
                            "https://bigrealestate--c.visualforce.com/apex/ParamentPDF?letter=" +
                            result.Id
                        );
                    }


                }
            })
            .catch((error) => {
                console.log(error);
            });

        //this.emailBody = this.str;
        //console.log("str11 "+this.str);
        //window.print();
        /*var mywindow = window.open('', '', 'height=400,width=600');
        console.log(globalThis);
        mywindow.document.write('<html><head><title>' + "Letter Template"  + '</title>');
        mywindow.document.write('</head><body >');
        //mywindow.document.write('<h1>' + document.title  + '</h1>');
        mywindow.document.write(this.emailBody);
        mywindow.document.write('</body></html>');
  
        mywindow.document.close(); // necessary for IE >= 10
        mywindow.focus(); // necessary for IE >= 10*/

        //mywindow.print();
        //mywindow.close();

        return true;
    }
    sendDateChange(event) {
        this.LetterSendDate = event.detail.value;
        console.log("this.LetterSendDate2" + this.LetterSendDate);
        var str = this.LetterSendDate;
        var res = str.split("-");
        console.log(res[0]);
        console.log(res[1]);
        console.log(res[2]);
        var res1 = res[1].charAt(0);
        if (res1 == '0') {
            var month1 = this.months[res[1].charAt(1)];
            console.log(month1);
        } else if (res1 != '0') {
            var month1 = this.months[res[1]];
            console.log(month1);
        }
        this.sendDateLetter = month1 + " " + res[2] + ',' + " " + res[0];
        console.log(this.sendDateLetter);
    }

    handleSeniorDirector(event) {
        console.log(event.detail.value);
        this.userId = event.detail.value;
        console.log("this.userId" + this.userId);
        if (this.userId != null && this.userId != "") {
            GetUser({
                    uid: "" + this.userId + ""
                })
                .then((result) => {
                    console.log(result);
                    this.userData = result;
                    this.userFirstName = this.userData.FirstName;
                    this.userLastName = this.userData.LastName;
                    this.userMobilePhone = this.userData.MobilePhone;
                    this.userPhone = this.userData.Phone;
                    this.userEmail = this.userData.MM_Email__c;
                    this.userBigTitle = this.userData.BIG_Title__c;
                    this.userLICENSE = this.userData.LICENSE__c;
                    this.userSignatureimg = this.userData.Signature_img__c;
                    this.userSignature = this.userData.Signature__c;

                })
                .catch((error) => {
                    console.log(error);
                });
            console.log("userData2" + this.userData);
        }
    }
    handleMailingName(event) {
        this.ownerName = event.detail.value;
        console.log("this.ownerName" + this.ownerName);
    }
    handleMailingFirstName(event) {
        this.ownerFirstName = event.detail.value;
        console.log("this.ownerFirstName" + this.ownerFirstName);

    }
    handleAddress(event) {
        this.ownerAddress = event.detail.value;
    }
    handleCity(event) {
        this.ownerCity = event.detail.value;
    }
    handleState(event) {
        this.ownerState = event.detail.value;
    }
    handleZip(event) {
        this.ownerZip = event.detail.value;
    }
    handleLetterBody(event) {
        this.emailBody = event.detail.value;
    }
    @track outcome;
    loghandleChange(event) {
        this.outcome = event.detail.value;
        console.log("???????????this.outcome?????????????", this.outcome);
        if (event.detail.value === "Left Message") {
            this.areDetailsVisible = true;
            console.log("???????????this.areDetailsVisible?????????????", this.areDetailsVisible);
            this.SendVisible = false;
            this.isLetterSend = false;
        } else if (event.detail.value === "Follow up") {
            this.areDetailsVisible = true;
            this.SendVisible = false;
            this.isLetterSend = false;
        } else if (event.detail.value === "Meaningful Discussion") {
            this.areDetailsVisible = true;
            this.SendVisible = true;
        } else if (event.detail.value === "Open") {
            this.areDetailsVisible = true;
            this.SendVisible = false;
            this.isLetterSend = false;
        } else if (event.detail.value === "Unreachable w/ Provided Info") {
            this.areDetailsVisible = true;
            this.SendVisible = false;
        }
    }
    sendChange(event) {
        if(this.isLetterSend == false){
            this.isLetterSend = true;
            this.send = 'Yes';
        }
        else{
            this.isLetterSend = false;
            this.send = 'No';
        }
        /*if (event.detail.value === "Yes") {
            this.isLetterSend = true;
        } else {
            this.isLetterSend = false;
        }*/
    }
    handleCallCreated() {
        console.log("refresh working3");
        GetLogACallByPropertyOwner({
                pid: this.propertyid,
                oid: this.ownerid
            })
            .then((result) => {
                if (this.callList) {
                    this.callList = result;
                } else {
                    this.callList = result;
                }
                this.openCallModal();
            })
            .catch((error) => {
                console.log(error);
            });



    }

    handleCallCreated1() {
        this.logacalldone = true;
        this.callListShow = true;
        this.newCallForm = false;
        this.newLogaCall = true;
        this.newLogaCall = false;
        this.PotentialSelectedOptionsValue = '';
            this.LookingSelectedOptionsValue = '';
            this.BuyerSelectedOptionsValue = '';
            this.isLetterSend = false;
            this.send = 'No';
            this.emailBody = '';
            this.emailHTMLBody = '';
            this.Setps = false;
            this.propertyFilterLabel = "Show Lead Sort";
        if (this.logacalldone == true) {
            this.logacalldone = false;
            this.logacallProgress = true;
            // Creates the event with the data.
            console.log('this.outcome', this.outcome);
            if (this.outcome != null && this.outcome != '') {
                const selectedEvent = new CustomEvent("logacallchange", {
                    detail: this.outcome
                });
                // Dispatches the event.
                this.dispatchEvent(selectedEvent);
                console.log("refresh working3");
            }
            this.outcome = null;
            
        }

    }
    handleShowLogaCallForm() {
        this.newLogaCall = true;
    }

    openCallModal() {
        this.noteListShow = true;
        //this.opencallmodelv = true;
        this.callListShow = true;
        this.newCallForm = false;
        this.newNoteForm = false;
        this.editNoteForm = false;
    }

    closeCallModal() {
        this.opencallmodelv = false;
    }

    openCallList() {
        this.callListShow = true;
        this.newCallForm = false;
    }


    openmodal() {
        //this.openmodelv = true;
        this.noteListShow = true;
        this.editNoteForm = false;
        this.newNoteForm = false;
    }
    newCallModel() {
        this.callListShow = false;
        this.isLetterSend = false;
        this.newCallForm = true;

        //this.noteListShow = false;
    }
    handleSubmitLog(event) {
        this.str = submitLog(this.emailBody, this.sendDateLetter, this.ownerName, this.ownerFirstName, this.ownerAddress, this.ownerCity,
            this.ownerState, this.ownerZip, this.proname, this.curreentuserSignature, this.curreentuserSignatureimg,
            this.userSignature, this.userSignatureimg, this.curreentuserMobilePhone, this.curreentuseremail,
            this.curreentuserfirstname, this.curreentuserlastname, this.curreentuserphone, this.curreentuserLICENSE,
            this.curreentuserBigTitle, this.userFirstName, this.userLastName, this.userMobilePhone, this.userPhone, this.userEmail,
            this.userLICENSE, this.userBigTitle
        );
        this.emailHTMLBody = this.str;
        console.log(this.emailHTMLBody);
        this.emailBody = this.str;
        if(this.emailBody != null && this.emailBody != ''){
            this.send = 'No';
        }
    }
    @track propertyFilterLabel = "Show Lead Sort";
    handlePropertyFilters(event) {
        if (this.Setps == false) {
            this.Setps = true;
            this.propertyFilterLabel = "Hide";
        } else if (this.Setps == true) {
            this.Setps = false;
            this.propertyFilterLabel = "Show Lead Sort";
        }
    }
    handleMultiSelectChange(event) {
        const fName = event.target.name;
        if (fName == "Potential") {
            this.PotentialSelectedOptionsValue = event.detail.value;
        } else if (fName == "Lookingfor") {
            this.LookingSelectedOptionsValue = event.detail.value;
        } else if (fName == "BuyerLocation") {
            this.BuyerSelectedOptionsValue = event.detail.value;
        }
    }

    get potentialLabel() {
        if (
            this.PotentialSelectedOptionsValue != "" &&
            this.PotentialSelectedOptionsValue.length != 0
        ) {
            if (this.PotentialSelectedOptionsValue.length > 1) {
                return `${this.PotentialSelectedOptionsValue}`;
            } else {
                return `${this.PotentialSelectedOptionsValue}`;
            }
        }
        return ``;
    }
    get lookingLabel() {
        if (
            this.LookingSelectedOptionsValue != "" &&
            this.LookingSelectedOptionsValue.length != 0
        ) {
            if (this.LookingSelectedOptionsValue.length > 1) {
                return `${this.LookingSelectedOptionsValue}`;
            } else {
                return `${this.LookingSelectedOptionsValue}`;
            }
        }
        return ``;
    }
    get buyerLabel() {
        if (
            this.BuyerSelectedOptionsValue != "" &&
            this.BuyerSelectedOptionsValue.length != 0
        ) {
            if (this.BuyerSelectedOptionsValue.length > 1) {
                return `${this.BuyerSelectedOptionsValue}`;
            } else {
                return `${this.BuyerSelectedOptionsValue}`;
            }
        }
        return ``;
    }

    @api clickFix(event) {
        console.log('LOG A CALL clickFix()>>>');
        this.isFix = true;
        this.isFixClass = 'fix-to-left';
        var opid = 'fix';
        const selectedEvent = new CustomEvent("logacallchange", {
            detail: opid
        });
        this.dispatchEvent(selectedEvent);
    }
    clickUnfix(event) {
        this.isFix = false;
        this.isFixClass = '';
        const selectedEvent = new CustomEvent("hidelogacall");
        this.dispatchEvent(selectedEvent);
    }
    @api
    unfixByComp(event) {
        console.log('call by Phone');
        this.isFix = false;
        this.isFixClass = '';
    }
    handlePLchange(event) {
        this.PLvalues = event.detail.value;
    }


}