const functions = require("firebase-functions");
const admin = require("firebase-admin");
const axios = require("axios");
const cheerio = require("cheerio");

admin.initializeApp();
const db = admin.firestore();

/**
 * HTTP ile tetiklenen course sync function
 * Tarayıcıdan çağrılabilir
 */
exports.syncCourses = functions.https.onRequest(async (req, res) => {
  try {
    const url =
      "https://suis.sabanciuniv.edu/prod/bwckctlg.p_display_courses";

    const response = await axios.get(url);
    const html = response.data;
    const $ = cheerio.load(html);

    let syncedCount = 0;

    /**
     * SUIS sayfasındaki tabloyu parse ediyoruz
     * Selector'lar sayfa yapısına göre seçildi
     */
    $("table.datadisplaytable tr").each(async (index, element) => {
      const rowText = $(element).text().replace(/\s+/g, " ").trim();

      // CS derslerini filtreliyoruz (örnek)
      if (rowText.startsWith("CS")) {
        const parts = rowText.split(" - ");

        if (parts.length < 2) return;

        const courseCode = parts[0].split(" ")[0]; // CS310
        const courseName = parts[1]; // Mobile Application Development

        await db
          .collection("courses")
          .doc(courseCode)
          .set(
            {
              id: courseCode,
              courseId: courseCode,
              courseName: courseName,
              createdBy: "system",
              createdAt: admin.firestore.FieldValue.serverTimestamp(),
            },
            { merge: true }
          );

        syncedCount++;
      }
    });

    res.status(200).send(`Courses synced successfully: ${syncedCount}`);
  } catch (error) {
    console.error("SYNC ERROR:", error);
    res.status(500).send("Error syncing courses");
  }
});
