const functions = require("firebase-functions");
const admin = require("firebase-admin");
// FlutterFlow initializes the Firebase Admin app for Cloud Functions.
function readText(value, field, maxLength, required = false) {
  if (value === undefined || value === null) {
    if (required)
      throw new functions.https.HttpsError(
        "invalid-argument",
        field + " is required.",
      );
    return "";
  }
  if (typeof value !== "string" && typeof value !== "number")
    throw new functions.https.HttpsError(
      "invalid-argument",
      field + " must be text.",
    );
  const text = String(value)
    .replace(/[\u0000-\u001f\u007f]/g, " ")
    .replace(/\s+/g, " ")
    .trim();
  if (text.length > maxLength)
    throw new functions.https.HttpsError(
      "invalid-argument",
      field + " is too long.",
    );
  if (required && !text)
    throw new functions.https.HttpsError(
      "invalid-argument",
      field + " is required.",
    );
  return text;
}
exports.sendListingMessage = functions
  .region("us-central1")
  .https.onCall(async (data, context) => {
    if (!context.auth || !context.auth.uid)
      throw new functions.https.HttpsError(
        "unauthenticated",
        "Sign in before sending a message.",
      );
    const senderId = context.auth.uid;
    const conversationId = readText(
      data && data.conversationId,
      "Conversation ID",
      200,
      true,
    );
    const messageText = readText(
      data && data.messageText,
      "Message",
      2000,
      true,
    );
    const db = admin.firestore();
    const conversationRef = db.collection("conversations").doc(conversationId);
    const senderRef = db.collection("users").doc(senderId);
    await db.runTransaction(async (transaction) => {
      const snapshot = await transaction.get(conversationRef);
      if (!snapshot.exists)
        throw new functions.https.HttpsError(
          "not-found",
          "This conversation could not be found.",
        );
      const conversation = snapshot.data();
      const participants = Array.isArray(conversation.participants)
        ? conversation.participants
        : [];
      if (!participants.includes(senderId))
        throw new functions.https.HttpsError(
          "permission-denied",
          "You are not part of this conversation.",
        );
      const messageRef = db.collection("messages").doc();
      const timestamp = admin.firestore.Timestamp.now();
      transaction.create(messageRef, {
        conversationRef,
        senderRef,
        messageText,
        timestamp,
        isRead: false,
      });
      transaction.update(conversationRef, {
        lastMessage: messageText,
        lastMessageTime: timestamp,
      });
    });
    return true;
  });
