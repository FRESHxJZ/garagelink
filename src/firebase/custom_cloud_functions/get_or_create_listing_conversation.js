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
exports.getOrCreateListingConversation = functions
  .region("us-central1")
  .https.onCall(async (data, context) => {
    if (!context.auth || !context.auth.uid)
      throw new functions.https.HttpsError(
        "unauthenticated",
        "Sign in before messaging a GarageLink seller.",
      );
    const buyerId = context.auth.uid;
    const listingId = readText(data && data.listingId, "Listing ID", 150, true);
    const db = admin.firestore();
    const listingRef = db.collection("partListings").doc(listingId);
    const listingSnapshot = await listingRef.get();
    if (!listingSnapshot.exists)
      throw new functions.https.HttpsError(
        "not-found",
        "This listing is no longer available.",
      );
    const listing = listingSnapshot.data();
    const sellerId = readText(listing.sellerId, "Seller", 128, true);
    if (sellerId === buyerId)
      throw new functions.https.HttpsError(
        "failed-precondition",
        "You cannot message your own listing.",
      );
    const status = String(listing.status || "active").toLowerCase();
    if (
      ["sold", "inactive", "deleted", "removed", "archived", "draft"].includes(
        status,
      )
    )
      throw new functions.https.HttpsError(
        "failed-precondition",
        "This listing is not available for messaging.",
      );
    const conversationId =
      "listing_" + listingId + "_" + buyerId + "_" + sellerId;
    const conversationRef = db.collection("conversations").doc(conversationId);
    const buyerRef = db.collection("users").doc(buyerId);
    const sellerRef = db.collection("users").doc(sellerId);
    await db.runTransaction(async (transaction) => {
      const snapshot = await transaction.get(conversationRef);
      if (snapshot.exists) return;
      transaction.create(conversationRef, {
        conversationId,
        buyerRef,
        sellerRef,
        listingRef,
        listingId,
        participants: [buyerId, sellerId],
        lastMessage: "",
        lastMessageTime: admin.firestore.FieldValue.serverTimestamp(),
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
      });
    });
    return conversationId;
  });
