package f9;

import android.content.Intent;
import android.content.res.Resources;
import android.net.Uri;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.search.plugin.honeyboard.PluginHoneyBoardConstants;
import com.samsung.android.gtscell.data.FieldName;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public abstract class w1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10761a = "artists";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10762b = "playlists";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f10763c = "albums";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10764d = "tracks";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f10765e = "shows";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f10766f = "episodes";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f10767g = FieldName.ITEMS;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f10768h = "com.spotify.music";

    public final Intent a(String str, String str2) {
        Intent intentPutExtra = new Intent("android.intent.action.VIEW", Uri.parse("spotify:" + str + PairAppsItem.DELIMITER_USER_ID + str2)).setPackage(this.f10768h).putExtra("android.intent.extra.REFERRER", Uri.parse("android-app://com.samsung.android.app.galaxyfinder"));
        gi.k.l(intentPutExtra, "Intent(Intent.ACTION_VIE…erPackage\")\n            )");
        return intentPutExtra;
    }

    public abstract String b(JSONObject jSONObject);

    public Uri c(JSONObject jSONObject) throws JSONException {
        JSONArray jSONArray;
        String string;
        try {
            jSONArray = jSONObject.getJSONArray("images");
            gi.k.l(jSONArray, "{\n            jsonObject…tJSONArray(key)\n        }");
        } catch (JSONException unused) {
            jSONArray = new JSONArray();
        }
        if (jSONArray.length() != 0) {
            JSONObject jSONObject2 = jSONArray.getJSONObject(0);
            gi.k.l(jSONObject2, "image");
            try {
                string = jSONObject2.getString("url");
            } catch (JSONException unused2) {
                string = null;
            }
        } else {
            string = null;
        }
        if (string != null) {
            return Uri.parse(string);
        }
        return null;
    }

    public abstract String d(Resources resources);

    public final ArrayList e(JSONObject jSONObject, Resources resources) throws JSONException {
        JSONArray jSONArray;
        String string;
        String str;
        ArrayList arrayList = new ArrayList();
        v1 v1Var = (v1) this;
        int i6 = v1Var.f10755i;
        String str2 = v1Var.f10767g;
        switch (i6) {
            case 0:
                jSONArray = jSONObject.getJSONObject(v1Var.f10763c).getJSONArray(str2);
                gi.k.l(jSONArray, "jsonObject.getJSONObject…BUMS).getJSONArray(ITEMS)");
                break;
            case 1:
                jSONArray = jSONObject.getJSONObject(v1Var.f10761a).getJSONArray(str2);
                gi.k.l(jSONArray, "jsonObject.getJSONObject…ISTS).getJSONArray(ITEMS)");
                break;
            case 2:
                jSONArray = jSONObject.getJSONObject(v1Var.f10766f).getJSONArray(str2);
                gi.k.l(jSONArray, "jsonObject.getJSONObject…ODES).getJSONArray(ITEMS)");
                break;
            case 3:
                jSONArray = jSONObject.getJSONObject(v1Var.f10762b).getJSONArray(str2);
                gi.k.l(jSONArray, "jsonObject.getJSONObject…ISTS).getJSONArray(ITEMS)");
                break;
            case 4:
                jSONArray = jSONObject.getJSONObject(v1Var.f10765e).getJSONArray(str2);
                gi.k.l(jSONArray, "jsonObject.getJSONObject…ASTS).getJSONArray(ITEMS)");
                break;
            default:
                jSONArray = jSONObject.getJSONObject(v1Var.f10764d).getJSONArray(str2);
                gi.k.l(jSONArray, "jsonObject.getJSONObject…ONGS).getJSONArray(ITEMS)");
                break;
        }
        try {
            int length = jSONArray.length();
            for (int i10 = 0; i10 < length; i10++) {
                c9.b0 b0Var = new c9.b0();
                JSONObject jSONObject2 = jSONArray.getJSONObject(i10);
                gi.k.l(jSONObject2, "json");
                try {
                    string = jSONObject2.getString(FlagManager.EXTRA_NAME);
                } catch (JSONException unused) {
                    string = null;
                }
                String str3 = "";
                if (string == null) {
                    string = "";
                }
                b0Var.f4204a = string;
                b0Var.f4205b = b(jSONObject2);
                b0Var.f4210g = c(jSONObject2);
                b0Var.f4209f = d(resources);
                switch (((v1) this).f10755i) {
                    case 0:
                        str = PluginHoneyBoardConstants.Melon.CONTENTS_CATEGORY_ALBUM;
                        break;
                    case 1:
                        str = PluginHoneyBoardConstants.Melon.CONTENTS_CATEGORY_ARTIST;
                        break;
                    case 2:
                        str = "episode";
                        break;
                    case 3:
                        str = "playlist";
                        break;
                    case 4:
                        str = "show";
                        break;
                    default:
                        str = "track";
                        break;
                }
                try {
                    String string2 = jSONObject2.getString("id");
                    gi.k.l(string2, "{\n            jsonObject.getString(\"id\")\n        }");
                    str3 = string2;
                } catch (JSONException unused2) {
                }
                b0Var.f4212i = a(str, str3);
                arrayList.add(b0Var);
            }
        } catch (JSONException e3) {
            android.support.v4.media.e.y("parseSubCategory: json error ", e3.getMessage(), "SongCategory");
        }
        return arrayList;
    }
}
