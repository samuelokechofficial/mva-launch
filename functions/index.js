/**
 * Import function triggers from their respective submodules:
 *
 * const {onCall} = require("firebase-functions/v2/https");
 * const {onDocumentWritten} = require("firebase-functions/v2/firestore");
 *
 * See a full list of supported triggers at https://firebase.google.com/docs/functions
 */

const {onRequest} = require("firebase-functions/v2/https");
const logger = require("firebase-functions/logger");

// Create and deploy your first functions
// https://firebase.google.com/docs/functions/get-started

// exports.helloWorld = onRequest((request, response) => {
//   logger.info("Hello logs!", {structuredData: true});
//   response.send("Hello from Firebase!");
// });

const functions = require("firebase-functions");
const stripe = require("stripe")("sk_test_51PAZ18FOucM1Bho8lYHm4ApqWtQkwEtKsUw6tljF9OQI33t992UMf755Li5cArfU4PCAuYHCoPLxnyCNXJ9irLPB00NYAMUKj5");

exports.stripePaymentIntentRequest = functions.https.onRequest(async (req, res) => {
    try {
        let customerId;

        //Gets the customer who's email id matches the one sent by the client
        const customerList = await stripe.customers.list({
            email: req.body.email,
            limit: 1
        });
                
        //Checks the if the customer exists, if not creates a new customer
        if (customerList.data.length !== 0) {
            customerId = customerList.data[0].id;
        }
        else {
            const customer = await stripe.customers.create({
                email: req.body.email
            });
            customerId = customer.data.id;
        }

        //Creates a temporary secret key linked with the customer 
        const ephemeralKey = await stripe.ephemeralKeys.create(
            { customer: customerId },
            { apiVersion: '2020-08-27' }
        );

        //Creates a new payment intent with amount passed in from the client
        const paymentIntent = await stripe.paymentIntents.create({
            amount: parseInt(req.body.amount),
            currency: 'usd',
            customer: customerId,
        })

        res.status(200).send({
            paymentIntent: paymentIntent.client_secret,
            ephemeralKey: ephemeralKey.secret,
            customer: customerId,
            success: true,
        })
        
    } catch (error) {
        res.status(404).send({ success: false, error: error.message })
    }
});

//const fetch = require('node-fetch'); // Import fetch library
//const fetch = require('node-fetch').default; // Import fetch library
//import fetch from 'node-fetch'; // Import fetch library
let fetch;
try {
  fetch = require('node-fetch');
} catch (error) {
  // Handle the error
}
const apiKey = 'your-public-key'; // Your public key
const primaryKey = '168f2442b7fd4dac9004985c04d4d13c'
const secondarykey = '54f907331b2e4dca885684d1866cb1ab'

exports.initiatePayment = functions.https.onRequest(async (req, res) => {
    res.status(200).send('Payment initiated successfully');
    /*try {
      const phoneNumber = req.body.phoneNumber;
      const email = req.body.email;
      const userId = req.body.userId;
  
      // Prepare the request to MTN MoMo API
      const mtnMoMoResponse = await fetch('https://sandbox.momodeveloper.mtn.com/collection/v1_0/requesttopay', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'Ocp-Apim-Subscription-Key': '168f2442b7fd4dac9004985c04d4d13c', // Replace with your MTN MoMo API key
        },
        body: JSON.stringify({
          amount: '2000',
          currency: 'UGX',
          externalId: userId,
          payer: {
            partyIdType: 'MSISDN',
            partyId: phoneNumber,
          },
          payerMessage: 'Payment for services',
          payeeNote: 'Service payment',
        }),
      });
  
      const mtnMoMoData = await mtnMoMoResponse.json();
      console.log('MTN MoMo API response:', mtnMoMoData);
  
      // Respond to the Flutter app
      res.status(200).send('Payment initiated successfully');
    } catch (error) {
      console.error('Error initiating payment:', error);
      res.status(500).send('Error initiating payment');
    }*/
  });

exports.makemadpayment = functions.https.onRequest(async (req, res) => {
    try {
        // Request body
        const body = {
            "amount": "2000",
            "currency": "UGX",
            "externalId": "12345ee",
            "payer": {
                "partyIdType": "MSISDN",
                "partyId": "256789464362"
            },
            "payerMessage": "string",
            "payeeNote": "string"
        };

        // Make HTTP request to MTN MoMo API
        const response = await fetch('https://sandbox.momodeveloper.mtn.com/collection/v1_0/requesttopay', {
            method: 'POST',
            body: JSON.stringify(body),
            // Request headers
            headers: {
                'Content-Type': 'application/json',
                'Cache-Control': 'no-cache',
                'Ocp-Apim-Subscription-Key': '168f2442b7fd4dac9004985c04d4d13c',
            }
        });

        // Handle response
        const responseBody = await response.text();
        console.log(response.status);
        console.log(responseBody);

        // Send response to client
        res.status(response.status).send(responseBody);
    } catch (error) {
        console.error(error);
        res.status(500).send(error.message);
    }
});

exports.testpay = functions.https.onRequest(async (req, res) => {
    res.status(200).send('hello client')
});


const axios = require('axios');

// Firebase Cloud Function to make a request to MTN MoMo API
exports.makeMoMoRequest = functions.https.onRequest(async (req, res) => {
    try {
        // Your MTN MoMo API credentials
        const API_USER = '168f2442b7fd4dac9004985c04d4d13c'; //primary key
        const API_KEY = '54f907331b2e4dca885684d1866cb1ab'; //secondary key
        
        // Define the request data
        const requestData = {
            amount: '1000', // Amount to request
            currency: 'EUR', // Currency
            externalId: '123456', // Your unique identifier for the transaction
            payer: {
                partyIdType: 'MSISDN',
                partyId: '256789464362' // Phone number of the payer
            },
            payerMessage: 'Payment for goods',
            payeeNote: 'Order ID: 123456'
        };
        
        // Make a POST request to MTN MoMo API
        const response = await axios.post('https://sandbox.momodeveloper.mtn.com/v1_0/requesttopay', requestData, {
            headers: {
                'Authorization': `Bearer ${API_KEY}`,
                'X-Target-Environment': 'sandbox',
                'Content-Type': 'application/json',
                'Ocp-Apim-Subscription-Key': API_USER
            }
        });

        // Handle response from MTN MoMo API
        console.log('MoMo API Response:', response.data);
        res.status(200).send(response.data);
    } catch (error) {
        console.error('Error making request to MTN MoMo API:', error);
        res.status(500).send('Error making request to MTN MoMo API');
    }
});

const admin = require('firebase-admin')

exports.handleFlutterwaveCallback = functions.https.onRequest(async (req, res)=>{
    const transactionData = req.body
    const firestore = admin.firestore();
    const transactionRef = firestore.collection('transactions').doc();
    return transactionRef.set(transactionData).then(()=>{
        res.status(200).send('Transaction Data saved successfully');
    }).catch(error => {
        console.error('Error saving transaction data:', error);
        res.status(500).send('Error saving transaction data');
    });
});
