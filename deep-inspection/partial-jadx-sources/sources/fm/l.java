package fm;

import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends JSONObject {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f11300a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f11301b;

    public l(int i6) {
        this.f11300a = i6;
        this.f11301b = i6 == 6 ? "Poor network connectivity. Please try again later. Please make sure app has internet access permission" : i6 == 5 ? "Please add 'android.permission.INTERNET' in your applications manifest file." : i6 == 7 ? "Unable to process your request now. An internal error happened. Please try later." : i6 == 8 ? "Request to Branch server timed out. Please check your connection or try again later." : i6 == 9 ? "Request was canceled due to new requests being scheduled before it could be completed." : i6 == 10 ? "The search service is disabled." : i6 == 11 ? "Unable to open the destination application or its fallback url." : i6 == 12 ? "Unable to open the web url associated with the app." : i6 == 13 ? "Unable to open the Google Play Store for the app." : i6 == 14 ? "An unknown error happened. Unable to open the app." : "An unknown error occurred.";
    }

    public l(JSONObject jSONObject) {
        super(jSONObject.toString());
        this.f11301b = optString("message");
        int iOptInt = optInt("code");
        this.f11300a = iOptInt == 400 ? 2 : iOptInt == 401 ? 3 : iOptInt == 404 ? 4 : 1;
    }
}
