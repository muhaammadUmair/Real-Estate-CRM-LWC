import { LightningElement, track, wire, api } from "lwc";
import GetOwnersByPropertyID1 from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetOwnerDetail";
import SetPrimaryOwnersByPropertyID from "@salesforce/apexContinuation/MasterPropertySearchPageController.SetPrimaryOwnersByPropertyID";
import GetOwnerPhones from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetOwnerPhones";
import GetPropetyOwner from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetPropetyOwner";
import getMarkStatusResearched from "@salesforce/apexContinuation/PropertyOwnerController.getMarkStatusResearched";
import GetCurrentUserProfile from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCurrentUserProfile"
import GetObjectName from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetObjectName";
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { hideSpinner, showSpinner } from 'c/util';

export default class PropertyOwnerManager extends LightningElement {
    @api recordId;
    @api objectApiName;
    @api selectedpropertyid;
    @track a = "";
    @track a1 = "";
    @track a2 = "";
    @track a3 = "";
    @track a4 = "";
    @track a5 = "";
    @track a6 = "";
    @track a7 = "";
    @track a8 = "";
    @track a9 = "";
    @track ownersList = "";
    @track ownerphonelist = "";
    @track propertyid = "";
    @track ownerid = "";
    @track primary = "";
    @track primary1 = "";
    @track primary2 = "";
    @track primary3 = "";
    @track primary4 = "";
    @track primary5 = "";
    @track primary6 = "";
    @track primary7 = "";
    @track primary8 = "";
    @track primary9 = "";
    @track primaryOwnerID = '';
    @track primaryCheckValue = '';
    @track spin;
    @track returnOptions = [];
    @track propertyList = [];
    @track ownerLayout = false;
    @track isObectAccount = true;

    @track currentUserProfile;
    @track communitySetting;

    @wire(GetOwnersByPropertyID1)
    wiredContinuation;
    @wire(getMarkStatusResearched)
    wiredContinuation;
    @wire(SetPrimaryOwnersByPropertyID)
    wiredContinuation;
    connectedCallback() {
        if (this.recordId != null && this.recordId != '') {
            GetObjectName({
                    objid: this.recordId
                })
                .then((result) => {
                    this.objectName = result;
                    if (this.objectName == 'Account') {
                        this.ownerLayout = true;
                        GetPropetyOwner({ aid: this.recordId }).then((result) => {
                                this.propertyList = [];
                                this.propertyList = result;
                                this.getPropertId();
                            })
                            .catch((error) => {});
                    } else {}
                })
                .catch((error) => {});
        } else {
            this.ownerLayout = false;
        }
        console.log('this.ownerLayout = true;', this.ownerLayout);
    }
    markStatusResearched(event) {
        getMarkStatusResearched({ ownerID: this.recordId })
            .then((result) => {
                const ev = new ShowToastEvent({
                    title: 'Status is updated',
                    variant: 'success',
                    message: 'Status is updated.',
                });
                this.dispatchEvent(ev);
            })
            .catch((error) => {
                const ev = new ShowToastEvent({
                    title: 'Something went wrong',
                    variant: 'error',
                    message: error,
                });
                this.dispatchEvent(ev);

            });
    }
    @track ownersLists;
    @track primaryOwnerID = "";
    @track ownerids = [];
    @api
    getOwnerPhones(ProId, CurrentOwnerId, primaryOwnerID, currentProfile, communitySetting) {
        this.currentUserProfile = currentProfile;
        this.communitySetting = communitySetting;
        console.log('this.propertyid', this.propertyid);
        console.log('this.ownerid', this.ownerid);
        this.propertyid = ProId;
        this.ownerid = CurrentOwnerId;
        if (this.ownerid != null && this.ownerid != '') {
            showSpinner(this);
            GetOwnerPhones({ aid: CurrentOwnerId, pid: ProId, check: this.ownerLayout }).then((result) => {
                    this.ownersList = [];

                    result.forEach(element => {
                        element.primaryOwnerRadio = [{ label: "Primary", value: element[0].Owner__c }];
                        element.oName = element[0].Owner__r.Name;
                        if (element[0].Owner__c == primaryOwnerID) {
                            element.showPrmary = true;
                        } else {
                            element.showPrmary = false;
                        }
                    });
                    console.log('result.Id', result);
                    this.ownersList = result;
                    setTimeout(
                        function() {
                            var currentProfile = this.currentUserProfile;
                            var communitySetting = this.communitySetting;
                            this.template
                                .querySelectorAll("c-get-owner-phones-child")
                                .forEach((element) => {
                                    element.ownerPhones(
                                        this.propertyid,
                                        this.ownersList,
                                        currentProfile,
                                        communitySetting
                                    );
                                });
                        }.bind(this),
                        1000
                    );
                    hideSpinner(this);
                })
                .catch((error) => {
                    hideSpinner(this);
                });
        }


    }

    handleFeedClick(event) {
        var opid = event.detail;
        var currentProfile = this.currentUserProfile;
        var communitySetting = this.communitySetting;
        showSpinner(this);
        setTimeout(
            function() {
                this.template.querySelectorAll("c-chatter-feed").forEach((element) => {
                    element.openChatter(opid, currentProfile, communitySetting);
                });
            }.bind(this),
            1000
        );
        hideSpinner(this);
    }
    getPropertId() {
        var populateProperty = [];
        if (this.propertyList) {
            this.propertyList.forEach((ele, ind) => {
                populateProperty.push({ label: ele.Property__r.Name, value: ele.Property__c, obj: ele });
            });
        }
        this.returnOptions = populateProperty;

    }
    @track ownerPhones = true;
    handleChange(event) {
        this.ownerPhones = false;
        this.propertyid = event.detail.value;

        this.getOwnerPhones(this.propertyid, this.recordId);
    }
    get Primaryoptions1() {
        return [
            { label: ' Primary', value: "1" }
        ];
    }
    get Primaryoptions2() {
        return [
            { label: ' Primary', value: "2" }
        ];
    }
    get Primaryoptions3() {
        return [
            { label: ' Primary', value: "3" }
        ];
    }
    get Primaryoptions4() {
        return [
            { label: ' Primary', value: "4" }
        ];
    }
    get Primaryoptions5() {
        return [
            { label: ' Primary', value: "5" }
        ];
    }
    get Primaryoptions6() {
        return [
            { label: ' Primary', value: "6" }
        ];
    }
    get Primaryoptions7() {
        return [
            { label: ' Primary', value: "7" }
        ];
    }
    get Primaryoptions8() {
        return [
            { label: ' Primary', value: "8" }
        ];
    }
    get Primaryoptions9() {
        return [
            { label: ' Primary', value: "9" }
        ];
    }
    get Primaryoptions10() {
        return [
            { label: ' Primary', value: "10" }
        ];
    }
    get OwnerPhoneoptions() {
        return [
            { label: "Good", value: "Good" },
            { label: "Bad", value: "Bad" },
            { label: "Unknown", value: "Unknown" }
        ];

    }
    get OwnerbuPhoneoptions() {

    }
    handleChangeprimaryphone1(event) {
        this.primaryCheckValue = '1';
        var aaccInd = parseInt(event.target.label);
        var thisOwner = this.ownersList[aaccInd];
        if (this.a != null && this.a != "") {
            thisOwner.Primary_Phone__c = this.a;
        } else {
            thisOwner.Primary_Phone__c = thisOwner.Phone;
        }


        thisOwner.IsPrimary__c = true;
        return true;
    }
    handleChangePrimaryOwner(event) {
        var aaccInd = parseInt(event.target.label);
        var thisOwner = this.ownersList[aaccInd];
        SetPrimaryOwnersByPropertyID({ proID: this.propertyid, ownerId: thisOwner.Id })
            .then((result) => {
                const ev = new ShowToastEvent({
                    title: 'Phone Updated',
                    variant: 'success',
                    message: result,

                });
                this.dispatchEvent(ev);
                var i = 0;
                this.ownersList.forEach((each) => {
                    if (aaccInd == i) {
                        each.iscurrent = true;
                        this.primaryOwnerID = each.Id;
                    } else {
                        each.iscurrent = false;
                    }
                    i++;
                });
            }).catch((error) => {

            });
    }
    handleChangeprimaryphone2(event) {
        this.primaryCheckValue = '2';
        const accInd = parseInt(event.target.label);

        if (this.a1 != null && this.a1 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a1;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Title_Phone2__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;


    }
    handleChangeprimaryphone3(event) {
        this.primaryCheckValue = '3';
        var aaccInd = parseInt(event.target.label);
        var thisOwner = this.ownersList[aaccInd];
        if (this.a2 != null && this.a2 != "") {
            thisOwner.Primary_Phone__c = this.a2;
        } else {
            thisOwner.Primary_Phone__c = thisOwner.Title_Phone3__c;
        }
        return true;
    }
    handleChangeprimaryphone4(event) {
        this.primaryCheckValue = '4';
        const accInd = parseInt(event.target.label);
        if (this.a3 != null && this.a3 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a3;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Title_Phone4__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;

    }
    handleChangeprimaryphone5(event) {
        this.primaryCheckValue = '5';
        const accInd = parseInt(event.target.label);
        if (this.a4 != null && this.a4 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a4;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone5__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;

    }
    handleChangeprimaryphone6(event) {
        this.primaryCheckValue = '6';
        const accInd = parseInt(event.target.label);
        if (this.a5 != null && this.a5 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a5;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone6__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;

    }
    handleChangeprimaryphone7(event) {
        this.primaryCheckValue = '7';
        const accInd = parseInt(event.target.label);
        if (this.a6 != null && this.a6 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a6;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone7__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;

    }
    handleChangeprimaryphone8(event) {
        this.primaryCheckValue = '8';
        const accInd = parseInt(event.target.label);
        this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone8__c;
        if (this.a7 != null && this.a7 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a7;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone8__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;

    }
    handleChangeprimaryphone9(event) {
        this.primaryCheckValue = '9';
        const accInd = parseInt(event.target.label);
        if (this.a8 != null && this.a8 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a8;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone9__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;

    }
    handleChangeprimaryphone10(event) {
        this.primaryCheckValue = '10';
        const accInd = parseInt(event.target.label);
        if (this.a9 != null && this.a9 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a9;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone10__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;

    }
    handleChangeprimaryphone(event) {
        const accInd = parseInt(event.target.label);
        const val = event.detail.value;
        if (val == "1") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "2") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Title_Phone2__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "3") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Title_Phone3__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "4") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Title_Phone4__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "5") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone5__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "6") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone6__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "7") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone7__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "8") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone8__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "9") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone9__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "10") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone10__c;
            this.ownersList[accInd].IsPrimary__c = true;
        }


    }
    handlePhoneManagerSuccess(event) {
        const ev = new ShowToastEvent({
            title: 'Phone Updated',
            variant: 'success',
            message: 'Phone Updated successfully.',
        });
        showSpinner(this);
        this.dispatchEvent(ev);
        GetOwnersByPropertyID1({ aid: this.ownerid })
            .then((result) => {
                if (result != null && result.length > 0) {
                    result.forEach((each) => {
                        each.primaryOwnerRadio = [
                            { label: ' Primary', value: each.Id }
                        ];
                        if (each.Id == this.ownerId) {
                            each.iscurrent = true;
                            this.primaryOwnerID = each.Id;
                        } else {
                            each.iscurrent = false;
                        }
                        each.isShowForm = false;
                        each.FormLabel = "Show";
                        if (this.currentUserProfile == "Partner Community User") {
                            each.accHref = 'https://bigrealestate.force.com/homepage/s/detail/' + each.Id;

                        } else {
                            each.accHref = '/' + each.Id;
                        }

                        each.ShowPimary1 = false;
                        if (each.Phone_1_Status__c) {
                            if (each.Phone_1_Status__c == "Good") {
                                each.ShowPimary1 = true;
                            }
                        }
                        each.ShowPimary10 = false;
                        if (each.Phone_10_Status__c) {
                            if (each.Phone_10_Status__c == "Good") {
                                each.ShowPimary10 = true;
                            }
                        }
                        each.ShowPimary2 = false;
                        if (each.Phone_2_Status__c) {
                            if (each.Phone_2_Status__c == "Good") {
                                each.ShowPimary2 = true;
                            }
                        }
                        each.ShowPimary3 = false;
                        if (each.Phone_3_Status__c) {
                            if (each.Phone_3_Status__c == "Good") {
                                each.ShowPimary3 = true;
                            }
                        }
                        each.ShowPimary4 = false;
                        if (each.Phone_4_Status__c) {
                            if (each.Phone_4_Status__c == "Good") {
                                each.ShowPimary4 = true;
                            }
                        }
                        each.ShowPimary5 = false;
                        if (each.Phone_5_Status__c) {
                            if (each.Phone_5_Status__c == "Good") {
                                each.ShowPimary5 = true;
                            }
                        }
                        each.ShowPimary6 = false;
                        if (each.Phone_6_Status__c) {
                            if (each.Phone_6_Status__c == "Good") {
                                each.ShowPimary6 = true;
                            }
                        }
                        each.ShowPimary7 = false;
                        if (each.Phone_7_Status__c) {
                            if (each.Phone_7_Status__c == "Good") {
                                each.ShowPimary7 = true;
                            }
                        }
                        each.ShowPimary8 = false;
                        if (each.Phone_8_Status__c) {
                            if (each.Phone_8_Status__c == "Good") {
                                each.ShowPimary8 = true;
                            }
                        }
                        each.ShowPimary9 = false;
                        if (each.Phone_9_Status__c) {
                            if (each.Phone_9_Status__c == "Good") {
                                each.ShowPimary9 = true;
                            }
                        }
                        if (each.Phone != null && each.Phone != "") {
                            each.primary = true;

                        } else {
                            each.primary = false;

                        }
                        if (each.Title_Phone2__c != null && each.Title_Phone2__c != "") {
                            each.primary1 = true;

                        } else {
                            each.primary1 = false;

                        }
                        if (each.Title_Phone3__c != null && each.Title_Phone3__c != "") {
                            each.primary2 = true;

                        } else {
                            each.primary2 = false;

                        }
                        if (each.Title_Phone4__c != null && each.Title_Phone4__c != "") {
                            each.primary3 = true;

                        } else {
                            each.primary3 = false;

                        }
                        if (each.Phone5__c != null && each.Phone5__c != "") {
                            each.primary4 = true;

                        } else {
                            each.primary4 = false;

                        }
                        if (each.Phone6__c != null && each.Phone6__c != "") {
                            each.primary5 = true;

                        } else {
                            each.primary5 = false;

                        }
                        if (each.Phone7__c != null && each.Phone7__c != "") {
                            each.primary6 = true;

                        } else {
                            each.primary6 = false;

                        }
                        if (each.Phone8__c != null && each.Phone8__c != "") {
                            each.primary7 = true;

                        } else {
                            each.primary7 = false;

                        }
                        if (each.Phone9__c != null && each.Phone9__c != "") {
                            each.primary8 = true;

                        } else {
                            each.primary8 = false;

                        }
                        if (each.Phone10__c != null && each.Phone10__c != "") {
                            each.primary9 = true;

                        } else {
                            each.primary9 = false;

                        }


                    });
                }
                hideSpinner(this);
                this.ownersList = result;

            })
            .catch((error) => {
                hideSpinner(this);

            });

        var opid = true;
        const selectedEvent = new CustomEvent("phoneupdate", {
            detail: opid
        });
        this.dispatchEvent(selectedEvent);

    }
    handleChangestatus(event) {
        const accInd = parseInt(event.target.label);
        ////console.log("this.primary"+accInd);
        if (event.target.name == "radioGroup-1") {
            this.ownersList[accInd].Phone_1_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary1 = true;

            } else {
                this.ownersList[accInd].ShowPimary1 = false;
                this.ownersList[accInd].IsPrimary__c = false;
            }
        } else if (event.target.name == "radioGroup-2") {
            ////console.log("this.primary"+accInd);
            this.ownersList[accInd].Phone_2_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary2 = true;
            } else {
                this.ownersList[accInd].ShowPimary2 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        } else if (event.target.name == "radioGroup-3") {
            this.ownersList[accInd].Phone_3_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary3 = true;

            } else {
                this.ownersList[accInd].ShowPimary3 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        } else if (event.target.name == "radioGroup-4") {
            this.ownersList[accInd].Phone_4_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary4 = true;

            } else {
                this.ownersList[accInd].ShowPimary4 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        } else if (event.target.name == "radioGroup-5") {
            this.ownersList[accInd].Phone_5_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary5 = true;

            } else {
                this.ownersList[accInd].ShowPimary5 = false;
                this.ownersList[accInd].IsPrimary__c = false;
                this.status5 = 0;
            }
        } else if (event.target.name == "radioGroup-6") {
            this.ownersList[accInd].Phone_6_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary6 = true;

            } else {
                this.ownersList[accInd].ShowPimary6 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        } else if (event.target.name == "radioGroup-7") {
            this.ownersList[accInd].Phone_7_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary7 = true;

            } else {
                this.ownersList[accInd].ShowPimary7 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        } else if (event.target.name == "radioGroup-8") {
            this.ownersList[accInd].Phone_8_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary8 = true;

            } else {
                this.ownersList[accInd].ShowPimary8 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        } else if (event.target.name == "radioGroup-9") {
            this.ownersList[accInd].Phone_9_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary9 = true;

            } else {
                this.ownersList[accInd].ShowPimary9 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        } else if (event.target.name == "radioGroup-10") {
            this.ownersList[accInd].Phone_10_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary10 = true;

            } else {
                this.ownersList[accInd].ShowPimary10 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        }


    }
    phonechange(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            this.ownersList[accInd].primary = true;
            this.a = event.detail.value;

        } else {
            this.ownersList[accInd].primary = false;

        }
    }
    phonechange1(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            this.ownersList[accInd].primary1 = true;
            this.a1 = event.detail.value;
        } else {
            this.ownersList[accInd].primary1 = false;

        }
    }
    phonechange2(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            this.ownersList[accInd].primary2 = true;
            this.a2 = event.detail.value;
        } else {
            this.ownersList[accInd].primary2 = false;

        }
    }
    phonechange3(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            this.ownersList[accInd].primary3 = true;
            this.a3 = event.detail.value;
        } else {
            this.ownersList[accInd].primary3 = false;

        }
    }
    phonechange4(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            this.ownersList[accInd].primary4 = true;
            this.a4 = event.detail.value;
        } else {
            this.ownersList[accInd].primary4 = false;

        }
    }
    phonechange5(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            this.ownersList[accInd].primary5 = true;
            this.a5 = event.detail.value;
        } else {
            this.ownersList[accInd].primary5 = false;

        }
    }
    phonechange6(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            this.ownersList[accInd].primary6 = true;
            this.a6 = event.detail.value;
        } else {
            this.ownersList[accInd].primary6 = false;

        }
    }
    phonechange7(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            this.ownersList[accInd].primary7 = true;
            this.a7 = event.detail.value;
        } else {
            this.ownersList[accInd].primary7 = false;

        }
    }
    phonechange8(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            this.ownersList[accInd].primary8 = true;
            this.a8 = event.detail.value;
        } else {
            this.ownersList[accInd].primary8 = false;

        }
    }
    phonechange9(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            this.ownersList[accInd].primary9 = true;
            this.a9 = event.detail.value;
        } else {
            this.ownersList[accInd].primary9 = false;

        }
    }
    RefreshDataTable(event) {

        var opid = event.detail;
        if (this.recordId != null && this.recordId != '') {
            this.getOwnerPhones(this.propertyid, this.ownerid);
        }
        const selectedEvent = new CustomEvent("phoneupdate", {
            detail: opid
        });
        this.dispatchEvent(selectedEvent);
    }
    @track showInsert = false;
    @track phone;
    @track phoneStatus;
    @track phoneType;
    @track isPrimary;
    @track isPublic;
    @track origin = 'Manual';
    @track Name;
    @track externalID;
    @track trimOwnerId;
    handleNewClick() {
        this.showInsert = true;
    }
    handleBackClick() {
        this.showInsert = false;
    }
    handlePhoneChange(event) {
        console.log(' this.Nameevent.detail.value', event.detail.value);
        this.Name = event.detail.value;
        this.trimOwnerId = this.ownerid;

        if (this.trimOwnerId.length > 15) {
            this.trimOwnerId = this.trimOwnerId.substring(0, 15);
        }

        this.externalID = this.trimOwnerId + ' ' + this.Name;

    }
    handleCallCreated1() {
        this.showInsert = false;
        var opid = 'newPhone';
        const selectedEvent = new CustomEvent("phoneupdate", {
            detail: opid
        });
        this.dispatchEvent(selectedEvent);
    }
    handleChangePhoneType(event) {
        console.log('event.detail.value', event.detail.value);
        this.phoneType = event.detail.value;
        if (this.phoneType == 'Researched') {
            const ev = new ShowToastEvent({
                title: 'Your are not able to select Researched ',
                variant: 'error',
                message: this.phoneStatus,
            });
            this.dispatchEvent(ev);
            this.phoneType = 'None';
        }
    }
    @track isFix = false;
    @track isFixClass = '';
    @track showEmail = false;
    clickFix(event) {
        this.isFix = true;
        this.isFixClass = 'fix-to-left';

        var opid = 'fix';
        const selectedEvent = new CustomEvent("phoneupdate", {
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
}