import { LightningElement, api, track, wire } from "lwc";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
//import getSearchProperties from "@salesforce/apexContinuation/C_SearchPropertyController.getSearchProperties";
import getSearchProperties from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetSearchforOwners";
import getSearchPropertiesCounts from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetSearchforOwnersCounts";
import getSearchforStatusCounts from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetSearchforStatusCounts";
import getIsOwnerCreated from "@salesforce/apexContinuation/MasterPropertySearchPageController.isOwnerCreated";
import getNotesByPropertyID from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetNotesByPropertyID";
import getPropertiesByOwnerID from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetPropertiesByOwnerID";
import getReonomyLWCPropertyID from "@salesforce/apexContinuation/ReonomyPropertyDetialsController.getReonomyLWCPropertyID";
import GetSaveLogACall from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetSaveLogACall";
import GetLogACallByPropertyOwner from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetLogACallByPropertyOwner";
import SaveSearch from "@salesforce/apexContinuation/MasterPropertySearchPageController.SaveSearch";
import SaveSearchByOwnerId from "@salesforce/apex/MasterPropertySearchPageController.SaveSearchByOwnerId";
import GetMerketsDetails from "@salesforce/apex/MasterPropertySearchPageController.GetMerketsDetails";
import GetCurrentUser from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCurrentUser";
import getAttemptDate from "@salesforce/apexContinuation/MasterPropertySearchPageController.getAttemptDate";
import getPhoneUpdate from "@salesforce/apexContinuation/MasterPropertySearchPageController.getPhoneUpdate";
import GetCurrentUserProfile from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCurrentUserProfile";
import My_Resource from '@salesforce/resourceUrl/likelytosellicon';
import GetProjectedIncome from "@salesforce/apex/PipelineReportController.getProjectedIncome";
import GetCommunitySetting from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetCommunitySetting";
import { timeDifference } from 'c/util';
import { hideSpinner, showSpinner } from "c/util";

//import GetOwnersByPropertyID from "@salesforce/apex/MasterPropertySearchPageController.GetOwnersByPropertyID";

import CALL_OBJECT from "@salesforce/schema/Task";
import NOTE_OBJECT from "@salesforce/schema/Note__c";
import NAME_FIELD from "@salesforce/schema/Note__c.Name";
import CONTENT_FIELD from "@salesforce/schema/Note__c.Content__c";
const actions = [
    { label: "Show details", name: "show_details" },
    { label: "Delete", name: "delete" }
];
const noteActions = [
    { label: "Edit", name: "edit_note" },
    { label: "Delete", name: "delete" }
];
const columns = [{
        label: "Property Name",
        fieldName: "PropertyNameURL",
        type: "url",
        sortable: true,
        typeAttributes: {
            label: { fieldName: "PropertyName" },
            target: "_blank",
            tooltip: { fieldName: "PropertyName" }
        }
    },
    {
        label: "Primary Owner",
        fieldName: "PrimaryOwnerURL",
        type: "url",
        sortable: true,
        typeAttributes: {
            label: { fieldName: "PrimaryOwnerName" },
            target: "_blank",
            tooltip: { fieldName: "PrimaryOwnerName" }
        }
        /*
           label: "Primary Owner",
           type: "button",
           typeAttributes: {
             name: "getProp",
             label: { fieldName: "PrimaryOwnerName" },
             title: "List Of Properties",
             value: "test",
             tooltip: { fieldName: "PrimaryOwnerName" }
           },*/
        //fixedWidth: 10
    },
    { label: "Status", fieldName: "status", fixedWidth: 115, sortable: false },
    {
        label: "GBD Status",
        /*fieldName: "gbdstatus",*/
        fixedWidth: 50,
        sortable: false,
        cellAttributes: { iconName: { fieldName: "dynamicIcon" } }
    },
    {
        label: 'Likely To Sell',
        fixedWidth: 50,
        fieldName: 'profile_image',
        type: 'image',
        cellAttributes: { class: { fieldName: "likelyToSell" } }
    },
    /*{
        label: "likely To Sell",
        fieldName: "profile_image",
        sortable: false,
        typeAttributes: {
            img: "profile_image",
            disabled: false,
            value: "test"
        }
    },*/
    { label: "Last Contacted", fieldName: "LastContacted", sortable: true },
    //{ label: 'Notes', fieldName: 'Notes', editable:true},
    {
        //label: "No Of Units",
        label: "Units",
        fieldName: "NoOfUnits",
        sortable: true,
        fixedWidth: 50
    },
    {
        //label: "No Of Properties Owned",
        label: "Properties",
        fieldName: "NoPropinOwned",
        sortable: true,
        fixedWidth: 50
    },
    {
        label: "Phone ",
        fieldName: "PhoneNumber",
        sortable: false,
        cellAttributes: { class: { fieldName: "dynamicIcon1" } }
    },
    {
        label: "Attempt Date ",
        fieldName: "AttemptDate",
        sortable: false,
    },
    //{ label: 'No Prop In Result', fieldName: 'NoPropinresult'},
    {
        label: "",
        type: "button-icon",
        typeAttributes: {
            iconName: "utility:database",
            //label: 'Note',
            name: "getReonomy",
            title: "Get BIG Data",
            disabled: false,
            value: "test"
        },
        fixedWidth: 40
    },
    {
        label: "",
        type: "button-icon",
        typeAttributes: {
            iconName: "utility:user",
            //label: 'Note',
            name: "getProp",
            title: "SIDEBAR",
            disabled: false,
            value: "test"
        },
        fixedWidth: 40
    },
    /*{
      label: "",
      type: "button-icon",
      typeAttributes: {
        iconName: "utility:home",
        //label: 'Properties',
        name: "getProperties",
        title: "List Of Properties",
        disabled: false,
        value: "test"
      },
      fixedWidth: 40
    },
    {
      label: "",
      type: "button-icon",
      typeAttributes: {
        iconName: "utility:call",
        //label: 'Log A Call',
        name: "logACall",
        title: "Log A Call",
        disabled: false,
        value: "test"
      },
      fixedWidth: 40
    },
    {
      label: "",
      type: "button-icon",
      typeAttributes: {
        iconName: "utility:user",
        //label: 'Note',
        name: "userRecord",
        title: "All Owners",
        disabled: false,
        value: "test"
      },
      fixedWidth: 40
    },*/
    { label: "", fieldName: "EmptyCol", fixedWidth: 40 }

    //,{ type: 'action', typeAttributes: { rowActions: actions, menuAlignment: 'right' } }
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
const propertyColumns = [
    { label: "Name", fieldName: "pName" },
    //{ label: 'Parcal', fieldName: 'parcal' , fixedWidth: 110},
    {
        label: "GBD",
        type: "button",
        typeAttributes: {
            //iconName: 'utility:note',
            label: "GBD",
            name: "getReonomy",
            title: "editTitle",
            disabled: false,
            value: "test"
        },
        fixedWidth: 100
    },
    {
        label: "Detail",
        type: "button",
        typeAttributes: {
            //iconName: 'utility:note',
            label: "Detail",
            name: "getDetail",
            title: "editTitle",
            disabled: false,
            value: "test"
        },
        fixedWidth: 100
    }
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
export default class SearchPropertyFilter extends LightningElement {
    @track statusValue = "Open";
    @track totalRecords = 0;
    @track statusCount;
    @track count = false;
    @track value = "Save Search";
    @track LogAValue = "Open";
    //@track PotentialMotivationtoSellValue = "";
    //@track LookingforValue = "";
    //@track BuyerLocationValue = "";
    @track selectedrecord = "";
    @track PotentialMotivationtoSellSelectedValue = "";
    //@track PotentialMotivationtoSellValue = "";
    @track LookingforSelectedValue = "";
    //@track LookingforValue = "";
    @track BuyerLocationSelectedValue = "";
    //@track BuyerLocationValue = "";
    @track MarketOptionsValue = "";
    @track MarketSelectedOptionsValue = "";
    @track MarketOptions = "";
    @track NeighborhoodOptionsValue = "";
    @track NeighborhoodSelectedOptionsValue = "";
    @track NeighborhoodOptions = "";
    @track CityOptions = "";
    @track ZipOptions = "";
    @track columns = columns;
    @track noteColumns = noteColumns;
    @track propertyColumns = propertyColumns;
    @track callColumns = callColumns;
    @track sortFieldName = "";
    @track sortType = "";
    @track Searchname = "";
    @track filterKeyWord = "";
    @track streetName = "";
    @track cityAddress1 = "";
    @track stateAddress = "";
    @track zipAddress = "";
    @track numberOfUnit = "";
    @track numberOfUnitTo = "";
    @track yearBuilt = "";
    @track yearBuiltTo = "";
    @track buildingSF = "";
    @track buildingSFTo = "";
    @track zoningf = "";
    @track status = "Open";
    @track statusSelected = '';
    @track language = "English";
    @track gbdstatus = "";
    @track isPrimary = "";
    @track AttemptedDate = "";
    @track AttemptedDateTo = "";
    @track DateAcquired = "";
    @track DateAcquiredTo = "";
    @track lastContactedDate = "";
    @track lastContactedDateTo = "";
    @track numberOfProperties = "";
    @track numberOfPropertiesTo = "";
    @track numberOfMonthsOwned = "";
    @track offset = 0;
    @track likelytosellIcon = "";
    @track likelytosellIcon1 = "";
    @track profile_image = "";
    @track dynamicIcon = "";
    @track dynamicIcon1 = "";
    //@track attemptDate = '';
    @track dynamicIcon2 = "";
    @track likelyToSell = "";
    @track gbdChexbox = 'All';
    @track likelyChexbox = false;
    @track phoneChexbox = false;
    @track phoneChexbox1 = 'All';
    @track phoneChexbox2 = false;
    @track openmodelv = false;
    @track openmodelv1 = false;
    @track openpropertymodelv = false;
    @track opencallmodelv = false;
    @track noteID = "";
    @track editNoteForm = false;
    @track newNoteForm = false;
    @track noteListShow = false;
    @track newCallForm = false;
    @track callListShow = false;
    @track callList = "";
    @track callSubject = "Open";
    @track callComment = "";
    @track notesList = "";
    //@track ownersList = "";
    @track properties;
    @track propertiescsv;
    @track csvproperties = [];
    @track propertiesmap;
    @track ownerProperties;
    @track newProperties = [];
    @track loadMoreStatus = true;
    @track totalNumberOfRows;
    @track firstPageSize = 50;
    @track pageSize = 20;
    @track selectRecID = "";
    @track selectedOwnerName = "";
    @track selectedPropertyName = "";
    @track selectedPropertyID = "";
    @track selectedOwnerID = "";
    @track showData = false;
    @track showRecData = false;
    @track draftValues = [];
    @track defaultSortDirection = "asc";
    @track sortDirection = "asc";
    @track sortedBy;
    @track saveSearchList = [];
    @track saveSearchOptionsSelected = "";
    @track Setps = false;
    @track isProfileAgent = true;
    //@track isProfileAgent = false;
    @track isOwnerShow = false;
    @track showRightPanel = false;
    areDetailsVisible = false;
    @track mapMarkers = [];
    @track mapmarkersname = [];
    @track ownerFilterLabel = "Show";
    zoomLevel = 18;
    @track mapPropertyMarker = [];
    @track isIndexZero = true;
    @track isLastIndex = false;
    @track currentUserProfile;
    @track communitySetting;

    get PotentialMotivationtoSellValue() {
        return [
            { label: "Increase Cash Flow", value: "Increase Cash Flow" },
            { label: "1031 to Passive", value: "1031 to Passive" },
            { label: "Upgrade Location", value: "Upgrade Location" },
            { label: "Upgrade building", value: "Upgrade building" },
            { label: "Cash Out", value: "Cash Out" },
            { label: "Change Property Type", value: "Change Property Type" },
            { label: "Move Out of Area", value: "Move Out of Area" }
        ];
    }
    get LookingforValue() {
        return [
            { label: "GRM", value: "GRM" },
            { label: "CAP", value: "CAP" },
            { label: "UPSIDE", value: "UPSIDE" },
            { label: "PPSF BELOW AVERAGE", value: "PPSF BELOW AVERAGE" },
            { label: "PPU BELOW AVERAGEM", value: "PPU BELOW AVERAGE" },
            { label: "YEAR BUILT", value: "YEAR BUILT" }
        ];
    }
    get BuyerLocationValue() {
        return [
            { label: "Downtown LA", value: "Downtown LA" },
            { label: "East LA", value: "East LA" },
            { label: "West LA", value: "West LA" },
            { label: "West LA Beach Adjacent", value: "West LA Beach Adjacent" },
            { label: "Long Beach+", value: "Long Beach+" },
            {
                label: "South Bay | Beach Adjacent",
                value: "South Bay | Beach Adjacent"
            },
            { label: "South Bay", value: "South Bay" },
            { label: "OC | South", value: "OC | South" },
            { label: "OC | North", value: "OC | North" },
            { label: "OC | Beach Adjacent", value: "OC | Beach Adjacent" },
            { label: "Santa Clarita Valley", value: "Santa Clarita Valley" },
            { label: "Antelope Valley", value: "Antelope Valley" },
            { label: "SF Valley", value: "SF Valley" },
            { label: "SG Valley", value: "SG Valley" },
            { label: "Los Angeles Teritary", value: "Los Angeles Teritary" },
            { label: "USC Adjacent", value: "USC Adjacent" },
            { label: "Verdugos & SCV", value: "Verdugos & SCV" },
            { label: "Northwest LA", value: "Northwest LA" },
            { label: "Northeast LA", value: "Northeast LA" },
            { label: "Central LA", value: "Central LA" },
            { label: "Westside LA", value: "Westside LA" },
            { label: "Southeast LA", value: "Southeast LA" },
            { label: "Westside | Beach", value: "Westside | Beach" },
            { label: "Harbor", value: "Harbor" },
            { label: "San Gabriel Valley", value: "San Gabriel Valley" },
            { label: "San Fernando Valley", value: "San Fernando Valley" },
            { label: "South OC", value: "South OC" },
            { label: "Northeast OC", value: "Northeast OC" }
        ];
    }
    get options() {
        return [
            { label: "Open", value: "Open" },
            { label: "Left Message", value: "Left Message" },
            { label: "Follow up", value: "Follow up" },
            { label: "Meaningful Discussion", value: "Meaningful Discussion" }
        ];
    }
    get Checkboxoptions() {
        return [{ label: "Phone # Available ", value: "option1" }];
    }
    get GBDCheckboxoptions() {
        return [{ label: "Yes", value: "Yes" },
            { label: "No", value: "No" },
            { label: "All", value: "All" }
        ];
    }
    get LikelyCheckboxoptions() {
        return [{ label: "Yes", value: "Yes" },
            { label: "No", value: "No" },
            { label: "None", value: "None" }
        ];
    }
    get Checkboxoptions1() {
        return [
            { label: "All language", value: "All" },
            { label: "English Speaker", value: "English" },
            { label: "Spanish Speaker", value: "Spanish" },
        ];
    }
    get Checkboxoptions2() {
        return [{ label: "Beach Close", value: "option1" }];
    }
    get Checkboxoptions3() {
        return [{ label: "Likely to Sell", value: "option1" }];
    }
    get LogAoptions() {
        return [
            { label: "Open", value: "Open" },
            { label: "Left Message", value: "Left Message" },
            { label: "Follow up", value: "Follow up" },
            {
                label: "Unreachable w/ Provided Info",
                value: "Unreachable w/ Provided Info"
            },
            { label: "Meaningful Discussion", value: "Meaningful Discussion" }
        ];
    }
    get marketLabel() {
        if (
            this.MarketSelectedOptionsValue != "" &&
            this.MarketSelectedOptionsValue.length != 0
        ) {
            if (this.MarketSelectedOptionsValue.length > 1) {
                return `${this.MarketSelectedOptionsValue.join(" -- ")}`;
            } else {
                return `${this.MarketSelectedOptionsValue}`;
            }
        }
        return ``;
    }
    get cityLabel() {
        if (this.cityAddress1 != "" && this.cityAddress1.length != 0) {
            if (this.cityAddress1.length > 1) {
                return `${this.cityAddress1.join(" -- ")}`;
            } else {
                return `${this.cityAddress1}`;
            }
        }
        return ``;
    }
    get neighbourhoodLabel() {
        if (
            this.NeighborhoodSelectedOptionsValue != "" &&
            this.NeighborhoodSelectedOptionsValue.length != 0
        ) {
            if (this.NeighborhoodSelectedOptionsValue.length > 1) {
                return `${this.NeighborhoodSelectedOptionsValue.join(" -- ")}`;
            } else {
                return `${this.NeighborhoodSelectedOptionsValue}`;
            }
        }
        return ``;
    }
    get zipLabel() {
        if (this.zipAddress != "" && this.zipAddress.length != 0) {
            if (this.zipAddress.length > 1) {
                return `${this.zipAddress.join(" -- ")}`;
            } else {
                return `${this.zipAddress}`;
            }
        }
        return ``;
    }
    noteObject = NOTE_OBJECT;
    noteFields = [NAME_FIELD, CONTENT_FIELD];
    callObject = CALL_OBJECT;

    @wire(getSearchProperties)
    wiredContinuation;
    @wire(getNotesByPropertyID)
    wiredContinuation;
    /*@wire(GetOwnersByPropertyID)
    wiredContinuation;
    */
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

    @wire(GetMerketsDetails)
    wiredGetMerketsDetails({ error, data }) {
        GetCurrentUser({})
            .then((result) => {
                if (result.Profile.Name == "Partner Community User" && result.FirstName != 'Mike') {
                    this.isProfileAgent = false;
                }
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
    }

    UpdateMultiSelectOptions(OptionsLists) {
        if (
            this.MarketSelectedOptionsValue == "" ||
            this.MarketSelectedOptionsValue.length == 0
        ) {
            this.MarketOptions = OptionsLists.MarketsList;
        }
        if (this.cityAddress1 == "" || this.cityAddress1.length == 0) {
            this.CityOptions = OptionsLists.CitysList;
        }
        if (
            this.NeighborhoodSelectedOptionsValue == "" ||
            this.NeighborhoodSelectedOptionsValue.length == 0
        ) {
            this.NeighborhoodOptions = OptionsLists.NeighbourhoodsList;
        }
        if (this.zipAddress == "" || this.zipAddress.length == 0) {
            this.ZipOptions = OptionsLists.ZipList;
        }
    }


    @wire(SaveSearchByOwnerId)
    wiredSave({ error, data }) {
        if (data) {
            this.saveSearchList = data;
            this.saveSearchOptions();
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.saveSearchList = undefined;
        }
    }
    @track returnOptions = [];

    saveSearchOptions() {
        var populateSearch = [];
        if (this.saveSearchList) {
            this.saveSearchList.forEach((ele, ind) => {
                populateSearch.push({ label: ele.Name, value: "ind-" + ind, obj: ele });
            });
        }
        this.returnOptions = populateSearch;
    }
    handlesavevaluedelete(event) {
        this.saveSearchList = event.detail;
        this.saveSearchOptions();
    }

    loghandleChange(event) {
        if (event.detail.value === "Left Message") {
            this.areDetailsVisible = true;
        } else if (event.detail.value === "Follow up") {
            this.areDetailsVisible = true;
        } else if (event.detail.value === "Meaningful Discussion") {
            this.areDetailsVisible = true;
        } else if (event.detail.value === "Open") {
            this.areDetailsVisible = false;
        } else if (event.detail.value === "Unreachable w/ Provided Info") {
            this.areDetailsVisible = false;
        }
    }

    showMyDatePicker(event) {
        let dName = event.target.dataset.pickername;
        setTimeout(function() {
            let cDatepickers = this.template.querySelectorAll("c-date-picker");
            for (let i = 0; i < cDatepickers.length; i++) {
                if (cDatepickers[i].myNameIs() == dName) {
                    cDatepickers[i].showMe();
                    cDatepickers[i].initializeTime();
                }
            }
        }.bind(this), 100)
    }

    @track AttemptedDatesStr = '';
    @track attemptDateSelected = false;
    @track lastContactedDateSelected = false;
    @track DateAcquireSelected = false;
    AttemptedDateSelected(event) {
        let selectedDates = event.detail;
        this.AttemptedDatesStr = '';
        this.attemptDateSelected = true;
        if (selectedDates.length == 2) {
            this.AttemptedDate = selectedDates[0];
            this.AttemptedDateTo = selectedDates[1];
            var str = this.AttemptedDate;
            var res = str.split("-");
            var finalStr = res[1] + '-' + res[2] + '-' + res[0];
            var strTo = this.AttemptedDateTo;
            var resTo = strTo.split("-");
            var finalStrTo = resTo[1] + '-' + resTo[2] + '-' + resTo[0];
            this.AttemptedDatesStr = finalStr + " - " + finalStrTo;
        } else if (selectedDates.length == 1) {
            this.AttemptedDate = selectedDates[0];
            var str = this.AttemptedDate;
            var res = str.split("-");
            var finalStr = res[1] + '-' + res[2] + '-' + res[0];
            this.AttemptedDatesStr = finalStr;
        }
    }
    deleteAttemptValues(event) {
        this.AttemptedDate = '';
        this.AttemptedDateTo = '';
        this.AttemptedDatesStr = '';
        this.attemptDateSelected = false;
        let dName = event.target.dataset.pickername;
        setTimeout(function() {
            let cDatepickers = this.template.querySelectorAll("c-date-picker");
            for (let i = 0; i < cDatepickers.length; i++) {
                if (cDatepickers[i].myNameIs() == dName) {
                    cDatepickers[i].deleteTime();
                }
            }
        }.bind(this), 100)
    }

    @track lastContactedDateStr = '';
    LastContactDateSelected(event) {
        let selectedDates = event.detail;
        this.lastContactedDateStr = '';
        this.lastContactedDateSelected = true;
        if (selectedDates.length == 2) {
            this.lastContactedDate = selectedDates[0];
            this.lastContactedDateTo = selectedDates[1];
            var str = this.lastContactedDate;
            var res = str.split("-");
            var finalStr = res[1] + '-' + res[2] + '-' + res[0];
            var strTo = this.lastContactedDateTo;
            var resTo = strTo.split("-");
            var finalStrTo = resTo[1] + '-' + resTo[2] + '-' + resTo[0];
            this.lastContactedDateStr = finalStr + " - " + finalStrTo;
        } else if (selectedDates.length == 1) {
            this.lastContactedDate = selectedDates[0];
            var str = this.lastContactedDate;
            var res = str.split("-");
            var finalStr = res[1] + '-' + res[2] + '-' + res[0];
            this.lastContactedDateStr = finalStr;
        }
    }
    deletelastContactedValues(event) {
        this.lastContactedDate = '';
        this.lastContactedDateTo = '';
        this.lastContactedDateStr = '';
        this.lastContactedDateSelected = false;
        let dName = event.target.dataset.pickername;
        setTimeout(function() {
            let cDatepickers = this.template.querySelectorAll("c-date-picker");
            for (let i = 0; i < cDatepickers.length; i++) {
                if (cDatepickers[i].myNameIs() == dName) {
                    cDatepickers[i].deleteTime();
                }
            }
        }.bind(this), 100)
    }

    @track DateAcquiredStr = '';
    DateAcquiredSelected(event) {
        this.DateAcquireSelected = true;
        let selectedDates = event.detail;
        this.DateAcquiredStr = '';
        if (selectedDates.length == 2) {
            this.DateAcquired = selectedDates[0];
            this.DateAcquiredTo = selectedDates[1];
            var str = this.DateAcquired;
            var res = str.split("-");
            var finalStr = res[1] + '-' + res[2] + '-' + res[0];
            var strTo = this.DateAcquiredTo;
            var resTo = strTo.split("-");
            var finalStrTo = resTo[1] + '-' + resTo[2] + '-' + resTo[0];
            this.DateAcquiredStr = finalStr + " - " + finalStrTo;


        } else if (selectedDates.length == 1) {

            this.DateAcquired = selectedDates[0];
            var str = this.DateAcquired;
            var res = str.split("-");
            var finalStr = res[1] + '-' + res[2] + '-' + res[0];
            this.DateAcquiredStr = finalStr;
        }
    }

    deleteDateAcquiredValues(event) {
        this.DateAcquired = '';
        this.DateAcquiredTo = '';
        this.DateAcquiredStr = '';
        this.DateAcquireSelected = false;
        let dName = event.target.dataset.pickername;
        setTimeout(function() {
            let cDatepickers = this.template.querySelectorAll("c-date-picker");
            for (let i = 0; i < cDatepickers.length; i++) {
                if (cDatepickers[i].myNameIs() == dName) {
                    cDatepickers[i].deleteTime();
                }
            }
        }.bind(this), 100)
    }
    @track propertyFilterLabel = "Show";
    handlePropertyFilters(event) {
        if (this.Setps == false) {
            this.Setps = true;
            this.propertyFilterLabel = "Hide";
        } else if (this.Setps == true) {
            this.Setps = false;
            this.propertyFilterLabel = "Show";
        }
    }

    @track showMap;
    @track mapLabel;

    handleShowMap(event) {
        if (localStorage.getItem('myMap') != null) {
            const a = localStorage.getItem('myMap');
            if (a == 'Show') {
                this.showMap = true;
                //this.speedMode = true;
            } else if (a == 'Hide') {
                this.showMap = false;
                this.speedMode = false;
                const evt = new ShowToastEvent({
                    title: "Speed Mode",
                    message: "Speed Mode is OFF.",
                    variant: "success",
                    mode: "dismissable"
                });
                this.dispatchEvent(evt);
            }
        }
        if (this.showMap == false) {
            localStorage.setItem('myMap', 'Show');
            this.mapLabel = "Hide Map";
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-leaflet-example")
                        .forEach((element) => {
                            element.showMap(
                                this.propertiesmap
                            );
                        });
                }.bind(this),
                1000
            );
            this.showMap = true;
        } else if (this.showMap == true) {
            localStorage.setItem('myMap', 'Hide');
            this.mapLabel = "Show Map";
            this.showMap = false;
            const a = localStorage.getItem('myMap');
            const b = localStorage.getItem('Email');
            const c = localStorage.getItem('Detail');
            if (a == 'Hide' && b == 'Hide' && c == 'Hide') {
                localStorage.setItem('speedMode', 'true');
                this.speedMode = true;

                const evt = new ShowToastEvent({
                    title: "Speed Mode",
                    message: "Speed Mode is ON.",
                    variant: "success",
                    mode: "dismissable"
                });
                this.dispatchEvent(evt);
            }


        }

    }
    @track speedMode = true;
    handleSpeedMode(event) {
        if (this.speedMode == false) {
            localStorage.setItem('myMap', 'Hide');
            localStorage.setItem('Detail', 'Hide');
            localStorage.setItem('Email', 'Hide');
            localStorage.setItem('speedMode', 'true');
            this.mapLabel = "Show Map";
            setTimeout(
                function() {
                    this.template
                        .querySelectorAll("c-leaflet-example")
                        .forEach((element) => {
                            element.showMap(
                                this.propertiesmap
                            );
                        });
                }.bind(this),
                1000
            );
            this.speedMode = true;
            const evt = new ShowToastEvent({
                title: "Speed Mode",
                message: "Speed Mode is ON.",
                variant: "success",
                mode: "dismissable"
            });
            this.dispatchEvent(evt);
            this.showMap = false;
            if (this.isOwnerShow == true) {
                this.showHideRightPanel(this.selectedPropertyID, this.selectedOwnerID, this.selectedPropertyName, this.speedMode);
            }

        } else if (this.speedMode == true) {
            localStorage.setItem('myMap', 'Show');
            localStorage.setItem('Detail', 'Show');
            localStorage.setItem('Email', 'Show');
            localStorage.setItem('speedMode', 'false');
            this.mapLabel = "Hide Map";
            this.speedMode = false;
            const evt = new ShowToastEvent({
                title: "Speed Mode",
                message: "Speed Mode is OFF.",
                variant: "success",
                mode: "dismissable"
            });
            this.dispatchEvent(evt);
            this.showMap = true;
            if (this.isOwnerShow == true) {
                this.showHideRightPanel(this.selectedPropertyID, this.selectedOwnerID, this.selectedPropertyName, this.speedMode);
            }
        }

    }
    @track isSHowOwnerFilter = false;
    handleOwnerFiltersSHowHide(event) {
        if (this.isSHowOwnerFilter == false) {
            this.isSHowOwnerFilter = true;
            this.ownerFilterLabel = "Hide";
        } else if (this.isSHowOwnerFilter == true) {
            this.isSHowOwnerFilter = false;
            this.ownerFilterLabel = "Show";
        }
    }

    handleMultiSelectChange(event) {
        const fName = event.target.name;
        if (fName == "MARKET") {
            this.MarketSelectedOptionsValue = event.detail.value;
        } else if (fName == "city1") {
            this.cityAddress1 = event.detail.value;
        } else if (fName == "NEIGHBORHOOD") {
            this.NeighborhoodSelectedOptionsValue = event.detail.value;
        } else if (fName == "zipCode") {
            this.zipAddress = event.detail.value;
        } else if (fName == "LeadStatus") {
            this.statusSelected = event.detail.value;
        }
        var markString = this.MarketSelectedOptionsValue;
        if (markString != "" && markString.length > 0) {
            markString = markString.join(",");
        } else {
            markString = "";
        }

        var cityString = this.cityAddress1;
        if (cityString != "" && cityString.length > 0) {
            cityString = cityString.join(",");
        } else {
            cityString = "";
        }

        var neighString = this.NeighborhoodSelectedOptionsValue;
        if (neighString != "" && neighString.length > 0) {
            neighString = neighString.join(",");
        } else {
            neighString = "";
        }

        var zipString = this.zipAddress;
        if (zipString != "" && zipString.length > 0) {
            zipString = zipString.join(",");
        } else {
            zipString = "";
        }
        //console.log('this.statusSelected' + this.statusSelected);
        GetMerketsDetails({
                mark: markString,
                City: cityString,
                neigh: neighString,
                ZipCode: zipString
            })
            .then((result) => {
                this.UpdateMultiSelectOptions(result);
            })
            .catch((error) => {
                //console.log(error);
            });
    }
    handleLeadSortChange(event) {
        const fName = event.target.name;
        if (fName == "Potential Motivation to Sell") {
            this.PotentialMotivationtoSellSelectedValue = event.detail.value;
        } else if (fName == "Looking for") {
            this.LookingforSelectedValue = event.detail.value;
        } else if (fName == "Buyer Location") {
            this.BuyerLocationSelectedValue = event.detail.value;
        }
        /*//console.log(
          this.PotentialMotivationtoSellSelectedValue +
            "this.PotentialMotivationtoSellSelectedValue"
        );*/
    }
    handleChange(event) {
        const field = event.target.name;
        if (field == "savesearch1") {
            this.Searchname = event.target.value;
        } else if (field === "streetName") {
            this.streetName = event.target.value;
        } else if (field === "state") {
            this.stateAddress = event.target.value;
        } else if (field === "zipCode") {
            this.zipAddress = event.target.value;
            this.richtextZip = this.zipAddress;
        } else if (field === "numberOfUnit") {
            this.numberOfUnit = event.target.value;
        } else if (field === "numberOfUnitTo") {
            this.numberOfUnitTo = event.target.value;
        } else if (field === "yearBuilt") {
            this.yearBuilt = event.target.value;
        } else if (field === "yearBuiltTo") {
            this.yearBuiltTo = event.target.value;
        } else if (field === "buildingSF") {
            this.buildingSF = event.target.value;
        } else if (field === "buildingSFTo") {
            this.buildingSFTo = event.target.value;
        } else if (field === "zoningf") {
            this.zoningf = event.target.value;
        } else if (field === "status") {
            this.status = this.statusSelected;
        } else if (field === "numberOfProperties") {
            this.numberOfProperties = event.target.value;
        } else if (field === "numberOfPropertiesTo") {
            this.numberOfPropertiesTo = event.target.value;
        } else if (field === "numberOfMonthsOwned") {
            this.numberOfMonthsOwned = event.target.value;
        } else if (field === "filterKeyWord") {
            this.filterKeyWord = event.target.value;
        } else if (field === "callSubject") {
            this.callSubject = event.target.value;
        } else if (field === "callComment") {
            this.callComment = event.target.value;
        } else if (field === "AttemptedDate") {
            this.AttemptedDate = event.target.value;
        } else if (field === "AttemptedDateTo") {
            this.AttemptedDateTo = event.target.value;
        } else if (field === "DateAcquired") {
            this.DateAcquired = event.target.value;
        } else if (field === "DateAcquiredTo") {
            this.DateAcquiredTo = event.target.value;
        } else if (field === "lastContactedDate") {
            this.lastContactedDate = event.target.value;
        } else if (field === "lastContactedDateTo") {
            this.lastContactedDateTo = event.target.value;
        } else if (field === "saveSearch") {
            this.saveSearchOptionsSelected = parseInt(
                event.target.value.split("-")[1]
            );
            var sss = this.returnOptions[this.saveSearchOptionsSelected].obj;
            ////console.log(sss);
            if (sss["Keyword__c"]) {
                this.filterKeyWord = sss["Keyword__c"];
            } else {
                this.filterKeyWord = "";
            }
            if (sss.City__c) {
                this.cityAddress1 = sss.City__c.split(",");
            } else {
                this.cityAddress1 = "";
            }
            if (sss.Zip__c) {
                this.zipAddress = sss.Zip__c.split(",");
            } else {
                this.zipAddress = "";
            }
            if (sss.Of_Unit_From__c) {
                this.numberOfUnit = sss.Of_Unit_From__c;
            } else {
                this.numberOfUnit = "";
            }
            if (sss.Of_Unity_To__c) {
                this.numberOfUnitTo = sss.Of_Unity_To__c;
            } else {
                this.numberOfUnitTo = "";
            }
            if (sss.Year_Built_From__c) {
                this.yearBuilt = sss.Year_Built_From__c;
            } else {
                this.yearBuilt = "";
            }
            if (sss.Year_Built_To__c) {
                this.yearBuiltTo = sss.Year_Built_To__c;
            } else {
                this.yearBuiltTo = "";
            }
            if (sss.Zoning__c) {
                this.zoningf = sss.Zoning__c;
            } else {
                this.zoningf = "";
            }
            if (sss.Building_RSF_From__c) {
                this.buildingSF = sss.Building_RSF_From__c;
            } else {
                this.buildingSF = "";
            }
            if (sss.Building_RSF_To__c) {
                this.buildingSFTo = sss.Building_RSF_To__c;
            } else {
                this.buildingSFTo = "";
            }
            if (sss.Status__c) {
                this.statusSelected = sss.Status__c.split(",");
            } else {
                this.statusSelected = "";
            }
            if (sss.Attempted_Date_From__c) {
                this.AttemptedDate = sss.Attempted_Date_From__c;
            } else {
                this.AttemptedDate = "";
            }
            if (sss.Attempted_Date_To__c) {
                this.AttemptedDateTo = sss.Attempted_Date_To__c;
            } else {
                this.AttemptedDateTo = "";
            }
            if (sss.Date_Acquired_From__c) {
                this.DateAcquired = sss.Date_Acquired_From__c;
            } else {
                this.DateAcquired = "";
            }
            if (sss.Date_Acquired_To__c) {
                this.DateAcquiredTo = sss.Date_Acquired_To__c;
            } else {
                this.DateAcquiredTo = "";
            }
            if (sss.Last_Contact_Date_From__c) {
                this.lastContactedDate = sss.Last_Contact_Date_From__c;
            } else {
                this.lastContactedDate = "";
            }
            if (sss.Last_Contacted_Date_To__c) {
                this.lastContactedDateTo = sss.Last_Contacted_Date_To__c;
            } else {
                this.lastContactedDateTo = "";
            }
            if (sss.Of_Property_Owned_From__c) {
                this.numberOfProperties = sss.Of_Property_Owned_From__c;
            } else {
                this.numberOfProperties = "";
            }
            if (sss.Of_Property_Owned_To__c) {
                this.numberOfPropertiesTo = sss.Of_Property_Owned_To__c;
            } else {
                this.numberOfPropertiesTo = "";
            }
            /*if(sss.Of_Property_Owned_To__c){
              this.numberOfMonthsOwned = sss.Of_Property_Owned_To__c;
            }*/
            if (sss.Market__c) {
                this.MarketSelectedOptionsValue = sss.Market__c.split(",");
            } else {
                this.MarketSelectedOptionsValue = "";
            }
            if (sss.Neighborhood__c) {
                this.NeighborhoodSelectedOptionsValue = sss.Neighborhood__c.split(",");
            } else {
                this.NeighborhoodSelectedOptionsValue = "";
            }
            /*//console.log(sss.Potential_Motivation_to_Sell__c);
            //console.log(sss.Looking_for__c);
            //console.log(sss.Buyer_Location__c);*/
            if (sss.Potential_Motivation_to_Sell__c) {
                this.PotentialMotivationtoSellSelectedValue = sss.Potential_Motivation_to_Sell__c.split(
                    ","
                );
            } else {
                this.PotentialMotivationtoSellSelectedValue = "";
            }
            if (sss.Looking_for__c) {
                this.LookingforSelectedValue = sss.Looking_for__c.split(",");
            } else {
                this.LookingforSelectedValue = "";
            }
            if (sss.Buyer_Location__c) {
                this.BuyerLocationSelectedValue = sss.Buyer_Location__c.split(",");
            } else {
                this.BuyerLocationSelectedValue = "";
            }
            //BuyerLocationSelectedValue;
            if (sss.Name) {
                this.Searchname = sss.Name;
            } else {
                this.Searchname = "";
            }
        }
        ////console.log(event.target.value);
        ////console.log("field " + field);
    }

    get uppercasedFullName() {
        return `${this.streetName} ${this.cityAddress1} ${this.stateAddress} ${this.zipAddress}`.toUpperCase();
    }
    clearFilterData() {
        this.filterKeyWord = "";
        this.cityAddress1 = "";
        this.zipAddress = "";
        this.numberOfUnit = "";
        this.yearBuilt = "";
        this.zoningf = "";
        this.buildingSF = "";
        this.status = "";
        this.AttemptedDate = "";
        this.AttemptedDateTo = "";
        this.DateAcquired = "";
        this.DateAcquiredTo = "";
        this.lastContactedDate = "";
        this.lastContactedDateTo = "";
        this.numberOfProperties = "";
        this.numberOfPropertiesTo = "";
        this.numberOfMonthsOwned = "";
        this.offset = "";
        this.properties = [];
        this.NeighborhoodSelectedOptionsValue = [];
        this.MarketSelectedOptionsValue = [];
        this.statusSelected = [];
        this.sortType = "";
        this.sorfFieldName = "";
        this.PotentialMotivationtoSellSelectedValue = [];
        this.BuyerLocationSelectedValue = [];
        this.LookingforSelectedValue = [];
        this.template.querySelectorAll("lightning-input").forEach((each) => {
            each.value = "";
        });

        this.template.querySelectorAll("lightning-combobox").forEach((each) => {
            each.value = null;
        });
        GetMerketsDetails({
                mark: "",
                City: "",
                neigh: "",
                ZipCode: ""
            })
            .then((result) => {
                this.UpdateMultiSelectOptions(result);
            })
            .catch((error) => {
                //console.log(error);
            });
    }

    handleDeleteSearch() {
        this.openmodelv1 = true;
        setTimeout(
            function() {
                this.template.querySelectorAll("c-deletesearch").forEach((element) => {
                    element.handlesaveRowAction();
                });
            }.bind(this),
            1000
        );
    }
    handleGBDCheckBox(event) {
        this.gbdChexbox = event.detail.value;

    }
    handleLikelyCheckbox(event) {
        this.likelyChexbox = event.detail.value;

    }
    handleChangeCheckbox() {
        if (this.phoneChexbox === false) {
            this.phoneChexbox = true;
        } else {
            this.phoneChexbox = false;
        }
    }
    handleChangeCheckbox1(event) {
        this.language = event.detail.value;
        if (this.language == 'Spanish') {
            this.phoneChexbox1 = 'Spanish';
        } else if (this.language == 'English') {
            this.phoneChexbox1 = 'English';
        } else {
            this.phoneChexbox1 = 'All';
        }
    }
    handleChangeCheckbox2() {
        if (this.phoneChexbox2 === false) {
            this.phoneChexbox2 = true;
            ////console.log(" phone" + this.phoneChexbox2);
        } else {
            this.phoneChexbox2 = false;
            ////console.log(" phone" + this.phoneChexbox2);
        }
    }
    handleChangeCheckbox3() {
        if (this.likelyChexbox === false) {
            this.likelyChexbox = true;
        } else {
            this.likelyChexbox = false;
        }
    }
    @track isConnected = false;
    connectedCallback() {
        if (localStorage.getItem('myMap') == null && localStorage.getItem('myMap') != '') {
            localStorage.setItem('myMap', 'Hide');
        }
        if (localStorage.getItem('Detail') == null && localStorage.getItem('Detail') != '') {
            localStorage.setItem('Detail', 'Hide');
        }
        if (localStorage.getItem('Email') == null && localStorage.getItem('Email') != '') {
            localStorage.setItem('Email', 'Hide');
        }

        if (localStorage.getItem('speedMode') == null && localStorage.getItem('speedMode') != '') {
            localStorage.setItem('speedMode', 'true');
        }
        if (localStorage.getItem('speedMode') == 'true') {
            this.speedMode = true;
        } else {
            this.speedMode = false;
        }
        const a = localStorage.getItem('myMap');
        console.log("?????????????????????????????A??????????????????????????A???????", a)
        if (a == 'Show') {
            this.showMap = true;
            this.mapLabel = "Hide Map";
            this.speedMode = false;
        } else if (a == 'Hide') {
            this.showMap = false;
            this.mapLabel = "Show Map";
        }

        if (this.isConnected == false) {
            GetProjectedIncome().then((result) => {
                //console.log('data????????????????????????????', result);
                this.selectedrecord = result[0].Projected_Income__c;
                var n = this.selectedrecord.indexOf(".");
                this.selectedrecord = this.selectedrecord.substring(0, n + 3);
                //console.log('?????????????????????', this.selectedrecord);
            }).catch((error) => {
                console.log(error);
            });
            this.searchProperties();
        }
        this.isConnected = true;
    }

    hanldeProgressValueChange2() {
        ////console.log("refresh working");
        this.searchProperties();
    }
    hanldeProgressValueChange(event) {
        ////console.log("phone1");
        this.searchProperties();
    }

    handleClickNext() {
        this.offset += 1;
        this.searchProperties();
    }
    handleClickPre() {
        if (this.offset > 0) {
            this.offset -= 1;
            this.searchProperties();
        }
    }

    handleClick() {
        //this.offset = 0;
        this.showData2 = false;
        this.searchProperties();

    }
    @track ctycsv;
    @track zpcsv;
    @track leadStatuscsv;
    @track markcsv;
    @track neihcsv;
    @track blcsv;
    @track pmtscsv;
    @track lfcsv;
    searchProperties() {
            ////console.log(" phone1" + this.phoneChexbox);
            var checkCommunity = true;
            if (window.location.href.indexOf("lightning") > -1) {
                checkCommunity = false;
            } else if (window.location.href.indexOf("lhomepage") > -1) {
                checkCommunity = true;
            }
            if (this.language == 'Spanish') {
                this.phoneChexbox1 = 'Spanish';
            } else if (this.language == 'English') {
                this.phoneChexbox1 = 'English';
            } else {
                this.phoneChexbox1 = 'All';
            }
            this.mapMarkers = [];
            var mapMarkers1 = [];
            this.mapPropertyMarker = [];
            var searchDT = this.template
                .querySelector(".searcDataTable");
            if (searchDT) {
                searchDT.classList.toggle("slds-hidden")
            }
            var mark = this.MarketSelectedOptionsValue;
            if (mark != "" && mark.length > 0) {
                mark = mark.join(",");
            } else {
                mark = "";
            }
            this.markcsv = mark;
            var neih = this.NeighborhoodSelectedOptionsValue;
            if (neih != null && neih.length > 0) {
                neih = neih.join(",");
            } else {
                neih = "";
            }
            this.neihcsv = neih;
            var cty = this.cityAddress1;
            if (cty != null && cty.length > 0) {
                cty = cty.join(",");
            } else {
                cty = "";
            }
            var zp = this.zipAddress;
            if (zp != null && zp.length > 0) {
                zp = zp.join(",");
            } else {
                zp = "";
            }
            this.zpcsv = zp;

            var leadStatus = this.statusSelected;
            if (leadStatus != null && leadStatus.length > 0) {
                leadStatus = leadStatus.join(",");
            } else {
                leadStatus = "";
            }
            if (leadStatus == null || leadStatus == '') {
                leadStatus = this.status;
            }
            this.leadStatuscsv = leadStatus;
            var pmts = this.PotentialMotivationtoSellSelectedValue;
            if (pmts != "" && pmts.length > 0) {
                pmts = pmts.join(",");
            } else {
                pmts = "";
            }
            this.pmtscsv = pmts;
            var lf = this.LookingforSelectedValue;
            if (lf != null && lf.length > 0) {
                lf = lf.join(",");
            } else {
                lf = "";
            }
            this.lfcsv = lf;
            var bl = this.BuyerLocationSelectedValue;
            if (bl != null && bl.length > 0) {
                bl = bl.join(",");
            } else {
                bl = "";
            }
            this.blcsv = bl;
            var propInfo = {
                Keyword: this.filterKeyWord,
                City: cty,
                ZipCode: zp,
                NoOfUnits: this.numberOfUnit,
                NoOfUnitsTo: this.numberOfUnitTo,
                YearBuilt: this.yearBuilt,
                YearBuiltTo: this.yearBuiltTo,
                Zoning: this.zoningf,
                BuildingRSF: this.buildingSF,
                BuildingRSFTo: this.buildingSFTo,
                Status: leadStatus,
                AttemptedDate: this.AttemptedDate,
                AttemptedDateTo: this.AttemptedDateTo,
                DateAcquired: this.DateAcquired,
                DateAcquiredTo: this.DateAcquiredTo,
                LastContactDate: this.lastContactedDate,
                LastContactDateTo: this.lastContactedDateTo,
                NoOfPropertyOwned: this.numberOfProperties,
                NoOfPropertyOwnedTo: this.numberOfPropertiesTo,
                //NoOfPropertyInResult: "",
                //OutofAreaOwned: "",
                NoOfMonthsOwned: this.numberOfMonthsOwned,
                Market: mark,
                Neighborhood: neih,
                pageNo: this.offset,
                phone: this.phoneChexbox,
                spanish: this.phoneChexbox1,
                beach: this.phoneChexbox2,
                gbdCheck: this.gbdChexbox,
                likelyCheck: this.likelyChexbox,
                sorfFieldName: this.sortFieldName,
                sortType: this.sortType,
                BuyerLocation: bl,
                PotentialMotivation: pmts,
                Lookingfor: lf,
                csv: false
            };
            console.log(propInfo, 'propInfo');
            getSearchProperties({
                    propInfo: propInfo
                })
                .then((result) => {
                    if (result.OwnerList.length == 0 || result == null) {
                        if (this.showData2 == true) {
                            this.showData1 = false;
                        } else {
                            this.showData1 = true;
                        }
                        const evt = new ShowToastEvent({
                            title: "No record found.",
                            message: "No record found.",
                            variant: "error",
                            mode: "dismissable"
                        });
                        this.dispatchEvent(evt);


                    }
                    var i = 0;
                    this.properties = result.OwnerList;
                    hideSpinner(this);

                    console.log('?????????this.properties????????????', this.properties.length);
                    this.propertiesmap = [...result.OwnermapList];
                    result.OwnerList.forEach((ele) => {
                        if (ele.AttemptDate != null && ele.AttemptDate != '') {
                            var current = new Date();
                            ele.AttemptDate = timeDifference(current, new Date(ele.AttemptDate));
                        }
                        if (ele.LikelyToSell != null && ele.LikelyToSell != '') {
                            ele.likelyToSell = "slds-align_absolute-center paddingTop5";
                            if (ele.LikelyToSell == "High" || ele.LikelyToSell == "high" || ele.LikelyToSell == "HIGH" ||
                                ele.LikelyToSell == "Medium" || ele.LikelyToSell == "medium" || ele.LikelyToSell == "MEDIUM ") {
                                ele.profile_image = My_Resource + "/likelytosellicon/greenbell.png";
                            } else if (ele.LikelyToSell == "Low" || ele.LikelyToSell == "low" || ele.LikelyToSell == "LOW") {
                                ele.profile_image = My_Resource + "/likelytosellicon/yellowbell.png";
                            }

                        } else {
                            ele.likelyToSell = "slds-align_absolute-center paddingTop5";
                            ele.profile_image = My_Resource + "/likelytosellicon/white.png";
                        }
                        if (ele.isPrimary === "true") {
                            ele.dynamicIcon1 = "slds-text-color_success slds-text-title_bold";
                            this.dynamicIcon1 = "slds-text-color_success slds-text-title_bold";
                        }
                        if (ele.gbdstatus != null) {
                            if (ele.gbdstatus == "Completed") {
                                ele.dynamicIcon = "action:new_task";
                                this.properties = [...this.properties];

                            } else if (ele.gbdstatus == "N/A") {
                                ele.dynamicIcon = "action:leave_group";
                            } else if (ele.gbdstatus == "Processing") {
                                ele.dynamicIcon = "action:more";
                            } else {
                                ele.dynamicIcon = "action:leave_group";
                            }
                        } else {
                            ele.dynamicIcon = "action:leave_group";
                        }
                        var lag, log, addno, streetpre, str, cit, stat, zipcode;
                        if (ele.Addressnumber != null && ele.Addressnumber != "") {
                            addno = ele.Addressnumber;
                        } else {
                            addno = "";
                        }
                        if (ele.StreetPrefix != null && ele.StreetPrefix != "") {
                            streetpre = ele.StreetPrefix;
                        } else {
                            streetpre = "";
                        }
                        if (ele.Street != null && ele.Street != "") {
                            str = ele.Street;
                        } else {
                            str = "";
                        }
                        if (ele.City != null && ele.City != "") {
                            cit = ele.City;
                        } else {
                            cit = "";
                        }
                        if (ele.State != null && ele.State != "") {
                            stat = ele.State;
                        } else {
                            stat = "";
                        }
                        if (ele.Zip != null && ele.Zip != "") {
                            zipcode = ele.Zip;
                        } else {
                            zipcode = "";
                        }
                        this.mapmarkersname.push(
                            addno +
                            " " +
                            streetpre +
                            " " +
                            str +
                            " " +
                            cit +
                            " " +
                            stat +
                            " " +
                            zipcode
                        );

                        if (
                            ele.RLongitude != null &&
                            ele.RLongitude != "" &&
                            ele.RLatitude != null &&
                            ele.RLatitude != ""
                        ) {
                            lag = ele.RLatitude;
                            log = ele.RLongitude;
                            this.mapPropertyMarker = [
                                ...this.mapPropertyMarker,
                                {
                                    location: {
                                        Latitude: lag,
                                        Longitude: log
                                    },
                                    title: ele.PropertyName,
                                    //description: ele.PhoneNumber,
                                    icon: "standard:account"
                                }
                            ];
                            mapMarkers1.push({
                                location: {
                                    Latitude: lag,
                                    Longitude: log
                                },

                                title: ele.PropertyName,
                                description: ele.PropertyAddress //addno+' '+streetpre+' '+str+' '+cit+' '+stat+' '+zipcode,//'Landmark, historic home & office of the United States president, with tours for visitors.',
                            });
                        } else if (
                            ele.TLongitude != null &&
                            ele.TLongitude != "" &&
                            ele.TLatitude != null &&
                            ele.TLatitude != ""
                        ) {
                            lag = ele.TLatitude;
                            log = ele.TLongitude;
                            this.mapPropertyMarker = [
                                ...this.mapPropertyMarker,
                                {
                                    location: {
                                        Latitude: lag,
                                        Longitude: log
                                    },
                                    title: ele.PropertyName,
                                    icon: "standard:account"
                                }
                            ];
                            mapMarkers1.push({
                                location: {
                                    Latitude: lag,
                                    Longitude: log
                                },

                                title: ele.PropertyName,
                                description: ele.PropertyAddress //'Landmark, historic home & office of the United States president, with tours for visitors.',
                            });
                        }
                    });
                    this.showData = true;
                    this.template
                        .querySelector(".searcDataTable")
                        .classList.add("slds-hidden");
                    if (this.speedMode == false) {
                        setTimeout(
                            function() {
                                this.template
                                    .querySelectorAll("c-leaflet-example")
                                    .forEach((element) => {
                                        element.showMap(
                                            this.propertiesmap
                                        );
                                    });
                            }.bind(this),
                            1000
                        );
                    }
                })
                .catch((error) => {});

            getSearchPropertiesCounts({
                    propInfo: propInfo
                })
                .then((result) => {
                    this.totalRecords = result;
                })
                .catch((error) => {
                    ////console.log(error);
                });
            var propInfo2 = {

            }
            getSearchforStatusCounts({
                    propInfo: propInfo
                })
                .then((result) => {
                    this.statusCount = result;
                    this.count = true;
                    setTimeout(
                        function() {
                            this.template
                                .querySelectorAll("c-bucketbar")
                                .forEach((element) => {
                                    element.getStatusCount();
                                });
                        }.bind(this),
                        2000
                    );
                })
                .catch((error) => {});

        }
        // Used to sort the 'Age' column
    sortBy(field, reverse, primer) {
        if (field === "PropertyNameURL") {
            field = "PropertyName";
        } else if (field === "PrimaryOwnerURL") {
            field = "PrimaryOwnerName";
        }

        const key = primer ?

            function(x) {
                return primer(x[field]);
            } :
            function(x) {
                return x[field];
            };

        return function(a, b) {
            a = key(a);
            b = key(b);
            return reverse * ((a > b) - (b > a));
        };
    }
    get showDataTable() {
            return (
                this.properties != undefined &&
                this.properties != [] &&
                this.properties.length > 0
            );
        }
        // this method validates the data and creates the csv file to download
    downloadCSVFile() {
        console.log('buttonClick');
        var space = '';
        if (this.currentUserProfile == "Partner Community User") {
            window.open(
                "https://bigrealestate.force.com/homepage/apex/GBD_Export?Keyword=" +
                this.filterKeyWord + "&City=" + this.ctycsv + "&ZipCode=" + this.zpcsv + "&NoOfUnits=" + this.numberOfUnit +
                "&NoOfUnitsTo=" + this.numberOfUnitTo + "&YearBuilt=" + this.yearBuilt + "&YearBuiltTo=" + this.yearBuiltTo +
                "&Zoning=" + this.zoningf + "&BuildingRSF=" + this.buildingSF + "&BuildingRSFTo=" + this.buildingSFTo +
                "&Status=" + this.leadStatuscsv + "&AttemptedDate=" + this.AttemptedDate + "&AttemptedDateTo=" + this.AttemptedDateTo +
                "&LastContactDate=" + this.lastContactedDate + "&LastContactDateTo=" + this.lastContactedDateTo +
                "&NoOfPropertyOwned=" + this.numberOfProperties + "&NoOfPropertyOwnedTo=" + this.numberOfPropertiesTo +
                "&DateAcquired=" + this.DateAcquired + "&DateAcquiredTo=" + this.DateAcquiredTo + "&NoOfMonthsOwned=" + this.numberOfMonthsOwned +
                "&Market=" + this.markcsv + "&Neighborhood=" + this.neihcsv + "&pageNo=" + this.offset +
                "&phone=" + this.phoneChexbox + "&spanish=" + this.phoneChexbox1 +
                "&beach=" + this.phoneChexbox2 + "&gbdCheck=" + this.gbdChexbox + "&likelyCheck=" + this.likelyChexbox +
                "&sorfFieldName=" + this.sortFieldName + "&sortType=" + this.sortType +
                "&BuyerLocation=" + this.blcsv + "&PotentialMotivation=" + this.pmtscsv +
                "&Lookingfor=" + this.lfcsv +
                "&csv=true"
            );
        } else {
            window.open(
                "https://bigrealestate--c.visualforce.com/apex/GBD_Export?Keyword=" +
                //"https://bigrealestate--developerp.lightning.force.com/apex/GBD_Export?Keyword=" +
                this.filterKeyWord + "&City=" + this.ctycsv + "&ZipCode=" + this.zpcsv + "&NoOfUnits=" + this.numberOfUnit +
                "&NoOfUnitsTo=" + this.numberOfUnitTo + "&YearBuilt=" + this.yearBuilt + "&YearBuiltTo=" + this.yearBuiltTo +
                "&Zoning=" + this.zoningf + "&BuildingRSF=" + this.buildingSF + "&BuildingRSFTo=" + this.buildingSFTo +
                "&Status=" + this.leadStatuscsv + "&AttemptedDate=" + this.AttemptedDate + "&AttemptedDateTo=" + this.AttemptedDateTo +
                "&LastContactDate=" + this.lastContactedDate + "&LastContactDateTo=" + this.lastContactedDateTo +
                "&NoOfPropertyOwned=" + this.numberOfProperties + "&NoOfPropertyOwnedTo=" + this.numberOfPropertiesTo +
                "&DateAcquired=" + this.DateAcquired + "&DateAcquiredTo=" + this.DateAcquiredTo + "&NoOfMonthsOwned=" + this.numberOfMonthsOwned +
                "&Market=" + this.markcsv + "&Neighborhood=" + this.neihcsv + "&pageNo=" + this.offset +
                "&phone=" + this.phoneChexbox + "&spanish=" + this.phoneChexbox1 +
                "&beach=" + this.phoneChexbox2 + "&gbdCheck=" + this.gbdChexbox + "&likelyCheck=" + this.likelyChexbox +
                "&sorfFieldName=" + this.sortFieldName + "&sortType=" + this.sortType +
                "&BuyerLocation=" + this.blcsv + "&PotentialMotivation=" + this.pmtscsv +
                "&Lookingfor=" + this.lfcsv +
                "&csv=true"
            );
        }

        /*getSearchProperties({
                Keyword: this.filterKeyWord,
                City: this.ctycsv,
                ZipCode: this.zpcsv,
                NoOfUnits: this.numberOfUnit,
                NoOfUnitsTo: this.numberOfUnitTo,
                YearBuilt: this.yearBuilt,
                YearBuiltTo: this.yearBuiltTo,
                Zoning: this.zoningf,
                BuildingRSF: this.buildingSF,
                BuildingRSFTo: this.buildingSFTo,
                Status: this.leadStatuscsv,
                AttemptedDate: this.AttemptedDate,
                AttemptedDateTo: this.AttemptedDateTo,
                LastContactDate: this.lastContactedDate,
                LastContactDateTo: this.lastContactedDateTo,
                NoOfPropertyOwned: this.numberOfProperties,
                NoOfPropertyOwnedTo: this.numberOfPropertiesTo,
                NoOfPropertyInResult: "",
                OutofAreaOwned: "",
                NoOfMonthsOwned: this.numberOfMonthsOwned,
                Market: this.markcsv,
                Neighborhood: this.neihcsv,
                pageNo: this.offset,
                phone: this.phoneChexbox,
                spanish: this.phoneChexbox1,
                beach: this.phoneChexbox2,
                sorfFieldName: this.sortFieldName,
                sortType: this.sortType,
                BuyerLocation: this.blcsv,
                PotentialMotivation: this.pmtscsv,
                Lookingfor: this.lfcsv,
                csv: true
            })
            .then((result) => {
                this.propertiescsv = result.OwnerscsvList;
                console.log('?????????this.properties????????????', this.propertiescsv.length);
                //this.downloadCSV();
            })
            .catch((error) => {});*/
    }
    downloadCSV() {
        let rowEnd = "\n";
        let csvString = "";
        // this set elminates the duplicates if have any duplicate keys
        let rowData = new Set();

        // getting keys from data
        ////console.log("this.propertiescsv3" + this.propertiescsv);
        this.propertiescsv.forEach(function(record) {
            Object.keys(record).forEach(function(key) {
                rowData.add(key);
                ////console.log(key);
            });
        });

        // Array.from() method returns an Array object from any object with a length property or an iterable object.
        rowData = Array.from(rowData);

        // splitting using ','
        var headerKeys = rowData.join(",");
        for (var i = 0; i < 14; i++) {
            var replaceStr = "a";
            if (i < 10) {
                replaceStr += "0" + i;
            } else {
                replaceStr += "" + i;
            }
            replaceStr += "_";
            headerKeys = headerKeys.replace(replaceStr, '');
        }
        headerKeys = headerKeys.replaceAll('_', ' ');
        csvString += headerKeys; //rowData.join(",");
        csvString += rowEnd;

        // main for loop to get the data based on key value
        for (let i = 0; i < this.propertiescsv.length; i++) {
            console.log('i??', i);
            console.log('this.propertiescsv.length??', this.propertiescsv.length);

            let colValue = 0;

            // validating keys in data
            for (let key in rowData) {
                if (rowData.hasOwnProperty(key)) {
                    // Key value
                    // Ex: Id, Name
                    let rowKey = rowData[key];
                    // add , after every value except the first.
                    if (colValue > 0) {
                        csvString += ",";
                    }
                    // If the column is undefined, it as blank in the CSV file.
                    let value =
                        this.propertiescsv[i][rowKey] === undefined ?
                        "" :
                        this.propertiescsv[i][rowKey];
                    csvString += '"' + value + '"';
                    colValue++;
                }
            }
            csvString += rowEnd;
        }

        // Creating anchor element to download
        let downloadElement = document.createElement("a");

        // This  encodeURI encodes special characters, except: , / ? : @ & = + $ # (Use encodeURIComponent() to encode these characters).
        downloadElement.href =
            "data:text/csv;charset=utf-8," + encodeURI(csvString);
        downloadElement.target = "_self";
        // CSV File Name
        downloadElement.download = "Account Data.csv";
        // below statement is required if you are using firefox browser
        document.body.appendChild(downloadElement);
        // click() Javascript function to download CSV file
        downloadElement.click();
    }
    onHandleSort(event) {
        if (this.properties != [] && this.properties.length > 0) {
            ////console.log("onHandleSort(event) if");
            const { fieldName: sortedBy, sortDirection } = event.detail;
            const cloneData = [...this.properties];
            ////console.log("sortedBy " + sortedBy);
            ////console.log("sortDirection " + sortDirection);
            this.sortType = sortDirection;
            this.sortFieldName = sortedBy;
            this.searchProperties();
            /*cloneData.sort(this.sortBy(sortedBy, sortDirection === "asc" ? 1 : -1));
            this.properties = cloneData;*/
            this.sortDirection = sortDirection;
            this.sortedBy = sortedBy;
        }
        return true;
    }
    tableupdatefromchile(event) {

        var opid = event.detail;
        console.log(opid, '???????????????????????opid???????????????????');
        if (opid.includes("changeSpeedMode")) {
            const a = localStorage.getItem('myMap');
            const b = localStorage.getItem('Email');
            const c = localStorage.getItem('Detail');
            if (a == 'Hide' && b == 'Hide' && c == 'Hide') {
                localStorage.setItem('speedMode', 'true');
                if (this.speedMode == false) {
                    this.speedMode = true;
                    const evt = new ShowToastEvent({
                        title: "Speed Mode",
                        message: "Speed Mode is ON.",
                        variant: "success",
                        mode: "dismissable"
                    });
                    this.dispatchEvent(evt);
                }
            } else {
                localStorage.setItem('speedMode', 'false');
                if (a == 'Show') {
                    this.showMap = true;
                    if (this.speedMode == true) {
                        this.speedMode = false;
                        const evt = new ShowToastEvent({
                            title: "Speed Mode",
                            message: "Speed Mode is OFF.",
                            variant: "success",
                            mode: "dismissable"
                        });
                        this.dispatchEvent(evt);
                    }

                } else if (a == 'Hide') {
                    this.showMap = false;
                    if (this.speedMode == true) {
                        this.speedMode = false;
                        const evt = new ShowToastEvent({
                            title: "Speed Mode",
                            message: "Speed Mode is OFF.",
                            variant: "success",
                            mode: "dismissable"
                        });
                        this.dispatchEvent(evt);
                    }
                }
            }
        }
        //var primary = opid.includes("pprimarychange");

        if (opid.includes("primaryChange")) {
            var b = opid.split(',', 3);
        }
        if (opid.includes("attempt")) {
            var c = opid.split(',', 2);
        }
        if (opid != null && opid != '') {
            if (opid.includes("logacall")) {
                var a = opid.split(',', 2);
                this.indexofRow.status = a[0];
                var date = new Date();
                this.indexofRow.LastContacted = ((date.getMonth() > 8) ? (date.getMonth() + 1) : ('0' + (date.getMonth() + 1))) + '/' + ((date.getDate() > 9) ? date.getDate() : ('0' + date.getDate())) + '/' + date.getFullYear();
                this.properties[this.indexofRow.index] = this.indexofRow;
                this.properties = [...this.properties];
            } else if (opid.includes("primaryChange")) {
                this.indexofRow.PrimaryOwnerName = b[0];
                this.indexofRow.PrimaryOwnerURL = b[1];
                this.properties[this.indexofRow.index] = this.indexofRow;
                this.properties = [...this.properties];
            } else if (opid.includes("attempt")) {
                getAttemptDate
                    ({
                        ownerId: c[0]
                    })
                    .then((result) => {
                        console.log('result', result);
                        var current = new Date();
                        this.indexofRow.AttemptDate = timeDifference(current, new Date(result.Attempted_Date__c));
                        this.properties[this.indexofRow.index] = this.indexofRow;
                        this.properties = [...this.properties];
                    })
            } else if (opid == "pprimarychange" || opid == 'newPhone') {
                setTimeout(
                    function() {
                        var ownerId = this.indexofRow.OwnerId;
                        console.log('this.indexofRow.OwnerId????????????///////////////?????????', this.indexofRow.OwnerId);
                        console.log('this.indexofRow.PropertyId????????????///////////////?????????', this.indexofRow.PropertyId);
                        getPhoneUpdate
                            ({
                                ownerId: this.indexofRow.OwnerId,
                                propertyId: this.indexofRow.Property
                            })
                            .then((result) => {
                                if (result != null && result.length > 0 != '' && result[0] != 'New') {
                                    this.indexofRow.PhoneNumber = result[0];
                                    this.indexofRow.PrimaryOwnerName = result[1];
                                    this.indexofRow.OwnerId = result[2];
                                    if (this.currentUserProfile == "Partner Community User") {
                                        this.indexofRow.PrimaryOwnerURL = communitySetting.Account_URL__c + result[2];

                                    } else {
                                        this.indexofRow.PrimaryOwnerURL = '/' + result[2];
                                    }
                                    this.indexofRow.dynamicIcon1 = "slds-text-color_success slds-text-title_bold";
                                    this.dynamicIcon1 = "slds-text-color_success slds-text-title_bold";
                                    if (ownerId != this.indexofRow.OwnerId) {
                                        this.showHideRightPanel(this.indexofRow.PropertyId, this.indexofRow.OwnerId, this.indexofRow.PropertyName, this.speedMode);
                                    }

                                } else if (result != null && result[0] == 'New') {
                                    console.log('result1234', result);
                                    this.indexofRow.PhoneNumber = '';
                                    this.indexofRow.PhoneNumber = 'New';
                                    this.indexofRow.dynamicIcon1 = "";
                                    this.dynamicIcon1 = "";
                                } else {
                                    this.indexofRow.PhoneNumber = '';
                                }
                                console.log('this.indexofRow;result123', this.indexofRow);
                                console.log('this.indexofRow;result123', this.indexofRow.index);
                                console.log('this.properties[this.indexofRow.index]', this.properties[this.indexofRow.index]);

                                this.properties[this.indexofRow.index] = this.indexofRow;
                                this.properties = [...this.properties];
                            })
                    }.bind(this),
                    5000
                );

            }

            //this.properties[a].Status = opid;
            //this.properties = this.properties;
        } else {
            this.searchProperties();
        }

    }
    handleSave(event) {
        const recordInputs = event.detail.draftValues.slice().map((draft) => {
            const fields = Object.assign({}, draft);
            return { fields };
        });
    }
    @track isFIlterShow = true;
    showHideFilter() {
        if (this.isFIlterShow) {
            this.unexpandTable();
        } else {
            this.expandTable(false);
        }
        this.isOwnerShow = false;
        this.isFIlterShow = !this.isFIlterShow;
        /*this.template
          .querySelector(".filterDiv")
          .classList.toggle("slds-size_3-of-12");
        */
        this.template.querySelector(".filterDiv").classList.toggle("slds-hide");
        this.template.querySelector(".rightDiv").classList.add("slds-hide");
    }
    @track isOwnerShow = false;
    showHideRightPanel(Proid, Oid, PName, speedMode) {
        ////console.log('testing123456');
        /*if (this.isOwnerShow) {
          this.unexpandTable();
        } else {
          this.expandTable(true);
        }*/
        var currentProfile = this.currentUserProfile;
        console.log('this.current profile', currentProfile);
        var communitySetting = this.communitySetting;
        console.log('this.communitySetting', this.communitySetting);
        console.log('speddModein search', speedMode);
        this.expandTable(true);
        this.isFIlterShow = false;
        this.isOwnerShow = true; //!this.isOwnerShow;
        this.template.querySelector(".rightDiv").classList.remove("slds-hide");
        this.template.querySelector(".filterDiv").classList.add("slds-hide");
        //console.log("SearchProperty -- Proid - Oid - PName " + Proid + " " + Oid + " " + PName);
        this.template
            .querySelectorAll("c-owner-details")
            .forEach((element) => {
                element.handleAction(
                    Proid,
                    Oid,
                    PName,
                    speedMode,
                    currentProfile,
                    communitySetting
                    /*this.selectedPropertyID,
                    this.selectedOwnerID,
                    this.selectedPropertyName*/
                );
            });
        /*setTimeout(
            function() {
                this.template
                    .querySelectorAll("c-owner-details")
                    .forEach((element) => {
                        element.handleAction(
                            Proid,
                            Oid,
                            PName
                            /*this.selectedPropertyID,
                            this.selectedOwnerID,
                            this.selectedPropertyName
                        );
                    });
            }.bind(this),
            500
        );*/
    }
    expandTable(isRight) {
        if (isRight == true) {
            this.template
                .querySelector(".tableDiv")
                .classList.add("slds-size_7-of-12");
            this.template
                .querySelector(".tableDiv")
                .classList.remove("slds-size_9-of-12");
        } else {
            this.template
                .querySelector(".tableDiv")
                .classList.add("slds-size_9-of-12");
            this.template
                .querySelector(".tableDiv")
                .classList.remove("slds-size_7-of-12");
        }
        this.template
            .querySelector(".tableDiv")
            .classList.remove("slds-size_12-of-12");

    }
    unexpandTable() {
        this.template
            .querySelector(".tableDiv")
            .classList.remove("slds-size_7-of-12");
        this.template
            .querySelector(".tableDiv")
            .classList.remove("slds-size_9-of-12");
        this.template
            .querySelector(".tableDiv")
            .classList.add("slds-size_12-of-12");
    }
    @track indexofRow;

    handleRowAction(event) {
        const action = event.detail.action;

        const row = event.detail.row;
        switch (action.name) {
            case "show_details":
                this.selectRecID = row.ID;
                this.showRecData = true;
                //window.scrollTo(0,document.html.scrollHeight);
                //alert('Showing Details: ' + JSON.stringify(row));
                break;
            case "delete":
                const rows = this.properties;
                const rowIndex = rows.indexOf(row);
                rows.splice(rowIndex, 1);
                this.properties = rows;
                break;
                /*case "getProperties":
                  this.selectedOwnerName = row.PrimaryOwnerName;
                  this.selectedPropertyID = row.PropertyId;
                  this.selectedOwnerID = row.OwnerId;
                  getPropertiesByOwnerID({ oid: this.selectedOwnerID })
                    .then((result) => {
                      if (this.ownerProperties) {
                        this.ownerProperties = result;
                      } else {
                        this.ownerProperties = result;
                      }
                      this.openPropertyModal();
                      //this.showData = true;
                      ////console.log( this.properties[122]);
                    })
                    .catch((error) => {
                      //console.log(error);
                    });
                  break;*/
            case "getProp":
                const rowss = this.properties;
                this.indexofRow = rowss[row.index];
                if (row.index == 0 && row.index != this.properties.length - 1) {
                    this.isIndexZero = true;
                    this.isLastIndex = false;
                } else if (row.index == this.properties.length - 1) {
                    this.isLastIndex = true;
                    this.isIndexZero = false;
                    console.log(this.isIndexZero, '???????????????????????????????????this.isIndexZero???????????????????????????');
                } else {
                    this.isIndexZero = false;
                    this.isLastIndex = false;
                }
                this.selectedPropertyName = row.PropertyName;
                this.selectedPropertyID = row.PropertyId;
                this.selectedOwnerID = row.OwnerId;

                //showRightPanel = true;
                this.template
                    .querySelectorAll("c-leaflet-example")
                    .forEach((element) => {
                        element.zoomToPin(
                            this.selectedPropertyID
                        );
                    });

                this.showHideRightPanel(this.selectedPropertyID, this.selectedOwnerID, this.selectedPropertyName, this.speedMode);
                break;
                /*case "logACall":
                  this.selectedOwnerName = row.PrimaryOwnerName;
                  this.selectedPropertyID = row.PropertyId;
                  this.selectedOwnerID = row.OwnerId;
                  this.handleCallCreated();
                  //this.openCallModal();
                  setTimeout(
                    function () {
                      this.template
                        .querySelectorAll("c-logacallowners")
                        .forEach((element) => {
                          //console.log(
                            "this.selectedPropertyID2 " + this.selectedPropertyID
                          );
                          //console.log("this.selectedOwnerID2 " + this.selectedOwnerID);
                          ////console.log("element");
                          element.getPropertyOwners1(
                            this.selectedPropertyID,
                            this.selectedOwnerID
                          );
                        });
                    }.bind(this),
                    1000
                  );
                  //this.handleCallCreated();
                  /*getNotesByPropertyID({ pid: this.selectedPropertyID })
                    .then((result) => {
                      if (this.notesList) {
                        this.notesList = result;
                      } else {
                        this.notesList = result;
                      }
                      this.openCallModal();
                      
                    })
                    .catch((error) => {
                      //console.log(error);
                    });

                  break;
                case "userRecord":
                  //this.noteID = "a081k000007tzCqAAI";//row.Notes;
                  this.selectedOwnerName = row.PrimaryOwnerName;
                  this.selectedPropertyID = row.PropertyId;
                  this.selectedPropertyName = row.PropertyName;
                  this.selectedOwnerID = row.OwnerId;

                  this.openmodal();
                  setTimeout(
                    function () {
                      this.template
                        .querySelectorAll("c-property-owner-manager")
                        .forEach((element) => {
                          //console.log(
                            "this.selectedPropertyID2 " + this.selectedPropertyID
                          );
                          //console.log("this.selectedOwnerID2 " + this.selectedOwnerID);
                          ////console.log("element");
                          element.getPropertyOwners1(
                            this.selectedPropertyID,
                            this.selectedOwnerID
                          );
                        });
                    }.bind(this),
                    1000
                  );
                  //this.template.querySelector("c-property-owner-manager").getPropertyOwners1();
                  //this.GetPropertyOwners();
                  //this.showRecData = true;
                  break;*/
            case "getReonomy":
                this.selectedPropertyName = row.PropertyName;
                this.selectedPropertyID = row.PropertyId;
                this.selectedOwnerID = row.OwnerId;
                row.gbdstatus = "Pending";
                row.dynamicIcon = "action:more";
                this.properties.gbdstatus = row.gbdstatus;
                this.properties = [...this.properties];
                setTimeout(
                    function() {
                        getReonomyLWCPropertyID({ pid: row.PropertyId })
                            .then((result) => {
                                console.log('getReonomyData', result);
                                if (result == "OK") {
                                    const evt = new ShowToastEvent({
                                        title: "Record Update",
                                        message: "GBD is updated",
                                        variant: "success",
                                        mode: "dismissable"
                                    });
                                    this.dispatchEvent(evt);
                                    //console.log('testing1');
                                    //this.showHideRightPanel(this.selectedPropertyID, this.selectedOwnerID, this.selectedPropertyName);
                                    //console.log('testing2');
                                    this.reFreshIfGBDDone();
                                } else {
                                    const evt = new ShowToastEvent({
                                        title: "Something went wrong",
                                        message: result,
                                        variant: "error",
                                        mode: "dismissable"
                                    });
                                    this.dispatchEvent(evt);
                                }
                            })
                            .catch((error) => {
                                //console.log(error);
                            });
                    }.bind(this),
                    2000
                );
                break;
        }
    }

    handleNextSide(event) {
        this.isIndexZero = false;
        this.indexofRow.index = this.indexofRow.index + 1;
        if (this.indexofRow.index == this.properties.length - 1) {
            this.isLastIndex = true;
            this.isIndexZero = false;
            console.log('this.isLastIndex', this.isLastIndex);
            console.log('this.isIndexZero', this.isIndexZero);
        }
        this.selectedPropertyName = this.properties[this.indexofRow.index].PropertyName;
        this.selectedPropertyID = this.properties[this.indexofRow.index].PropertyId;
        this.selectedOwnerID = this.properties[this.indexofRow.index].OwnerId;
        this.indexofRow = this.properties[this.indexofRow.index];
        console.log('this.indexofRow.index', this.indexofRow.index);
        //showRightPanel = true;
        this.showHideRightPanel(this.selectedPropertyID, this.selectedOwnerID, this.selectedPropertyName, this.speedMode);
    }
    handlePerviousSide(event) {
        this.selectedPropertyName = this.properties[this.indexofRow.index - 1].PropertyName;
        this.selectedPropertyID = this.properties[this.indexofRow.index - 1].PropertyId;
        this.selectedOwnerID = this.properties[this.indexofRow.index - 1].OwnerId;
        this.indexofRow = this.properties[this.indexofRow.index - 1];
        this.isLastIndex = false;
        this.indexofRow.index = this.indexofRow.index - 1;
        if (this.indexofRow.index == 0) {
            this.isIndexZero = true;
        }

        console.log('this.indexofRow.index', this.indexofRow.index);
        console.log('this.indexofRow.in', this.indexofRow);
        //showRightPanel = true;
        this.showHideRightPanel(this.selectedPropertyID, this.selectedOwnerID, this.selectedPropertyName, this.speedMode);
    }
    @track isOwnerFirstTime = true;
    /*showAccountForm(event){
      const accInd = parseInt(event.target.name);
      //console.log(this.ownersList[accInd]);
      if(this.ownersList[accInd].isShowForm == true){
        this.ownersList[accInd].isShowForm = false;
        this.ownersList[accInd].FormLabel = "Show";
      }else{
        this.ownersList[accInd].isShowForm = true;
        this.ownersList[accInd].FormLabel = "Hide";
      }
      
    }
    GetPropertyOwners(){
      GetOwnersByPropertyID({ pid: this.selectedPropertyID })
            .then((result) => {
              
                
              if(result != null && result.length > 0){
                result.forEach(each => {
                  each.isShowForm = false;
                  each.FormLabel = "Show";
                });  
              }
              this.ownersList = result;
              this.openmodal();
              
            })
            .catch((error) => {
              //console.log(error);
            });
          
    }*/
    /*get OwnerPhoneoptions() {
      return [
          { label: 'Good', value: 'Good' },
          { label: 'Bad', value: 'Bad' },
          { label: 'Unknown', value: 'Unknown' }
      ];
    }*/
    /*handleChangeprimaryphone(event) {
      //this.primaryphone = event.detail.value;
      
    }*/
    /*handleChangestatus(event){
      //console.log(event.detail.value) ;
      //console.log(event.target.name) ;
      //console.log(event.target.label);
      const accInd = parseInt(event.target.label);
      if(event.target.name == 'radioGroup-1'){
        this.ownersList[accInd].Phone_1_Status__c = event.detail.value;
      
      }
      else if(event.target.name == 'radioGroup-1'){
        this.ownersList[accInd].Phone_1_Status__c = event.detail.value;
      
      }
      else if(event.target.name == 'radioGroup-2'){
        this.ownersList[accInd].Phone_2_Status__c = event.detail.value;
      
      }
      else if(event.target.name == 'radioGroup-3'){
        this.ownersList[accInd].Phone_3_Status__c = event.detail.value;
      
      }
      else if(event.target.name == 'radioGroup-4'){
        this.ownersList[accInd].Phone_4_Status__c = event.detail.value;
      
      }
      else if(event.target.name == 'radioGroup-5'){
        this.ownersList[accInd].Phone_5_Status__c = event.detail.value;
      
      }
      else if(event.target.name == 'radioGroup-6'){
        this.ownersList[accInd].Phone_6_Status__c = event.detail.value;
      
      }
      else if(event.target.name == 'radioGroup-7'){
        this.ownersList[accInd].Phone_7_Status__c = event.detail.value;
      
      }
      else if(event.target.name == 'radioGroup-8'){
        this.ownersList[accInd].Phone_8_Status__c = event.detail.value;
      
      }
      else if(event.target.name == 'radioGroup-9'){
        this.ownersList[accInd].Phone_9_Status__c = event.detail.value;
      
      }
      else if(event.target.name == 'radioGroup-10'){
        this.ownersList[accInd].Phone_10_Status__c = event.detail.value;
      
      }
      
      
    }*/
    reFreshIfGBDDone() {
        //console.log('testing3');
        this.template
            .querySelector(".searcDataTable")
            .classList.remove("slds-hidden");

        setTimeout(
            function() {
                getIsOwnerCreated()
                    .then((result) => {
                        if (result) {
                            this.showHideRightPanel(this.selectedPropertyID, this.selectedOwnerID, this.selectedPropertyName, this.speedMode);
                            setTimeout(
                                function() {
                                    this.searchProperties();
                                    this.template
                                        .querySelector(".searcDataTable")
                                        .classList.toggle("slds-hidden");
                                }.bind(this),
                                900
                            );
                        } else {
                            //console.log('testing1');
                            //console.log('testing2');
                            this.reFreshIfGBDDone();
                        }
                    })
                    .catch((error) => {
                        //console.log(error);
                    });
            }.bind(this),
            1000
        );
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
    handlePropertyRowAction(event) {
        const pAction = event.detail.action;
        const row = event.detail.row;
        switch (pAction.name) {
            case "getReonomy":
                row.gbdstatus = "Pending";
                this.properties.gbdstatus = row.gbdstatus;
                this.properties = [...this.properties];
                getReonomyLWCPropertyID({ pid: row.ID })
                    .then((result) => {
                        if (result == "OK") {
                            const evt = new ShowToastEvent({
                                title: "Record Update",
                                message: "GBD is updated",
                                variant: "success",
                                mode: "dismissable"
                            });
                            this.dispatchEvent(evt);
                            this.handleClick();
                            this.closePropertyModal();
                        } else {
                            const evt = new ShowToastEvent({
                                title: "Something went wrong",
                                message: result,
                                variant: "error",
                                mode: "dismissable"
                            });
                            this.dispatchEvent(evt);
                        }
                    })
                    .catch((error) => {
                        //console.log(error);
                    });
                break;
            case "getDetail":
                console.log("this.currentUserProfile" + this.currentUserProfile)
                if (this.currentUserProfile == "Partner Community User") {
                    window.open(
                        communitySetting.Property_URL__c + row.ID
                    );
                } else {
                    window.open(
                        "/" +
                        row.ID +
                        "/view"
                    );
                }
                break;
        }
    }

    handleCallRowAction(event) {}
        //popup functions
    openmodal() {
        this.openmodelv = true;
        this.noteListShow = true;
        this.editNoteForm = false;
        this.newNoteForm = false;
    }
    openCallList() {
        this.callListShow = true;
        this.newCallForm = false;
    }

    saveCallList() {
        GetSaveLogACall({
                ownerID: this.selectedOwnerID,
                propertyID: this.selectedPropertyID,
                subject: this.callSubject,
                comment: this.callComment
            })
            .then((result) => {
                this.closeCallModal();
            })
            .catch((error) => {
                //console.log(error);
            });
    }
    handleCallCreated() {
        GetLogACallByPropertyOwner({
                pid: this.selectedPropertyID,
                oid: this.selectedOwnerID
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
                //console.log(error);
            });
        //this.closeCallModal();
        ////console.log("this.callList"+this.callList);
    }
    newCallModel() {
        this.callListShow = false;
        this.newCallForm = true;
        //this.noteListShow = false;
    }
    openPropertyModal() {
        this.openpropertymodelv = true;
    }
    closePropertyModal() {
        this.openpropertymodelv = false;
    }
    openCallModal() {
        this.noteListShow = true;
        this.opencallmodelv = true;
        this.callListShow = true;
        this.newCallForm = false;
    }
    closeCallModal() {
        this.opencallmodelv = false;
    }
    openmodallist() {
        this.noteListShow = true;
        this.editNoteForm = false;
        this.newNoteForm = false;
    }
    closeModal() {
        this.openmodelv = false;
        this.openmodelv1 = false;
    }
    saveMethod() {
            this.closeModal();
        }
        // popup functions end
    onLoadMoreHandler(event) {
        /*//console.log('load more');
            this.addMoreData();

            if(this.addMoreDataCounter === 4) {
                this.isLoaded = false;
            }*/
    }
    handleNoteCreated() {
        // Run code when account is created.
        this.noteListShow = true;
        this.editNoteForm = false;
        this.newNoteForm = false;
        this.openmodelv = false;
    }
    handleCallCreated1() {
        // Run code when account is created.
        this.callListShow = true;
        this.newCallForm = false;
        this.searchProperties();
        this.handleCallCreated();
    }
    openNewNote() {
        this.noteListShow = false;
        this.editNoteForm = false;
        this.newNoteForm = true;
    }

    loadMoreData(event) {
        //Display a spinner to signal that data is being loaded
        event.target.isLoading = true;
        //Display "Loading" when more data is being loaded
        this.loadMoreStatus = "Loading";
        fetchData(10)
            .then((data) => {
                if (data.length >= this.totalNumberOfRows) {
                    event.target.enableInfiniteLoading = false;
                    this.loadMoreStatus = "No more data to load";
                } else {
                    const currentData = this.data;
                    //Appends new data to the end of the table
                    const newData = currentData.concat(data);
                    this.data = newData;
                    this.loadMoreStatus = "";
                }
                event.target.isLoading = false;
            })
            .catch((error) => {
                //console.log(error);
            });
    }
    @track mapdetail
    handleOpenSidePanel(event) {
        console.log("details in searchproperty filter", event.detail);
        this.mapdetail = event.detail;
        this.mapdetail.forEach((ele, ind) => {
            this.mappropertyId = ele.proId;
            this.mapownerId = ele.oId;
            this.mappName = ele.pName;
        });
        console.log("this.mappropertyId101",this.mapdetail);
        console.log("this.mappropertyId10",this.mappropertyId);
        console.log("this.mapownerId",this.mapownerId);
        console.log("this.mappName",this.mappName);
        this.showHideRightPanel(this.mappropertyId, this.mapownerId, this.mappName, this.speedMode);
    }
    @track displayPageNo = 1;
    @track isPreviousShow = false;
    @track showData1 = true;
    @track showData2 = false;
    nextPage() {
        this.showData2 = true;
        this.offset++;
        this.searchProperties();
        this.displayPageNo++;
        this.isPreviousShow = true;
        if (this.properties != undefined &&
            this.properties != [] &&
            this.properties.length > 0) {
            //console.log("testing");

        }
    }
    previousPage() {
        this.showData1 = true;
        //console.log("this.offset", this.offset);

        if (this.offset >= 1) {

            if (this.offset == 1) {
                //console.log("this.offset2", this.offset);
                this.offset -= 1;
                this.displayPageNo--;
                this.searchProperties();
                this.isPreviousShow = false;
            } else if (this.offset >= 1) {
                //console.log("this.offset1", this.offset);
                this.offset--;
                this.searchProperties();
                this.displayPageNo--;
                this.isPreviousShow = true;
            }
        }

    }

    @track i = 0;
    getAllGBD(i) {
        if (this.properties != null && this.properties.length > 0) {
            if (this.i == this.properties.length) {
                this.searchProperties();
                this.i = 0;
                return 1;
            } else if (this.i < this.properties.length) {
                this.selectedPropertyName = this.properties[this.i].PropertyName;
                this.selectedPropertyID = this.properties[this.i].PropertyId;
                this.selectedOwnerID = this.properties[this.i].OwnerId;
                this.properties[this.i].gbdstatus = "Pending";
                this.properties[this.i].dynamicIcon = "action:more";
                this.properties.gbdstatus = this.properties[this.i].gbdstatus;
                this.properties = [...this.properties];
                getReonomyLWCPropertyID({ pid: this.properties[this.i].PropertyId })
                    .then((result) => {
                        if (result == "OK") {
                            console.log('in if count', this.i);
                            console.log('in if result is done?', result);
                            console.log('this.properties[this.i].PropertyId ', this.properties[this.i].PropertyId);
                            const evt = new ShowToastEvent({
                                title: "Record Update",
                                message: "GBD is updated",
                                variant: "success",
                                mode: "dismissable"
                            });
                            this.dispatchEvent(evt);
                            setTimeout(
                                function() {
                                    this.getAllGBD(this.i++);
                                }.bind(this),
                                1000
                            )
                        } else {

                            console.log('in else count', this.i);
                            console.log('this.properties[this.i].PropertyId ???????????????', this.properties[this.i].PropertyId);

                            console.log('in else result is done?', result);
                            const evt = new ShowToastEvent({
                                title: "Something went wrong",
                                message: result,
                                variant: "error",
                                mode: "dismissable"
                            });
                            this.dispatchEvent(evt);
                            setTimeout(
                                function() {
                                    this.getAllGBD(this.i++);
                                }.bind(this),
                                1000
                            )
                        }
                    })
                    .catch((error) => {});
            }
        }
    }
    updatestatus1(event) {
        this.statusSelected = event.detail;
        this.searchProperties();

    }

    @track showInsert = false;
    @track showError = false;
    handleClosePopup() {
        this.showInsert = false;
    }
    handleOnClickOK() {
        this.showError = false;
    }

    handleOnClick() {
        this.showInsert = true;

    }
    handleSearchSave() {
        if (this.Searchname != null && this.Searchname != '') {
            SaveSearch({
                    Keyword: this.filterKeyWord,
                    City: this.cityAddress1.toString(),
                    ZipCode: this.zipAddress.toString(),
                    NoOfUnits: this.numberOfUnit,
                    NoOfUnitsTo: this.numberOfUnitTo,
                    YearBuilt: this.yearBuilt,
                    YearBuiltTo: this.yearBuiltTo,
                    Zoning: this.zoningf,
                    BuildingRSF: this.buildingSF,
                    BuildingRSFTo: this.buildingSFTo,
                    Status: this.statusSelected.toString(),
                    AttemptedDate: this.AttemptedDate,
                    AttemptedDateTo: this.AttemptedDateTo,
                    DateAcquired: this.DateAcquired,
                    DateAcquiredTo: this.DateAcquiredTo,
                    LastContactDate: this.lastContactedDate,
                    LastContactDateTo: this.lastContactedDateTo,
                    NoOfPropertyOwned: this.numberOfProperties,
                    NoOfPropertyOwnedTo: this.numberOfPropertiesTo,
                    //NoOfPropertyInResult: "",
                    //OutofAreaOwned: "",
                    NoOfMonthsOwned: this.numberOfMonthsOwned,
                    Market: this.MarketSelectedOptionsValue.toString(),
                    Neighborhood: this.NeighborhoodSelectedOptionsValue.toString(),
                    name: this.Searchname,
                    PotentialMotivation: this.PotentialMotivationtoSellSelectedValue.toString(),
                    Lookingfor: this.LookingforSelectedValue.toString(),
                    BuyerLocation: this.BuyerLocationSelectedValue.toString(),
                    phone: this.phoneChexbox.toString(),
                    spanish: this.phoneChexbox1.toString(),
                    beach: this.phoneChexbox2.toString(),
                    gbdCheck: this.gbdChexbox.toString(),
                    likelyCheck: this.likelyChexbox.toString()
                })
                .then((result) => {
                    this.saveSearchList = result;
                    this.saveSearchOptions();
                    const evt = new ShowToastEvent({
                        title: "Save Search",
                        message: "Search is Saved",
                        variant: "success",
                        mode: "dismissable"
                    });
                    this.dispatchEvent(evt);
                    this.Searchname = "";
                    this.showInsert = false;
                })
                .catch((error) => {
                    //console.log(error);
                });
        } else if (this.noteChange == null || this.noteChange == '') {
            //console.log('this.noteChange', this.noteChange);
            this.showError = true;
        }
    }
}