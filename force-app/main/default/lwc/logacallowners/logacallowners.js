import { LightningElement, track, wire, api } from "lwc";
import GetOwnersByPropertyID1 from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetOwnersByPropertyID";
import GetLogACallByPropertyOwner from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetLogACallByPropertyOwner";
import GetLettersByPropertyOwner from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetLettersByPropertyOwner";
import getNotesByPropertyID from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetNotesByPropertyID";
import GetEmailTemplates from "@salesforce/apex/MasterPropertySearchPageController.GetEmailTemplates";
import GetPropertyName from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetPropertyName";
import GetUser from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetUser";
import GetCurrentUser from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCurrentUser";
import letterPreview from "@salesforce/apexContinuation/MasterPropertySearchPageController.letterPreview";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import NOTE_OBJECT from "@salesforce/schema/Note__c";
import { submitLog } from 'c/logacallShared';
import GetCurrentUserProfile from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCurrentUserProfile";
import GetCommunitySetting from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCommunitySetting";

const noteActions = [
    { label: "Edit", name: "edit_note" },
    { label: "Delete", name: "delete" }
];

const callColumns = [
    { label: "Outcome", fieldName: "Outcome__c" },
    { label: "Created Date", fieldName: "createddate__c" },
    //{ label: 'Comment', fieldName: 'Comments__c'},
    {
        label: "Comment",
        fieldName: "url__c",
        type: "url",
        sortable: true,
        typeAttributes: {
            label: { fieldName: "Comments__c" },
            target: "_blank",
            tooltip: { fieldName: "Comments__c" }
        }
    }
];
const letterColumns = [
    { label: "Property", fieldName: "PropertyName" },
    { label: "Senior Director", fieldName: "SeniorDirectorName" },
    { label: 'Agent', fieldName: 'AgentName' },
    { label: 'Sent?', fieldName: 'IsSent' }
    /*{
      label: "Comment",
      fieldName: "url__c",
      type: "url",
      sortable: true,
      typeAttributes: {
        label: { fieldName: "Comments__c" },
        target: "_blank",
        tooltip: { fieldName: "Comments__c" }
      }
    }*/
];
const noteColumns = [{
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
    @track ownersList = "";
    @track billadd = "";
    @track ownerName = "";
    @track ownerAddress = "";
    @track ownerCity = "";
    @track ownerState = "";
    @track ownerZip = "";
    @track callColumns = callColumns;
    @track letterColumns = letterColumns;
    @track noteColumns = noteColumns;
    @track callList = "";
    @track letterList = "";
    @track noteListShow = false;
    @track opencallmodelv = false;
    @track callListShow = true;
    @track letterListShow = false;
    @track newCallForm = false;
    @track noteID = "";
    @track LogAValue = "Open";
    @track areDetailsVisible = false;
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
    @track showlogacall = false;
    @track showletter = false;
    noteObject = NOTE_OBJECT;

    @track currentUserProfile;
    @wire(GetCurrentUserProfile)
    wiredGetCurrentUserProfile({ error, data }) {
        GetCurrentUserProfile({})
            .then((result) => {
                this.currentUserProfile = result;
            })
            .catch((error) => {
                //console.log(error);
            });
    }
    @track communitySetting;
    @wire(GetCommunitySetting)
    wiredGetCommunitySetting({ error, data }) {
        GetCommunitySetting({})
            .then((result) => {
                this.communitySetting = result;
            })
            .catch((error) => {
                //console.log(error);
            });
    }

    @wire(GetOwnersByPropertyID1)
    wiredContinuation;
    @wire(getNotesByPropertyID)
    wiredContinuation;
    @wire(getNotesByPropertyID)
    wiredContinuation;

    @wire(letterPreview)
    wiredContinuation;

    @api
    getPropertyOwners1(ProId, CurrentOwnerId) {
        console.log("this.selectedpropertyid " + this.selectedpropertyid);
        this.propertyid = ProId;
        this.ownerid = CurrentOwnerId;
        console.log("this.propertyid " + this.propertyid);
        console.log("this.ownerid" + this.ownerid);
        GetOwnersByPropertyID1({ pid: ProId })
            .then((result) => {
                if (result != null && result.length > 0) {
                    result.forEach((each) => {
                        if (each.Id == CurrentOwnerId) {
                            each.iscurrent = true;
                        } else {
                            each.iscurrent = false;
                        }
                        each.isShowForm = false;
                        each.FormLabel = "Show";
                        if (this.currentUserProfile == "Partner Community User") {
                            each.accHref = communitySetting.Account_URL__c + each.Id;

                        } else {
                            each.accHref = '/' + each.Id;
                        }

                    });
                }
                this.ownersList = result;
                console.log("result" + result);
                console.log(this.ownersList);
            })
            .catch((error) => {
                console.log(error);
            });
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
    titleCase(str) {
        var wordsArray = str.toLowerCase().split(/\s+/);
        var upperCased = wordsArray.map(function(word) {
            return word.charAt(0).toUpperCase() + word.substr(1);
        });
        return upperCased.join(" ");
    }
    emailPreview(event) {
        /*this.str = this.emailBody;
        var count = (this.str.match(/{Cell Phone}/g) || []).length;
        console.log(count + "count");
        var count1 = (this.str.match(/{MM Email}/g) || []).length;
        console.log(count1 + "count1");
        this.str = this.str.replace("<!DOCTYPE html>", "");
        this.str = this.str.replace("<html>", "");
        this.str = this.str.replace("<head>", "");
        this.str = this.str.replace("</head>", "");
        //this.str = this.str.replace("<body>", "");
        //this.str = this.str.replace("<div>", "");
        //this.str = this.str.replace("</div>", "");
        //this.str = this.str.replace("</body>", "");
        this.str = this.str.replace("</html>", "");
        this.str = this.str.replace("(Date)",this.sendDateLetter);
        this.str = this.str.replace("(Client Name)", this.titleCase(this.ownerName));
        this.str = this.str.replace("(Address)", this.titleCase(this.ownerAddress));
        var cityState =
        this.titleCase(this.ownerCity) + ", " + this.ownerState + ", " + this.ownerZip;
        this.str = this.str.replace("(City, State ZIP)", cityState);
        this.str = this.str.replace("(Mailing Name)", this.titleCase(this.ownerName));
        this.str = this.str.replace("(property address)", this.proname);
    
        if(this.curreentuserSignature !=null && this.curreentuserSignature != '' ){
          this.str = this.str.replace('{Signature}', this.curreentuserSignatureimg);
          console.log("this.curreentuserSignature"+this.curreentuserSignatureimg);
        }
        else{
          this.str = this.str.replace('{Signature}',"<br/><br/><br/>");
          console.log("console.log(this.curreentuserSignature);"+this.curreentuserSignature);
        }
        if(this.userSignature !=null && this.userSignature != '' ){
          this.str = this.str.replace('{Signature}', this.userSignatureimg);
          console.log("userSignature"+this.userSignatureimg);
        }
        else{
          this.str = this.str.replace('{Signature}',"<br/><br/><br/>");
          
        }
        if(count == 3){
          if (this.curreentuserMobilePhone) {
            console.log("this.curreentuserphone"+this.curreentuserMobilePhone);
            this.str = this.str.replace("{Cell Phone}", this.curreentuserMobilePhone);
          } else {
            this.str = this.str.replace("{Cell Phone} or", "");
          }
          this.str = this.str.replace("{MM Email}", this.curreentuseremail);
        }
    
        this.str = this.str.replace("{First Name}", this.titleCase(this.curreentuserfirstname));
        this.str = this.str.replace("{Last Name}", this.titleCase(this.curreentuserlastname));
        if (this.curreentuserphone) {
          this.str = this.str.replace("{Office Phone}", this.curreentuserphone);
          this.str = this.str.replace("Direct:","Direct :");
        } else {
          this.str = this.str.replace("{Office Phone}", "");
          this.str = this.str.replace("Direct:","");
        }
        if (this.curreentuserMobilePhone) {
          this.str = this.str.replace("{Cell Phone}", this.curreentuserMobilePhone);
          this.str = this.str.replace("Cell:","Cell :");
        } else {
          this.str = this.str.replace("{Cell Phone}", "");
          this.str = this.str.replace("Cell:","");
        }
    
    
        this.str = this.str.replace("{MM Email}", this.curreentuseremail);
        if(this.curreentuserLICENSE != null && this.curreentuserLICENSE != ''){
          this.str = this.str.replace("{License}", this.curreentuserLICENSE);
        }
        else{
          this.str = this.str.replace("{License}", "");
        }
        if(this.curreentuserBigTitle != null && this.curreentuserBigTitle != ''){
          this.str = this.str.replace("{BIG Title}", this.curreentuserBigTitle);
        }
        else{
          this.str = this.str.replace("{BIG Title}","");
        }
    
    
        if(this.userFirstName != null && this.userFirstName != ""){
          this.str = this.str.replace("{First Name}", this.titleCase(this.userFirstName));
        }else{
          this.str = this.str.replace("{First Name}", "");
        }
        if(this.userLastName != null && this.userLastName != ""){
          this.str = this.str.replace("{Last Name}", this.titleCase(this.userLastName));
        }else{
          this.str = this.str.replace("{Last Name}", "");
        }
        if(this.userMobilePhone != null && this.userMobilePhone  != ""){
          console.log("this.userMobilePhone"+this.userMobilePhone);
          this.str = this.str.replace("{Cell Phone}", this.userMobilePhone );
        }else{
          this.str = this.str.replace("{Cell Phone}", "");
          this.str = this.str.replace("Cell:","");
        }if(this.userPhone != null && this.userPhone != ""){
          this.str = this.str.replace("{Office Phone}", this.userPhone);
        }else{
          this.str = this.str.replace("{Office Phone}", "");
          this.str = this.str.replace("Direct:","");
        }if(this.userEmail != null && this.userEmail != ""){
          this.str = this.str.replace("{MM Email}", this.userEmail);
        }else{
          this.str = this.str.replace("{MM Email}", "");
        }
        this.str = this.str.replace("(Director Phone)", this.userPhone);
        this.str = this.str.replace("(Director Email)", this.userEmail);
        if(this.userLICENSE != null && this.userLICENSE != ''){
          this.str = this.str.replace("{License}", this.userLICENSE);
        }
        else{
          this.str = this.str.replace("{License}", "");
        }
        if(this.userBigTitle != null && this.userBigTitle != ''){
          this.str = this.str.replace("{BIG Title}", this.userBigTitle);
        }
        else{
          this.str = this.str.replace("{BIG Title}","");
        }

    
    
    
    
        this.str = this.str.trim();*/
        this.str = submitLog(this.emailBody, this.sendDateLetter, this.ownerName, this.ownerAddress, this.ownerCity,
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
    showAccountForm(event) {
        const accInd = parseInt(event.target.name);

        if (this.ownersList[accInd].isShowForm == true) {
            this.ownersList[accInd].isShowForm = false;
            this.ownersList[accInd].FormLabel = "Show";
            this.callListShow = false;
            this.letterListShow = false;
            this.noteListShow = false;
            console.log(this.ownersList[accInd]);
        } else {
            this.ownersList[accInd].isShowForm = true;
            this.ownersList[accInd].FormLabel = "Hide";
            this.callListShow = true;
            this.letterListShow = true;
            this.noteListShow = true;
            console.log(this.ownersList[accInd]);
            console.log("this.ownersList[accInd].id" + this.ownersList[accInd].Id);
            this.ownerid = this.ownersList[accInd].Id;

            console.log(
                "this.ownersList[accInd].Name1" + this.ownersList[accInd].BillingAddress
            );
            this.billadd = this.ownersList[accInd].BillingAddress;
            this.ownerName = this.ownersList[accInd].Name;
            console.log(
                "this.ownersList[accInd].Name" + this.ownersList[accInd].Name
            );
            this.ownerAddress = this.ownersList[accInd].BillingStreet;
            console.log(
                "this.ownersList[accInd].BillingStreet" +
                this.ownersList[accInd].BillingStreet
            );
            this.ownerCity = this.ownersList[accInd].BillingCity;
            console.log(
                "this.ownersList[accInd].BillingCity" +
                this.ownersList[accInd].BillingCity
            );
            this.ownerState = this.ownersList[accInd].BillingState;
            console.log(
                "this.ownersList[accInd].BillingState" +
                this.ownersList[accInd].BillingState
            );
            this.ownerZip = this.ownersList[accInd].BillingPostalCode;
            console.log(
                "this.ownersList[accInd].BillingPostalCode" +
                this.ownersList[accInd].BillingPostalCode
            );

            GetPropertyName({
                    pid: this.propertyid
                })
                .then((result) => {
                    console.log(result);
                    this.propertyName = result;
                    this.proname = this.propertyName.Name;
                })
                .catch((error) => {
                    console.log(error);
                });

            GetCurrentUser({})
                .then((result) => {
                    console.log(result);
                    this.currentUser = result;
                    this.curreentuserfirstname = this.currentUser.FirstName;
                    console.log(this.curreentuserfirstname);
                    this.curreentuserlastname = this.currentUser.LastName;
                    console.log(this.curreentuserfirstname);
                    this.curreentuserMobilePhone = this.currentUser.MobilePhone;
                    this.curreentuserphone = this.currentUser.Phone;
                    this.curreentuseremail = this.currentUser.MM_Email__c;
                    this.curreentuserLICENSE = this.currentUser.LICENSE__c;
                    this.curreentuserBigTitle = this.currentUser.BIG_Title__c;
                    this.curreentuserSignatureimg = this.currentUser.Signature_img__c;
                    this.curreentuserSignature = this.currentUser.Signature__c
                    console.log("this.curreentuserSignature " + this.curreentuserSignature);
                })
                .catch((error) => {
                    console.log(error);
                });

            this.handleCallCreated();
            this.handleNoteCreated();
            this.handleLetter();
        }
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
    loghandleChange(event) {
        if (event.detail.value === "Left Message") {
            this.areDetailsVisible = true;
        } else if (event.detail.value === "Follow up") {
            this.areDetailsVisible = true;
        } else if (event.detail.value === "Meaningful Discussion") {
            this.areDetailsVisible = true;
            this.SendVisible = true;
        } else if (event.detail.value === "Open") {
            this.areDetailsVisible = false;
        } else if (event.detail.value === "Unreachable w/ Provided Info") {
            this.areDetailsVisible = false;
        }
    }
    sendChange(event) {
        if (event.detail.value === "Yes") {
            this.isLetterSend = true;
        } else {
            this.isLetterSend = false;
        }
    }
    handleCallCreated() {
        console.log("this.propertyid" + this.propertyid);
        console.log("this.ownerid" + this.ownerid);
        GetLogACallByPropertyOwner({
                pid: this.propertyid,
                oid: this.ownerid
                    //pid: this.selectedPropertyID,
                    //oid: this.selectedOwnerID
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
        //this.closeCallModal();
        //console.log("this.callList"+this.callList);
    }

    handleLetter() {
        //console.log("this.propertyid" + this.propertyid);
        //console.log("this.ownerid" + this.ownerid);
        GetLettersByPropertyOwner({
                pid: this.propertyid,
                oid: this.ownerid
                    //pid: this.selectedPropertyID,
                    //oid: this.selectedOwnerID
            })
            .then((result) => {
                console.log(result);
                this.letterList = result;
                this.openCallModal();
            })
            .catch((error) => {
                console.log(error);
            });

    }
    handleNoteCreated() {
        //console.log("this.ownerid" + this.ownerid);

        getNotesByPropertyID({ pid: this.ownerid })
            .then((result) => {
                console.log(result);
                if (this.notesList) {
                    this.notesList = result;
                    //console.log("notes1 " + this.notesList);
                    //console.log(result);
                } else {
                    this.notesList = result;
                    //console.log("notes1 " + this.notesList);
                    //console.log(result);
                }
                this.openCallModal();
            })
            .catch((error) => {
                console.log(error);
            });
    }

    handleCallCreated1() {
        // Run code when account is created.
        //console.log("ahmad");
        this.callListShow = true;
        this.newCallForm = false;
        //this.searchProperties();
        this.handleCallCreated();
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

    openmodal() {
        //this.openmodelv = true;
        this.noteListShow = true;
        this.editNoteForm = false;
        this.newNoteForm = false;
    }
    openNewNote() {
        this.noteListShow = false;
        this.editNoteForm = false;
        this.newNoteForm = true;
    }
    newCallModel() {
        this.callListShow = false;
        this.isLetterSend = false;
        this.newCallForm = true;

        //this.noteListShow = false;
    }
    handleSubmitLog(event) {
        /*console.log('onsubmit event recordEditForm');
        console.log(event.detail.fields);
        console.log(this.emailBody);
        if(this.emailBody != null && this.emailBody != ""){}
        this.str = this.emailBody;
        var count = (this.str.match(/{Cell Phone}/g) || []).length;
        console.log(count + "count");
        var count1 = (this.str.match(/{MM Email}/g) || []).length;
        console.log(count1 + "count1");
        this.str = this.str.replace("<!DOCTYPE html>", "");
        this.str = this.str.replace("<html>", "");
        this.str = this.str.replace("<head>", "");
        this.str = this.str.replace("</head>", "");
        //this.str = this.str.replace("<body>", "");
        //this.str = this.str.replace("<div>", "");
        //this.str = this.str.replace("</div>", "");
        //this.str = this.str.replace("</body>", "");
        this.str = this.str.replace("</html>", "");
        this.str = this.str.replace("(Date)",this.sendDateLetter);
        this.str = this.str.replace("(Client Name)", this.titleCase(this.ownerName));
        this.str = this.str.replace("(Address)", this.titleCase(this.ownerAddress));
        var cityState =
        this.titleCase(this.ownerCity) + ", " + this.ownerState + ", " + this.ownerZip;
        this.str = this.str.replace("(City, State ZIP)", cityState);
        this.str = this.str.replace("(Mailing Name)", this.titleCase(this.ownerName));
        this.str = this.str.replace("(property address)", this.proname);
        if(this.curreentuserSignature !=null && this.curreentuserSignature != '' ){
          this.str = this.str.replace('{Signature}', this.curreentuserSignatureimg);
          console.log("this.curreentuserSignature"+this.curreentuserSignatureimg);
        }
        else{
          this.str = this.str.replace('{Signature}',"<br/><br/><br/>");
          console.log("console.log(this.curreentuserSignature);"+this.curreentuserSignature);
        }
        if(this.userSignature !=null && this.userSignature != '' ){
          this.str = this.str.replace('{Signature}', this.userSignatureimg);
          console.log("userSignature"+this.userSignatureimg);
        }
        else{
          this.str = this.str.replace('{Signature}',"<br/><br/><br/>");
          
        }
        if(count == 3){
          if (this.curreentuserMobilePhone) {
            console.log("this.curreentuserphone"+this.curreentuserMobilePhone);
            this.str = this.str.replace("{Cell Phone}", this.curreentuserMobilePhone);
          } else {
            this.str = this.str.replace("{Cell Phone} or", "");
          }
          this.str = this.str.replace("{MM Email}", this.curreentuseremail);
        }
    
        this.str = this.str.replace("{First Name}", this.titleCase(this.curreentuserfirstname));
        this.str = this.str.replace("{Last Name}", this.titleCase(this.curreentuserlastname));
        if (this.curreentuserphone) {
          this.str = this.str.replace("{Office Phone}", this.curreentuserphone);
          this.str = this.str.replace("Direct:","Direct :");
        } else {
          this.str = this.str.replace("{Office Phone}", "");
          this.str = this.str.replace("Direct:","");
        }
        if (this.curreentuserMobilePhone) {
          this.str = this.str.replace("{Cell Phone}", this.curreentuserMobilePhone);
          this.str = this.str.replace("Cell:","Cell :");
        } else {
          this.str = this.str.replace("{Cell Phone}", "");
          this.str = this.str.replace("Cell:","");
        }
    
    
        this.str = this.str.replace("{MM Email}", this.curreentuseremail);
        if(this.curreentuserLICENSE != null && this.curreentuserLICENSE != ''){
          this.str = this.str.replace("{License}", this.curreentuserLICENSE);
        }
        else{
          this.str = this.str.replace("{License}", "");
        }
        if(this.curreentuserBigTitle != null && this.curreentuserBigTitle != ''){
          this.str = this.str.replace("{BIG Title}", this.curreentuserBigTitle);
        }
        else{
          this.str = this.str.replace("{BIG Title}","");
        }
    
    
        if(this.userFirstName != null && this.userFirstName != ""){
          this.str = this.str.replace("{First Name}", this.titleCase(this.userFirstName));
        }else{
          this.str = this.str.replace("{First Name}", "");
        }
        if(this.userLastName != null && this.userLastName != ""){
          this.str = this.str.replace("{Last Name}", this.titleCase(this.userLastName));
        }else{
          this.str = this.str.replace("{Last Name}", "");
        }
        if(this.userMobilePhone != null && this.userMobilePhone  != ""){
          console.log("this.userMobilePhone"+this.userMobilePhone);
          this.str = this.str.replace("{Cell Phone}", this.userMobilePhone );
        }else{
          this.str = this.str.replace("{Cell Phone}", "");
          this.str = this.str.replace("Cell:","");
        }if(this.userPhone != null && this.userPhone != ""){
          this.str = this.str.replace("{Office Phone}", this.userPhone);
        }else{
          this.str = this.str.replace("{Office Phone}", "");
          this.str = this.str.replace("Direct:","");
        }if(this.userEmail != null && this.userEmail != ""){
          this.str = this.str.replace("{MM Email}", this.userEmail);
        }else{
          this.str = this.str.replace("{MM Email}", "");
        }
        this.str = this.str.replace("(Director Phone)", this.userPhone);
        this.str = this.str.replace("(Director Email)", this.userEmail);
        if(this.userLICENSE != null && this.userLICENSE != ''){
          this.str = this.str.replace("{License}", this.userLICENSE);
        }
        else{
          this.str = this.str.replace("{License}", "");
        }
        if(this.userBigTitle != null && this.userBigTitle != ''){
          this.str = this.str.replace("{BIG Title}", this.userBigTitle);
        }
        else{
          this.str = this.str.replace("{BIG Title}","");
        }

    
    
    
    
        this.str = this.str.trim();*/
        this.str = submitLog(this.emailBody, this.sendDateLetter, this.ownerName, this.ownerAddress, this.ownerCity,
            this.ownerState, this.ownerZip, this.proname, this.curreentuserSignature, this.curreentuserSignatureimg,
            this.userSignature, this.userSignatureimg, this.curreentuserMobilePhone, this.curreentuseremail,
            this.curreentuserfirstname, this.curreentuserlastname, this.curreentuserphone, this.curreentuserLICENSE,
            this.curreentuserBigTitle, this.userFirstName, this.userLastName, this.userMobilePhone, this.userPhone, this.userEmail,
            this.userLICENSE, this.userBigTitle
        );
        this.emailHTMLBody = this.str;
        console.log(this.emailHTMLBody);
        this.emailBody = this.str;
    }
}