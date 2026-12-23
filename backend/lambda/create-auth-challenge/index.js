// ### About this Flow ###
// Using Custom Auth Flow through Amazon Cognito User Pools with Lambda Triggers to complete a 'CUSTOM_CHALLENGE'.
//
// ### About this function ###
// This CreateAuthChallengeSMS function (2nd of 4 triggers) creates the type of 'CUSTOM_CHALLENGE' as a one-time pass code sent via SMS. A one-time randomly generated 6-digit code (passCode)
// is sent via SMS (through Amazon SNS) to the user's mobile phone number during authentication. The generated passCode is stored in privateChallengeParameters.passCode and passed to the VerifyAuthChallenge function
// that will verify the user's entered passCode (received via SMS) into the mobile/web app matches the passCode passed privately through privateChallengeParameters.passCode.

// ### Next steps ###
// Instead of using the "crypto-secure-random-digit" library to generate random 6-digit codes, create a base32 secret for the user (if not exist) and
// generate a 6-digit code based on this secret. Much like TOTP except for the secret is never shared with the user. With a base32 secret associated with the user,
// we can easily switch from 6-digit code via SMS to 6-digit code generated based on shared secret via TOTP using the OATH module of a YubiKey or an authenticator app.
//
// Updated: Jul 16, 2024
'use strict';

const crypto_secure_random_digit = require("crypto-secure-random-digit");
const AWS_SNS = require("@aws-sdk/client-sns");
const AWS_SES = require("@aws-sdk/client-ses");

let sns = new AWS_SNS.SNSClient({
    region: process.env.REGION,
    credentials: {
        accessKeyId: process.env.ACCESS_KEY_ID,
        secretAccessKey: process.env.SECRET_ACCESS_KEY
    }
});

let ses = new AWS_SES.SESClient({
    region: process.env.REGION,
    credentials: {
        accessKeyId: process.env.ACCESS_KEY_ID,
        secretAccessKey: process.env.SECRET_ACCESS_KEY
    }
});

// Main handler
exports.handler = async (event = {}) => {
    console.log('RECEIVED event: ', JSON.stringify(event, null, 2));


    let passCode;
    let phoneNumber = event.request.userAttributes.phone_number;
    let email = event.request.userAttributes.email;


    if (event.request.userNotFound) {
        throw new Error("User not found. Please register first.");
    }

    // The first CUSTOM_CHALLENGE request for authentication from
    // iOS AWSMobileClient actually comes in as an "SRP_A" challenge (a bug in the AWS SDK for iOS?)
    // web (Angular) comes in with an empty event.request.session
    if (event.request.session && event.request.session.length && event.request.session.slice(-1)[0].challengeName == "SRP_A" || event.request.session.length == 0) {

        passCode = crypto_secure_random_digit.randomDigits(6).join('');
        await sendSMSviaSNS(phoneNumber, passCode);
        await sendEmailviaSES(email, passCode);

    } else {
        const previousChallenge = event.request.session.slice(-1)[0];
        passCode = previousChallenge.challengeMetadata.match(/CODE-(\d*)/)[1];
    }

    const redactedPhoneNumber = redactData(phoneNumber, "phone") ?? "";
    const redactedEmail = redactData(email, "email") ?? "";

    event.response.publicChallengeParameters = {
        phone: redactedPhoneNumber,
        email: redactedEmail
    };
    event.response.privateChallengeParameters = { passCode };
    event.response.challengeMetadata = `CODE-${passCode}`;

    console.log('RETURNED event: ', JSON.stringify(event, null, 2));

    return event;
};

// Send secret code over SMS via Amazon Simple Notification Service (SNS)
async function sendSMSviaSNS(phoneNumber, passCode) {
    try {
        const params = {
            "Message": "Taxzilla: Your secret code: " + passCode,
            "PhoneNumber": phoneNumber
        };
        await sns.send(new AWS_SNS.PublishCommand(params));

    } catch (e) {
        console.log('Error sending SMS: ', e);
    }
}

// Send secret code over E-mail via Amazon Simple Email Service (SES)
async function sendEmailviaSES(email, passCode) {
    try {
        const params = {
            "Destination": {
                "ToAddresses": [email],
            },
            "Message": {
                "Body": {
                    "Text": {
                        "Data": `Your verification code to login to Taxzilla is ${passCode}.`,
                    },
                },
                "Subject": {
                    "Data": "Verification code",
                },
            },
            "Source": 'no-reply@taxzilla.in',
        };

        await ses.send(
            new AWS_SES.SendEmailCommand(params),
        );

    } catch (e) {
        console.log('Error sending E-mail: ', e);
    }
}


function redactData(data, type) {
    if (typeof data !== 'string') {
        throw new TypeError('Input data must be a string');
    }

    if (type === 'phone') {
        // Handle variations in phone number format (including extensions)
        const regex = /(?:\+?\d{1,2}[-.\s]?)?\(?\d{3}\)?[-\.\s]?\d{3}[-\.\s]?\d{4}(?:[-\.\s]\d+)?/;
        const match = data.match(regex);
        if (match) {
            const firstPart = data.slice(0, 5); // Capture country code or area code (optional)
            const lastDigits = data.slice(-4); // Preserve the last 4 digits
            const redactPlaceholder = 'X'.repeat(data.length-8);
            return firstPart + redactPlaceholder + lastDigits;
        } else {
            console.warn('Invalid phone number format:', data);
            return data; // Return unredacted data if format is invalid
        }
    } else if (type === 'email') {
        // Extract username and domain, redact username, and keep domain
        const parts = data.split('@');
        if (parts.length === 2) {
            const username = parts[0];
            const redactedUsername = username.replace(/./g, (char, index) => (index > 0 && index < username.length - 1) ? 'X' : char);
            return redactedUsername + '@' + parts[1];
        } else {
            console.warn('Invalid email address format:', data);
            return data; // Return unredacted data if format is invalid
        }
    } else {
        throw new Error('Invalid data type. Supported types: "phone", "email"');
    }
}