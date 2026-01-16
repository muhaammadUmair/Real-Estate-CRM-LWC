const submitLog = (emailBody, sendDateLetter, ownerName, ownerFirstName, ownerAddress, ownerCity, ownerState, ownerZip, proname,
    curreentuserSignature, curreentuserSignatureimg, userSignature, userSignatureimg, curreentuserMobilePhone,
    curreentuseremail, curreentuserfirstname, curreentuserlastname, curreentuserphone, curreentuserLICENSE,
    curreentuserBigTitle, userFirstName, userLastName, userMobilePhone, userPhone, userEmail, userLICENSE,
    userBigTitle
) => {
    console.log("IN SHARED CLASS1");
    var str = '';

    str = emailBody;
    console.log("IN SHARED CLASS2");
    var count = (str.match(/{Cell Phone}/g) || []).length;
    str = str.replace("<!DOCTYPE html>", "");
    console.log("IN SHARED CLASS3");
    str = str.replace("<html>", "");
    str = str.replace("<head>", "");
    str = str.replace("</head>", "");
    str = str.replace("</html>", "");
    str = str.replace("(Date)", sendDateLetter);
    console.log("IN SHARED CLASS4");
    str = str.replace("(Address Name)", titleCase(ownerName));
    console.log("IN SHARED CLASS5");
    str = str.replace("(Address)", titleCase(ownerAddress));
    console.log("IN SHARED CLASS6");
    var cityState =
        titleCase(ownerCity) + ", " + ownerState + ", " + ownerZip;
    str = str.replace("(City, State ZIP)", cityState);
    //str = str.replace("(Mailing Name)", titleCase(ownerName));
    str = str.replace("(Mailing Name)", titleCase(ownerFirstName));
    str = str.replace("(property address)", proname);
    if (curreentuserSignature != null && curreentuserSignature != '') {
        str = str.replace('{Signature}', curreentuserSignatureimg);
    } else {
        str = str.replace('{Signature}', "<br/><br/><br/>");
    }
    if (userSignature != null && userSignature != '') {
        str = str.replace('{Signature}', userSignatureimg);
    } else {
        str = str.replace('{Signature}', "<br/><br/><br/>");
    }
    if (count == 3) {
        if (curreentuserMobilePhone) {
            str = str.replace("{Cell Phone}", curreentuserMobilePhone);
        } else {
            str = str.replace("{Cell Phone} or", "");
        }
        str = str.replace("{MM Email}", curreentuseremail);
    }

    str = str.replace("{First Name}", titleCase(curreentuserfirstname));
    str = str.replace("{Last Name}", titleCase(curreentuserlastname));
    if (curreentuserphone) {
        str = str.replace("{Office Phone}", curreentuserphone);
        str = str.replace("Direct:", "Direct :");
    } else {
        str = str.replace("{Office Phone}", "");
        str = str.replace("Direct:", "");
    }
    if (curreentuserMobilePhone) {
        str = str.replace("{Cell Phone}", curreentuserMobilePhone);
        str = str.replace("Cell:", "Cell :");
    } else {
        str = str.replace("{Cell Phone}", "");
        str = str.replace("Cell:", "");
    }


    str = str.replace("{MM Email}", curreentuseremail);
    if (curreentuserLICENSE != null && curreentuserLICENSE != '') {
        str = str.replace("{License}", curreentuserLICENSE);
    } else {
        str = str.replace("{License}", "");
    }
    if (curreentuserBigTitle != null && curreentuserBigTitle != '') {
        str = str.replace("{BIG Title}", curreentuserBigTitle);
    } else {
        str = str.replace("{BIG Title}", "");
    }


    if (userFirstName != null && userFirstName != "") {
        str = str.replace("{First Name}", titleCase(userFirstName));
    } else {
        str = str.replace("{First Name}", "");
    }
    if (userLastName != null && userLastName != "") {
        str = str.replace("{Last Name}", titleCase(userLastName));
    } else {
        str = str.replace("{Last Name}", "");
    }
    if (userMobilePhone != null && userMobilePhone != "") {
        str = str.replace("{Cell Phone}", userMobilePhone);
    } else {
        str = str.replace("{Cell Phone}", "");
        str = str.replace("Cell:", "");
    }
    if (userPhone != null && userPhone != "") {
        str = str.replace("{Office Phone}", userPhone);
    } else {
        str = str.replace("{Office Phone}", "");
        str = str.replace("Direct:", "");
    }
    if (userEmail != null && userEmail != "") {
        str = str.replace("{MM Email}", userEmail);
    } else {
        str = str.replace("{MM Email}", "");
    }
    str = str.replace("(Director Phone)", userPhone);
    str = str.replace("(Director Email)", userEmail);
    if (userLICENSE != null && userLICENSE != '') {
        str = str.replace("{License}", userLICENSE);
    } else {
        str = str.replace("{License}", "");
    }
    if (userBigTitle != null && userBigTitle != '') {
        str = str.replace("{BIG Title}", userBigTitle);
    } else {
        str = str.replace("{BIG Title}", "");
    }
    str = str.trim();
    console.log("this.str" + str);
    //var emailHTMLBody = str;
    //this.emailBody = str;
    return str;

};
const titleCase = (str) => {
    var wordsArray = str.toLowerCase().split(/\s+/);
    var upperCased = wordsArray.map(function(word) {
        return word.charAt(0).toUpperCase() + word.substr(1);
    });
    return upperCased.join(" ");
};
export { submitLog };