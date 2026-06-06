
const functions = require("firebase-functions");
const admin = require("firebase-admin");
const nodemailer = require("nodemailer");

// admin.initializeApp();

// // ================= EMAIL TRANSPORT =================
// const transporter = nodemailer.createTransport({
//   service: "gmail",
//   auth: {
//     user: "givehub67@gmail.com",
//     pass: "ujct aynj urwc tmji"
//   }
// });

// exports.sendOrderEmail = functions.firestore
//   .document("orders/{orderId}")
//   .onCreate(async (snap, context) => {

//     const order = snap.data();
//      console.log("ORDER RECEIVED:", order);
//     const mailOptions = {
//       from: "Baby Shop <givehub67@gmail.com>",
//       to: order.email,
//       subject: "🎉 Order Confirmed - Baby Shop",
//       html: `
//         <div style="font-family:Arial;padding:20px">
//           <h2 style="color:#f35c82;">Thank you for your order ❤️</h2>

//           <p>Your order has been successfully placed.</p>

//           <h3>Order Details:</h3>
//           <p><b>Order ID:</b> ${order.orderId}</p>
//           <p><b>Total:</b> Rs ${order.total}</p>
//           <p><b>Status:</b> ${order.status}</p>

//           <hr/>

//           <p style="color:gray">We will notify you when your order is shipped.</p>
//         </div>
//       `
//     };

//     await transporter.sendMail(mailOptions);
//     return null;
//   });

//   exports.sendStatusUpdateEmail = functions.firestore
//   .document("orders/{orderId}")
//   .onUpdate(async (change, context) => {

//     const before = change.before.data();
//     const after = change.after.data();

//     if (before.status === after.status) return null;

//     let message = "";

//     if (after.status === "Shipped") {
//       message = "🚚 Your order is on the way!";
//     } else if (after.status === "Delivered") {
//       message = "🎉 Your order has been delivered!";
//     } else if (after.status === "Cancelled") {
//       message = "❌ Your order has been cancelled.";
//     } else {
//       message = "📦 Your order status has been updated.";
//     }

//     const mailOptions = {
//       from: "Baby Shop <givehub67@gmail.com>",
//       to: after.email,
//       subject: "📦 Order Status Update",
//       html: `
//         <div style="font-family:Arial;padding:20px">
//           <h2 style="color:#f35c82;">Order Update</h2>

//           <p>${message}</p>

//           <p><b>Order ID:</b> ${after.orderId}</p>
//           <p><b>Current Status:</b> ${after.status}</p>

//           <hr/>
//           <p>Thank you for shopping with Baby Shop 💖</p>
//         </div>
//       `
//     };

//     await transporter.sendMail(mailOptions);
//     return null;
//   });

// For cost control, you can set the maximum number of containers that can be
// running at the same time. This helps mitigate the impact of unexpected
// traffic spikes by instead downgrading performance. This limit is a
// per-function limit. You can override the limit for each function using the
// `maxInstances` option in the function's options, e.g.
// `onRequest({ maxInstances: 5 }, (req, res) => { ... })`.
// NOTE: setGlobalOptions does not apply to functions using the v1 API. V1
// functions should each use functions.runWith({ maxInstances: 10 }) instead.
// In the v1 API, each function can only serve one request per container, so
// this will be the maximum concurrent request count.
setGlobalOptions({ maxInstances: 10 });

// Create and deploy your first functions
// https://firebase.google.com/docs/functions/get-started

// exports.helloWorld = onRequest((request, response) => {
//   logger.info("Hello logs!", {structuredData: true});
//   response.send("Hello from Firebase!");
// });
