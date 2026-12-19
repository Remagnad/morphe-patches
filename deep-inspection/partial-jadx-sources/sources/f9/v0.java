package f9;

import android.content.Context;
import android.util.Log;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import javax.inject.Inject;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class v0 extends c0 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f10752n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f10753o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f10754p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public v0(@ApplicationContext Context context) {
        super(context);
        gi.k.m(context, "context");
        this.f10752n = v0.class.getSimpleName();
        this.f10753o = "https://m.so.com/s?q=%s&srcg=cs_sxllq_7&nav=0&src=mbsug_hotword";
        this.f10754p = "https://mbsug.ssl.so.com/sug-hot?channel=type_news&realhot_limit=60&src=cs_sxllq_5";
    }

    @Override // f9.c0
    public final ArrayList c(String str) throws JSONException {
        ArrayList arrayList = new ArrayList();
        JSONObject jSONObject = new JSONObject(str);
        String strOptString = jSONObject.optString("data");
        String strOptString2 = jSONObject.optString("msg");
        Log.d(this.f10752n, "360 errno: " + jSONObject.optInt("errno") + " msg: " + strOptString2);
        JSONArray jSONArray = new JSONArray(strOptString);
        int length = jSONArray.length();
        for (int i6 = 0; i6 < length; i6++) {
            JSONObject jSONObject2 = jSONArray.getJSONObject(i6);
            String strOptString3 = jSONObject2.optString("title");
            String str2 = String.format(this.f10753o, Arrays.copyOf(new Object[]{strOptString3}, 1));
            gi.k.l(str2, "format(format, *args)");
            gi.k.l(strOptString3, "kwd");
            z zVar = new z(strOptString3, str2);
            String strOptString4 = jSONObject2.optString("hot");
            gi.k.l(strOptString4, "o.optString(\"hot\")");
            LinkedHashMap linkedHashMap = zVar.f10807c;
            linkedHashMap.put("hot", strOptString4);
            String strOptString5 = jSONObject2.optString("is_new");
            gi.k.l(strOptString5, "o.optString(\"is_new\")");
            linkedHashMap.put("is_new", strOptString5);
            arrayList.add(zVar);
        }
        return arrayList;
    }
}
