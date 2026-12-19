package g9;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.util.Base64;
import android.util.Log;
import com.android.systemui.plugins.WeatherData;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.samsung.android.gtscell.data.FieldName;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import kotlin.coroutines.Continuation;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class l2 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f11863k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f11864l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f11865m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f11866n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f11867o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f11868p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l2(String str) {
        super("com.iloen.melon/", str);
        gi.k.m(str, "keyword");
        this.f11863k = "SearchEngineMelon";
        this.f11864l = 9000;
        this.f11865m = 20;
        this.f11866n = "https://alliance.melon.com";
        this.f11867o = "SSFND";
        this.f11868p = "SSFND";
    }

    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) throws Throwable {
        if (!vVar.d()) {
            return uh.a.O(new c9.v0("com.iloen.melon/", this.f11733h));
        }
        try {
            return uh.a.O(j(vVar.f12006a, k(this.f11733h)));
        } catch (Exception unused) {
            return uh.a.O(new c9.v0(this.f11732e, this.f11733h));
        }
    }

    public final c9.w0 j(Context context, JSONObject jSONObject) throws JSONException {
        c9.w0 w0Var;
        JSONArray jSONArray;
        int i6;
        int i10;
        int i11;
        c9.w0 w0Var2 = new c9.w0("com.iloen.melon/", this.f11733h);
        int i12 = 0;
        byte[] bArrDecode = Base64.decode("Y29tLmlsb2VuLm1lbG9u", 0);
        gi.k.l(bArrDecode, "decode(encoded, Base64.DEFAULT)");
        w0Var2.f4273f = new String(bArrDecode, dn.a.f9100a);
        w0Var2.f4279l = context.getPackageManager().getLaunchIntentForPackage(w0Var2.f4273f);
        JSONArray jSONArray2 = jSONObject.getJSONArray("categories");
        gi.k.l(jSONArray2, "jsonObject.getJSONArray(\"categories\")");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        ArrayList arrayList = new ArrayList();
        int length = jSONArray2.length();
        int i13 = 0;
        while (i12 < length) {
            JSONObject jSONObject2 = jSONArray2.getJSONObject(i12);
            String string = jSONObject2.getString(SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            jSONObject2.getInt("totalCount");
            JSONArray jSONArray3 = jSONObject2.getJSONArray(FieldName.ITEMS);
            String strL = android.support.v4.media.e.l("items result count ", jSONArray3.length());
            String str = this.f11863k;
            Log.i(str, strL);
            int length2 = jSONArray3.length();
            int i14 = i13;
            while (true) {
                if (i13 >= length2) {
                    w0Var = w0Var2;
                    jSONArray = jSONArray2;
                    i6 = i12;
                    i10 = length;
                    i13 = i14;
                    break;
                }
                c9.o oVar = new c9.o();
                JSONObject jSONObject3 = jSONArray3.getJSONObject(i13);
                jSONArray = jSONArray2;
                String string2 = jSONObject3.getString("title");
                i10 = length;
                JSONArray jSONArray4 = jSONArray3;
                String string3 = jSONObject3.getString(WeatherData.DESCRIPTION_KEY);
                int i15 = length2;
                w0Var = w0Var2;
                String string4 = jSONObject3.getJSONObject("images").getString("large");
                JSONObject jSONObject4 = jSONObject3.getJSONObject("links");
                i6 = i12;
                String string5 = jSONObject4.getString("android");
                gi.k.l(string, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                oVar.f4209f = string;
                gi.k.l(string2, "title");
                oVar.f4204a = string2;
                gi.k.l(string3, WeatherData.DESCRIPTION_KEY);
                oVar.f4205b = string3;
                gi.k.l(string5, "link");
                Log.i(str, "deep link intent : ".concat(string5));
                Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(string5));
                intent.addFlags(32);
                intent.addFlags(268468224);
                intent.setPackage("com.iloen.melon");
                oVar.f4212i = intent;
                String string6 = jSONObject4.getString("mobile");
                gi.k.l(string6, "links.getString(\"mobile\")");
                oVar.f4245n = string6;
                String string7 = jSONObject3.getString(SALogging.Constants.Detail.KEY_TYPE);
                gi.k.l(string7, "item.getString(\"type\")");
                oVar.f4244m = string7;
                if (string4 != null) {
                    oVar.f4210g = Uri.parse(string4);
                }
                String str2 = oVar.f4209f;
                c9.d0 d0Var = (c9.d0) linkedHashMap.get(str2);
                if (d0Var == null) {
                    d0Var = new c9.d0();
                    gi.k.m(str2, "<set-?>");
                    d0Var.f4209f = str2;
                    d0Var.f4204a = str2;
                    d0Var.f4208e = 0;
                    linkedHashMap.put(str2, d0Var);
                    i11 = 0;
                } else {
                    i11 = 0;
                }
                d0Var.f4207d.add(oVar);
                arrayList.add(oVar);
                if (arrayList.size() >= this.f11865m) {
                    i13 = i11;
                    break;
                }
                i13++;
                jSONArray2 = jSONArray;
                length = i10;
                i14 = i11;
                jSONArray3 = jSONArray4;
                length2 = i15;
                w0Var2 = w0Var;
                i12 = i6;
            }
            i12 = i6 + 1;
            jSONArray2 = jSONArray;
            length = i10;
            w0Var2 = w0Var;
        }
        c9.w0 w0Var3 = w0Var2;
        Iterator it = linkedHashMap.keySet().iterator();
        while (it.hasNext()) {
            c9.d0 d0Var2 = (c9.d0) linkedHashMap.get((String) it.next());
            if (d0Var2 != null) {
                ArrayList arrayList2 = d0Var2.f4207d;
                d0Var2.f4208e = arrayList2.size();
                String str3 = d0Var2.f4209f;
                int i16 = (str3 == null || str3.length() == 0) ? 1 : i13;
                c9.w0 w0Var4 = w0Var3;
                ArrayList arrayList3 = w0Var4.f4272e;
                if (i16 == 0) {
                    arrayList3.add(d0Var2);
                }
                arrayList3.addAll(arrayList2);
                w0Var3 = w0Var4;
            }
        }
        return w0Var3;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v15 */
    /* JADX WARN: Type inference failed for: r10v16 */
    /* JADX WARN: Type inference failed for: r10v2 */
    /* JADX WARN: Type inference failed for: r10v5, types: [java.net.HttpURLConnection] */
    public final JSONObject k(String str) throws Throwable {
        Throwable th2;
        ?? r10;
        Exception e3;
        HttpURLConnection httpURLConnection;
        int i6 = this.f11864l;
        String str2 = this.f11863k;
        Log.i(str2, "get JSON from web api");
        JSONObject jSONObject = new JSONObject();
        BufferedReader bufferedReader = null;
        try {
            try {
                URLConnection uRLConnectionOpenConnection = new URL(this.f11866n + "/samsung/v1/finder/searchKeyword.json?cpId=" + this.f11867o + "&cpKey=" + this.f11868p + "&searchKeyword=" + str).openConnection();
                gi.k.k(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
                httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
                try {
                    httpURLConnection.setConnectTimeout(i6);
                    httpURLConnection.setReadTimeout(i6);
                    if (httpURLConnection.getResponseCode() == 200) {
                        BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream()));
                        try {
                            StringBuilder sb2 = new StringBuilder();
                            while (true) {
                                String line = bufferedReader2.readLine();
                                if (line == null) {
                                    break;
                                }
                                sb2.append(line);
                                sb2.append(ParserConstants.NEW_LINE);
                            }
                            bufferedReader = bufferedReader2;
                            jSONObject = new JSONObject(sb2.toString());
                        } catch (Exception e10) {
                            e3 = e10;
                            bufferedReader = bufferedReader2;
                            httpURLConnection = httpURLConnection;
                            Log.i(str2, "can not get JSON from web api: " + e3);
                            if (bufferedReader != null) {
                                try {
                                    bufferedReader.close();
                                } catch (IOException e11) {
                                    Log.i(str2, "Exception in closing BufferedReader: " + e11);
                                }
                            }
                            if (httpURLConnection != null) {
                            }
                            return jSONObject;
                        } catch (Throwable th3) {
                            th2 = th3;
                            bufferedReader = bufferedReader2;
                            r10 = httpURLConnection;
                            if (bufferedReader != null) {
                                try {
                                    bufferedReader.close();
                                } catch (IOException e12) {
                                    Log.i(str2, "Exception in closing BufferedReader: " + e12);
                                }
                            }
                            if (r10 == 0) {
                                throw th2;
                            }
                            r10.disconnect();
                            throw th2;
                        }
                    } else {
                        Log.i(str2, "URL Connection Error code: " + httpURLConnection.getResponseCode());
                    }
                    if (bufferedReader != null) {
                        try {
                            bufferedReader.close();
                        } catch (IOException e13) {
                            Log.i(str2, "Exception in closing BufferedReader: " + e13);
                        }
                    }
                } catch (Exception e14) {
                    e3 = e14;
                    httpURLConnection = httpURLConnection;
                }
            } catch (Throwable th4) {
                th2 = th4;
                this = this;
            }
        } catch (Exception e15) {
            e3 = e15;
            httpURLConnection = null;
        } catch (Throwable th5) {
            th2 = th5;
            r10 = 0;
        }
        httpURLConnection.disconnect();
        return jSONObject;
    }
}
