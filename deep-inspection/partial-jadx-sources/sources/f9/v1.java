package f9;

import android.content.res.Resources;
import android.net.Uri;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.search.plugin.honeyboard.PluginHoneyBoardConstants;
import com.sec.android.app.launcher.R;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class v1 extends w1 {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f10755i;

    public /* synthetic */ v1(int i6) {
        this.f10755i = i6;
    }

    @Override // f9.w1
    public final String b(JSONObject jSONObject) {
        String string;
        String string2;
        String string3 = null;
        int i6 = 0;
        switch (this.f10755i) {
            case 0:
                StringBuilder sb2 = new StringBuilder();
                try {
                    JSONArray jSONArray = jSONObject.getJSONArray("artists");
                    if (jSONArray != null) {
                        while (i6 < jSONArray.length()) {
                            int i10 = i6 + 1;
                            JSONObject jSONObject2 = jSONArray.getJSONObject(i6);
                            gi.k.l(jSONObject2, PluginHoneyBoardConstants.Melon.CONTENTS_CATEGORY_ARTIST);
                            try {
                                string = jSONObject2.getString(FlagManager.EXTRA_NAME);
                            } catch (JSONException unused) {
                                string = null;
                            }
                            sb2.append(string);
                            if (i10 < jSONArray.length()) {
                                sb2.append(", ");
                            }
                            i6 = i10;
                        }
                    }
                    break;
                } catch (Exception e3) {
                    android.support.v4.media.e.y("parseSubCategory: json error ", e3.getMessage(), "AlbumCategory");
                }
                String string4 = sb2.toString();
                gi.k.l(string4, "result.toString()");
                return string4;
            case 1:
            case 2:
            default:
                return "";
            case 3:
                try {
                    String string5 = jSONObject.getJSONObject("owner").getString("display_name");
                    gi.k.l(string5, "{\n                val ow…play_name\")\n            }");
                    return string5;
                } catch (Exception unused2) {
                    return "";
                }
            case 4:
                try {
                    string3 = jSONObject.getString("publisher");
                    break;
                } catch (JSONException unused3) {
                }
                return string3 == null ? "" : string3;
            case 5:
                StringBuilder sb3 = new StringBuilder();
                try {
                    JSONArray jSONArray2 = jSONObject.getJSONArray("artists");
                    while (i6 < jSONArray2.length()) {
                        int i11 = i6 + 1;
                        JSONObject jSONObject3 = jSONArray2.getJSONObject(i6);
                        gi.k.l(jSONObject3, PluginHoneyBoardConstants.Melon.CONTENTS_CATEGORY_ARTIST);
                        try {
                            string2 = jSONObject3.getString(FlagManager.EXTRA_NAME);
                        } catch (JSONException unused4) {
                            string2 = null;
                        }
                        sb3.append(string2);
                        if (i11 < jSONArray2.length()) {
                            sb3.append(", ");
                        }
                        i6 = i11;
                        break;
                    }
                } catch (Exception e10) {
                    android.support.v4.media.e.y("getDescription: json error ", e10.getMessage(), "SongCategory");
                }
                String string6 = sb3.toString();
                gi.k.l(string6, "result.toString()");
                return string6;
        }
    }

    @Override // f9.w1
    public final Uri c(JSONObject jSONObject) throws JSONException {
        switch (this.f10755i) {
            case 5:
                JSONObject jSONObject2 = jSONObject.getJSONObject(PluginHoneyBoardConstants.Melon.CONTENTS_CATEGORY_ALBUM);
                gi.k.l(jSONObject2, PluginHoneyBoardConstants.Melon.CONTENTS_CATEGORY_ALBUM);
                return super.c(jSONObject2);
            default:
                return super.c(jSONObject);
        }
    }

    @Override // f9.w1
    public final String d(Resources resources) {
        switch (this.f10755i) {
            case 0:
                String string = resources.getString(R.string.search_category_albums);
                gi.k.l(string, "resources.getString(R.st…g.search_category_albums)");
                return string;
            case 1:
                String string2 = resources.getString(R.string.search_category_artists);
                gi.k.l(string2, "resources.getString(R.st….search_category_artists)");
                return string2;
            case 2:
                String string3 = resources.getString(R.string.search_category_episodes);
                gi.k.l(string3, "resources.getString(R.st…search_category_episodes)");
                return string3;
            case 3:
                String string4 = resources.getString(R.string.search_category_playlists);
                gi.k.l(string4, "resources.getString(R.st…earch_category_playlists)");
                return string4;
            case 4:
                String string5 = resources.getString(R.string.search_category_podcasts);
                gi.k.l(string5, "resources.getString(R.st…search_category_podcasts)");
                return string5;
            default:
                String string6 = resources.getString(R.string.search_category_songs);
                gi.k.l(string6, "resources.getString(R.st…ng.search_category_songs)");
                return string6;
        }
    }
}
