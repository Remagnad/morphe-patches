package g9;

import android.content.ContentResolver;
import android.content.Intent;
import android.content.res.Resources;
import android.database.Cursor;
import android.net.Uri;
import android.util.Base64;
import android.util.Log;
import com.android.systemui.plugins.WeatherData;
import com.google.api.client.http.HttpMethods;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.samsung.android.gtscell.data.FieldName;
import com.sec.android.app.launcher.R;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class x2 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f12042k = 1;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Object f12043l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Object f12044m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Object f12045n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x2(f9.c1 c1Var, String str, ContentResolver contentResolver) {
        super(c1Var.f10464a, str);
        gi.k.m(str, "keyword");
        this.f12044m = c1Var;
        this.f12043l = contentResolver;
        this.f12045n = "SearchEngineSearchableV1";
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static void k(c9.w0 w0Var, JSONObject jSONObject) throws JSONException {
        String string;
        String string2;
        JSONArray jSONArray;
        int i6;
        JSONArray jSONArray2;
        int i10;
        c9.j0 j0Var;
        c9.d dVar;
        String string3;
        c9.d dVarB;
        String str = "{\n            jsonObject.getString(key)\n        }";
        String str2 = "";
        ArrayList arrayList = w0Var.f4272e;
        ArrayList arrayList2 = new ArrayList();
        JSONArray jSONArray3 = jSONObject.getJSONArray("categories");
        int length = jSONArray3.length();
        for (int i11 = 0; i11 < length; i11++) {
            JSONObject jSONObject2 = jSONArray3.getJSONObject(i11);
            gi.k.l(jSONObject2, "category");
            try {
                string = jSONObject2.getString(SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                gi.k.l(string, str);
            } catch (JSONException unused) {
                string = str2;
            }
            try {
                string2 = jSONObject2.getString("totalCount");
                gi.k.l(string2, str);
            } catch (JSONException unused2) {
                string2 = str2;
            }
            c9.d0 d0Var = new c9.d0();
            d0Var.f4204a = string;
            d0Var.f4208e = Integer.parseInt(string2);
            if (!d0Var.f()) {
                arrayList2.add(d0Var);
            }
            ArrayList arrayList3 = new ArrayList();
            try {
                jSONArray = jSONObject2.getJSONArray(FieldName.ITEMS);
                gi.k.l(jSONArray, "{\n            jsonObject…tJSONArray(key)\n        }");
            } catch (JSONException unused3) {
                jSONArray = new JSONArray();
            }
            JSONArray jSONArray4 = jSONArray;
            int length2 = jSONArray4.length();
            int i12 = 0;
            while (i12 < length2) {
                JSONObject jSONObject3 = jSONArray4.getJSONObject(i12);
                String string4 = jSONObject3.has("ObjectType") ? jSONObject3.getString("ObjectType") : str2;
                String str3 = str;
                String str4 = str2;
                JSONArray jSONArray5 = jSONArray3;
                try {
                    if (string4 != null) {
                        i6 = length;
                        jSONArray2 = jSONArray4;
                        i10 = length2;
                        switch (string4.hashCode()) {
                            case -1681432327:
                                if (string4.equals("Members")) {
                                    c9.l0 l0Var = new c9.l0();
                                    dVar = new c9.p();
                                    try {
                                        if (jSONObject3.has("title")) {
                                            String string5 = jSONObject3.getString("title");
                                            gi.k.l(string5, "jsonObject.getString(JSON_NAME_TITLE)");
                                            dVar.f4204a = string5;
                                        }
                                        if (jSONObject3.has(ParserConstants.ATTR_ICON)) {
                                            dVar.f4210g = Uri.parse(jSONObject3.getString(ParserConstants.ATTR_ICON));
                                        }
                                        if (jSONObject3.has(WeatherData.DESCRIPTION_KEY)) {
                                            String string6 = jSONObject3.getString(WeatherData.DESCRIPTION_KEY);
                                            gi.k.l(string6, "jsonObject.getString(JSON_NAME_DESCRIPTION)");
                                            dVar.f4205b = string6;
                                        }
                                        Intent intentA = l0Var.a(jSONObject3);
                                        dVar.f4212i = intentA;
                                        if (intentA != null) {
                                            intentA.addFlags(268468224);
                                        }
                                    } catch (JSONException e3) {
                                        LogTagBuildersKt.debug(l0Var, "Fail to parse: " + e3);
                                    }
                                }
                                dVarB = dVar;
                                break;
                            case -1675388953:
                                if (string4.equals("Message")) {
                                    dVarB = new c9.k0(1).b(jSONObject3);
                                    break;
                                }
                                break;
                            case -1144651765:
                                if (string4.equals("MyFiles")) {
                                    c9.l0 l0Var2 = new c9.l0();
                                    c9.s sVar = new c9.s();
                                    try {
                                        jSONObject3.getLong("ObjectId");
                                        if (jSONObject3.has("fileName")) {
                                            String string7 = jSONObject3.getString("fileName");
                                            gi.k.l(string7, "jsonObject.getString(JSON_NAME_FILE_NAME)");
                                            sVar.f4204a = string7;
                                        }
                                        if (jSONObject3.has(ParserConstants.ATTR_ICON)) {
                                            sVar.f4210g = Uri.parse(jSONObject3.getString(ParserConstants.ATTR_ICON));
                                        }
                                        if (jSONObject3.has("date")) {
                                            String string8 = jSONObject3.getString("date");
                                            gi.k.l(string8, "jsonObject.getString(JSON_NAME_DATE)");
                                            sVar.f4256m = string8;
                                        }
                                        if (jSONObject3.has("fileSize")) {
                                            sVar.f4257n = jSONObject3.getLong("fileSize");
                                        }
                                        if (jSONObject3.has(BnrUtils.FILE_PATH)) {
                                            String string9 = jSONObject3.getString(BnrUtils.FILE_PATH);
                                            gi.k.l(string9, "jsonObject.getString(JSON_NAME_FILE_PATH)");
                                            sVar.f4258o = string9;
                                        }
                                        if (jSONObject3.has("mimeType")) {
                                            gi.k.l(jSONObject3.getString("mimeType"), "jsonObject.getString(JSON_NAME_MIME_TYPE)");
                                        }
                                        Intent intentA2 = l0Var2.a(jSONObject3);
                                        sVar.f4212i = intentA2;
                                        if (intentA2 != null) {
                                            intentA2.addFlags(268468224);
                                        }
                                    } catch (JSONException e10) {
                                        LogTagBuildersKt.debug(l0Var2, "Fail to parse: " + e10);
                                    }
                                    dVarB = sVar;
                                    break;
                                }
                                break;
                            case -502807437:
                                if (string4.equals("Contacts")) {
                                    dVarB = new c9.k0(0).b(jSONObject3);
                                    break;
                                }
                                break;
                            case 2047634:
                                if (string4.equals("Apps")) {
                                    c9.l0 l0Var3 = new c9.l0();
                                    c9.p pVar = new c9.p();
                                    try {
                                        String string10 = jSONObject3.toString();
                                        gi.k.l(string10, "jsonObject.toString()");
                                        pVar.f4204a = string10;
                                        if (jSONObject3.has("appName")) {
                                            String string11 = jSONObject3.getString("appName");
                                            gi.k.l(string11, "jsonObject.getString(JSON_NAME_APP_NAME)");
                                            pVar.f4204a = string11;
                                        }
                                        if (jSONObject3.has(ParserConstants.ATTR_ICON)) {
                                            pVar.f4210g = Uri.parse(jSONObject3.getString(ParserConstants.ATTR_ICON));
                                        }
                                        Intent intentA3 = l0Var3.a(jSONObject3);
                                        pVar.f4212i = intentA3;
                                        if (intentA3 != null) {
                                            intentA3.addFlags(268468224);
                                        }
                                    } catch (JSONException e11) {
                                        LogTagBuildersKt.debug(l0Var3, "Fail to parse: " + e11);
                                    }
                                    dVarB = pVar;
                                    break;
                                }
                                break;
                            case 67066748:
                                if (string4.equals("Email")) {
                                    c9.l0 l0Var4 = new c9.l0();
                                    c9.j jVar = new c9.j();
                                    try {
                                        jSONObject3.getLong("ObjectId");
                                        if (jSONObject3.has("sender")) {
                                            String string12 = jSONObject3.getString("sender");
                                            gi.k.l(string12, "jsonObject.getString(JSON_NAME_SENDER)");
                                            jVar.f4205b = string12;
                                        }
                                        if (jSONObject3.has("subject")) {
                                            String string13 = jSONObject3.getString("subject");
                                            gi.k.l(string13, "jsonObject.getString(JSON_NAME_SUBJECT)");
                                            jVar.f4204a = string13;
                                        }
                                        if (jSONObject3.has("date")) {
                                            jVar.f4216m = jSONObject3.getLong("date");
                                        }
                                        if (jSONObject3.has("body")) {
                                            String string14 = jSONObject3.getString("body");
                                            gi.k.l(string14, "jsonObject.getString(JSON_NAME_BODY)");
                                            jVar.f4206c = string14;
                                        }
                                        Intent intentA4 = l0Var4.a(jSONObject3);
                                        jVar.f4212i = intentA4;
                                        if (intentA4 != null) {
                                            intentA4.addFlags(268468224);
                                        }
                                    } catch (JSONException e12) {
                                        LogTagBuildersKt.debug(l0Var4, "Fail to parse: " + e12);
                                    }
                                    dVarB = jVar;
                                    break;
                                }
                                break;
                            case 1499275331:
                                if (string4.equals("Settings")) {
                                    dVarB = new c9.k0(2).b(jSONObject3);
                                    break;
                                }
                                break;
                        }
                        arrayList3.add(dVarB);
                        i12++;
                        jSONArray3 = jSONArray5;
                        str = str3;
                        str2 = str4;
                        length = i6;
                        jSONArray4 = jSONArray2;
                        length2 = i10;
                    } else {
                        i6 = length;
                        jSONArray2 = jSONArray4;
                        i10 = length2;
                    }
                    String string15 = jSONObject3.toString();
                    gi.k.l(string15, "jsonObject.toString()");
                    dVar.f4204a = string15;
                    dVar.f4212i = j0Var.a(jSONObject3);
                    if (jSONObject3.has("title")) {
                        String string16 = jSONObject3.getString("title");
                        gi.k.l(string16, "jsonObject.getString(JSON_NAME_TITLE)");
                        dVar.f4204a = string16;
                    }
                    if (jSONObject3.has(WeatherData.DESCRIPTION_KEY)) {
                        string3 = jSONObject3.getString(WeatherData.DESCRIPTION_KEY);
                        gi.k.l(string3, "jsonObject.getString(\n  …                        )");
                    } else {
                        string3 = str4;
                    }
                    dVar.f4205b = string3;
                    if (jSONObject3.has(ParserConstants.ATTR_ICON)) {
                        dVar.f4210g = Uri.parse(jSONObject3.getString(ParserConstants.ATTR_ICON));
                    }
                } catch (JSONException e13) {
                    LogTagBuildersKt.debug(j0Var, "Fail to parse: " + e13);
                }
                j0Var = new c9.j0();
                dVar = new c9.d();
                dVarB = dVar;
                arrayList3.add(dVarB);
                i12++;
                jSONArray3 = jSONArray5;
                str = str3;
                str2 = str4;
                length = i6;
                jSONArray4 = jSONArray2;
                length2 = i10;
            }
            arrayList2.addAll(arrayList3);
        }
        arrayList.addAll(arrayList2);
    }

    /* JADX WARN: Code duplicated, block: B:104:0x02fa A[PHI: r15
      0x02fa: PHI (r15v4 java.net.HttpURLConnection) = (r15v3 java.net.HttpURLConnection), (r15v9 java.net.HttpURLConnection) binds: [B:103:0x02f8, B:96:0x02e1] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:177:0x053a  */
    /* JADX WARN: Code duplicated, block: B:27:0x0111  */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) throws Throwable {
        c9.w0 v0Var;
        HttpURLConnection httpURLConnection;
        String string;
        HttpURLConnection httpURLConnection2;
        JSONObject jSONObject;
        Object obj;
        v2 v2Var;
        ArrayList arrayListC;
        c9.w0 w0Var;
        ArrayList arrayList;
        c9.w0 w0Var2;
        c9.w0 v0Var2;
        int i6 = this.f12042k;
        Object obj2 = this.f12044m;
        int i10 = 0;
        int i11 = 1;
        HttpURLConnection httpURLConnection3 = null;
        jSONObject = null;
        JSONObject jSONObject2 = null;
        JSONObject jSONObject3 = null;
        httpURLConnection = null;
        HttpURLConnection httpURLConnection4 = null;
        Object obj3 = this.f12043l;
        Object obj4 = this.f12045n;
        switch (i6) {
            case 0:
                if (continuation instanceof v2) {
                    v2Var = (v2) continuation;
                    int i12 = v2Var.f12026l;
                    if ((i12 & Integer.MIN_VALUE) != 0) {
                        v2Var.f12026l = i12 - Integer.MIN_VALUE;
                    } else {
                        v2Var = new v2(this, continuation);
                    }
                } else {
                    v2Var = new v2(this, continuation);
                }
                Object obj5 = v2Var.f12024j;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i13 = v2Var.f12026l;
                if (i13 == 0) {
                    uh.a.l0(obj5);
                    if (((f9.t0) obj4).d()) {
                        c9.w0 w0Var3 = new c9.w0("PREDICT_KEYWORD", this.f11733h);
                        Object value = vVar.f12012g.getValue();
                        gi.k.l(value, "<get-locale>(...)");
                        f9.m mVar = new f9.m((ContentResolver) obj3, (Locale) value, vVar.f12007b);
                        String str = this.f11733h;
                        gi.k.m(str, "query");
                        ArrayList arrayListC2 = mVar.c(str, null);
                        if (arrayListC2.isEmpty() && gi.k.d(Locale.KOREA.getLanguage(), mVar.f10640h.getLanguage())) {
                            HashMap map = new HashMap();
                            map.put("isKoreanQwertyConversionEnabled", Boolean.TRUE);
                            arrayListC = mVar.c(str, map);
                        } else {
                            arrayListC = arrayListC2;
                        }
                        v2Var.f12021e = w0Var3;
                        v2Var.f12022h = w0Var3;
                        v2Var.f12023i = arrayListC;
                        v2Var.f12026l = 1;
                        Object objJ = j(v2Var);
                        if (objJ == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        w0Var = w0Var3;
                        obj5 = objJ;
                        arrayList = arrayListC;
                        w0Var2 = w0Var;
                    } else {
                        v0Var2 = new c9.v0("PREDICT_KEYWORD", this.f11733h);
                    }
                    return uh.a.O(v0Var2);
                }
                if (i13 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                arrayList = v2Var.f12023i;
                w0Var2 = v2Var.f12022h;
                w0Var = v2Var.f12021e;
                uh.a.l0(obj5);
                ArrayList arrayList2 = new ArrayList();
                for (Object obj6 : (Iterable) obj5) {
                    if (dn.n.h0(((c9.w) obj6).f4267m, w0Var2.f4269b, true)) {
                        arrayList2.add(obj6);
                    }
                }
                w0Var2.f4272e.addAll(cn.m.H0(cn.m.G0(cn.m.x0(cn.m.z0(cn.m.z0(nm.m.C0(nm.m.P0(arrayList2, arrayList)), j8.j0.f15024u), new w2(w0Var2, i10)), j8.j0.f15025v), 2)));
                v0Var2 = w0Var;
                return uh.a.O(v0Var2);
            case 1:
                c9.w0 w0Var4 = new c9.w0(this.f11732e, this.f11733h);
                f9.c1 c1Var = (f9.c1) obj2;
                w0Var4.n(c1Var.f10467d);
                w0Var4.h(c1Var.f10468e);
                w0Var4.f4277j = c1Var.f10469f;
                w0Var4.f4275h = c1Var.f10470g;
                w0Var4.f4276i = c1Var.f10471h;
                w0Var4.f4279l = c1Var.f10478o;
                Intent intent = c1Var.f10477n;
                if (intent != null) {
                    intent.putExtra("query", w0Var4.f4269b);
                } else {
                    intent = null;
                }
                w0Var4.f4278k = intent;
                Uri.Builder builderAuthority = new Uri.Builder().scheme("content").authority(c1Var.f10474k);
                builderAuthority.appendQueryParameter("query", Uri.encode(this.f11733h));
                builderAuthority.appendQueryParameter("requestId", "-1");
                builderAuthority.appendQueryParameter("limit", "20");
                Cursor cursorQuery = ((ContentResolver) obj3).query(builderAuthority.build(), null, null, null, null, vVar.f12007b);
                if (cursorQuery != null) {
                    try {
                        Log.i((String) obj4, "query: " + ((f9.c1) obj2).f10464a + " " + cursorQuery.getCount());
                        cursorQuery.moveToFirst();
                        String string2 = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("count"));
                        String string3 = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("result"));
                        w0Var4.f4271d = Integer.parseInt(string2);
                        k(w0Var4, new JSONObject(string3));
                        k9.c.l(cursorQuery, null);
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            k9.c.l(cursorQuery, th2);
                            throw th3;
                        }
                    }
                } else {
                    Boxing.boxInt(Log.i((String) obj4, "query: empty for " + c1Var.f10464a));
                }
                return uh.a.O(w0Var4);
            default:
                if (!vVar.d()) {
                    return uh.a.O(new c9.v0("com.spotify.music/", this.f11733h));
                }
                String str2 = (String) obj2;
                Log.i((String) obj4, "queryImpl: secret=" + (str2 != null ? Boxing.boxInt(str2.length()) : null));
                if (str2 != null) {
                    f9.c2 c2Var = (f9.c2) obj3;
                    String str3 = this.f11733h;
                    String str4 = (String) vVar.f12014i.getValue();
                    int i14 = c2Var.f10481c;
                    gi.k.m(str3, "query");
                    gi.k.m(str4, "countryCode");
                    String str5 = c2Var.f10480b;
                    Log.d(str5, "start get access token");
                    try {
                        URLConnection uRLConnectionOpenConnection = new URL(c2Var.f10483e).openConnection();
                        httpURLConnection = uRLConnectionOpenConnection instanceof HttpURLConnection ? (HttpURLConnection) uRLConnectionOpenConnection : null;
                        if (httpURLConnection != null) {
                            try {
                                httpURLConnection.setDoOutput(true);
                                httpURLConnection.setRequestProperty("Authorization", c2Var.a(str2));
                                httpURLConnection.setRequestMethod(HttpMethods.POST);
                                httpURLConnection.setConnectTimeout(i14);
                                httpURLConnection.setReadTimeout(i14);
                                OutputStreamWriter outputStreamWriter = new OutputStreamWriter(httpURLConnection.getOutputStream());
                                try {
                                    outputStreamWriter.write("grant_type=client_credentials");
                                    outputStreamWriter.flush();
                                    k9.c.l(outputStreamWriter, null);
                                    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream()));
                                    try {
                                        string = new JSONObject(bufferedReader.readLine()).getString("access_token");
                                        gi.k.l(string, "jsonObject.getString(\"access_token\")");
                                        k9.c.l(bufferedReader, null);
                                        httpURLConnection.disconnect();
                                    } catch (Throwable th4) {
                                        try {
                                            throw th4;
                                        } catch (Throwable th5) {
                                            k9.c.l(bufferedReader, th4);
                                            throw th5;
                                        }
                                    }
                                } catch (Throwable th6) {
                                    try {
                                        throw th6;
                                    } catch (Throwable th7) {
                                        k9.c.l(outputStreamWriter, th6);
                                        throw th7;
                                    }
                                }
                            } catch (Exception e3) {
                                e = e3;
                                try {
                                    Log.e(str5, "can not get access token: " + e);
                                    if (httpURLConnection != null) {
                                        httpURLConnection.disconnect();
                                    }
                                    string = "";
                                } catch (Throwable th8) {
                                    th = th8;
                                    httpURLConnection3 = httpURLConnection;
                                    httpURLConnection = httpURLConnection3;
                                    if (httpURLConnection != null) {
                                        httpURLConnection.disconnect();
                                    }
                                    throw th;
                                }
                            } catch (Throwable th9) {
                                th = th9;
                                if (httpURLConnection != null) {
                                    httpURLConnection.disconnect();
                                }
                                throw th;
                            }
                        } else {
                            if (httpURLConnection != null) {
                                httpURLConnection.disconnect();
                            }
                            string = "";
                        }
                    } catch (Exception e10) {
                        e = e10;
                        httpURLConnection = null;
                    } catch (Throwable th10) {
                        th = th10;
                        httpURLConnection = httpURLConnection3;
                        if (httpURLConnection != null) {
                            httpURLConnection.disconnect();
                        }
                        throw th;
                    }
                    Log.d(str5, "get JSON from web api with token : ".concat(string));
                    try {
                        try {
                            URLConnection uRLConnectionOpenConnection2 = new URL(c2Var.f10484f + "/search?q=" + str3 + "&type=artist,playlist,album,track,show,episode&limit=3&market=" + str4).openConnection();
                            httpURLConnection2 = uRLConnectionOpenConnection2 instanceof HttpURLConnection ? (HttpURLConnection) uRLConnectionOpenConnection2 : null;
                            if (httpURLConnection2 != null) {
                                try {
                                    try {
                                        httpURLConnection2.setRequestProperty("Authorization", "Bearer ".concat(string));
                                        httpURLConnection2.setConnectTimeout(i14);
                                        httpURLConnection2.setReadTimeout(i14);
                                        if (httpURLConnection2.getResponseCode() == 200) {
                                            BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(httpURLConnection2.getInputStream()));
                                            try {
                                                StringBuilder sb2 = new StringBuilder();
                                                while (true) {
                                                    String line = bufferedReader2.readLine();
                                                    if (line != null) {
                                                        sb2.append(line);
                                                        sb2.append(ParserConstants.NEW_LINE);
                                                    } else {
                                                        JSONObject jSONObject4 = new JSONObject(sb2.toString());
                                                        try {
                                                            k9.c.l(bufferedReader2, null);
                                                            jSONObject3 = jSONObject4;
                                                        } catch (Exception e11) {
                                                            e = e11;
                                                            jSONObject2 = jSONObject4;
                                                            JSONObject jSONObject5 = jSONObject2;
                                                            httpURLConnection4 = httpURLConnection2;
                                                            jSONObject = jSONObject5;
                                                            Log.e(str5, "can not get JSON from web api: " + e);
                                                            if (httpURLConnection4 != null) {
                                                                httpURLConnection4.disconnect();
                                                            }
                                                            jSONObject3 = jSONObject;
                                                        }
                                                    }
                                                }
                                            } catch (Throwable th11) {
                                                try {
                                                    throw th11;
                                                } catch (Throwable th12) {
                                                    k9.c.l(bufferedReader2, th11);
                                                    throw th12;
                                                }
                                            }
                                        } else {
                                            Log.d(str5, "URL Connection Error code: " + httpURLConnection2.getResponseCode());
                                        }
                                    } catch (Throwable th13) {
                                        th = th13;
                                        if (httpURLConnection2 != null) {
                                            httpURLConnection2.disconnect();
                                        }
                                        throw th;
                                    }
                                } catch (Exception e12) {
                                    e = e12;
                                }
                            }
                            if (httpURLConnection2 != null) {
                                httpURLConnection2.disconnect();
                            }
                        } catch (Exception e13) {
                            e = e13;
                            jSONObject = null;
                        }
                        if (jSONObject3 != null) {
                            Resources resources = c2Var.f10479a.getResources();
                            gi.k.l(resources, "context.resources");
                            ArrayList arrayList3 = new ArrayList();
                            ArrayList arrayListE = new f9.v1(i11).e(jSONObject3, resources);
                            if (!arrayListE.isEmpty()) {
                                c9.d0 d0Var = new c9.d0();
                                String string4 = resources.getString(R.string.search_category_artists);
                                gi.k.l(string4, "resources.getString(R.st….search_category_artists)");
                                d0Var.f4204a = string4;
                                arrayList3.add(d0Var);
                                arrayList3.add(arrayListE.get(0));
                            }
                            ArrayList arrayListE2 = new f9.v1(3).e(jSONObject3, resources);
                            if (!arrayListE2.isEmpty()) {
                                c9.d0 d0Var2 = new c9.d0();
                                String string5 = resources.getString(R.string.search_category_playlists);
                                gi.k.l(string5, "resources.getString(R.st…earch_category_playlists)");
                                d0Var2.f4204a = string5;
                                arrayList3.add(d0Var2);
                                arrayList3.addAll(arrayListE2);
                            }
                            ArrayList arrayListE3 = new f9.v1(i10).e(jSONObject3, resources);
                            if (!arrayListE3.isEmpty()) {
                                c9.d0 d0Var3 = new c9.d0();
                                String string6 = resources.getString(R.string.search_category_albums);
                                gi.k.l(string6, "resources.getString(R.st…g.search_category_albums)");
                                d0Var3.f4204a = string6;
                                arrayList3.add(d0Var3);
                                arrayList3.addAll(arrayListE3);
                            }
                            ArrayList arrayListE4 = new f9.v1(5).e(jSONObject3, resources);
                            if (!arrayListE4.isEmpty()) {
                                c9.d0 d0Var4 = new c9.d0();
                                String string7 = resources.getString(R.string.search_category_songs);
                                gi.k.l(string7, "resources.getString(R.st…ng.search_category_songs)");
                                d0Var4.f4204a = string7;
                                arrayList3.add(d0Var4);
                                arrayList3.addAll(arrayListE4);
                            }
                            ArrayList arrayListE5 = new f9.v1(4).e(jSONObject3, resources);
                            if (!arrayListE5.isEmpty()) {
                                c9.d0 d0Var5 = new c9.d0();
                                String string8 = resources.getString(R.string.search_category_podcasts);
                                gi.k.l(string8, "resources.getString(R.st…search_category_podcasts)");
                                d0Var5.f4204a = string8;
                                arrayList3.add(d0Var5);
                                arrayList3.addAll(arrayListE5);
                            }
                            ArrayList arrayListE6 = new f9.v1(2).e(jSONObject3, resources);
                            obj = arrayList3;
                            if (!arrayListE6.isEmpty()) {
                                c9.d0 d0Var6 = new c9.d0();
                                String string9 = resources.getString(R.string.search_category_episodes);
                                gi.k.l(string9, "resources.getString(R.st…search_category_episodes)");
                                d0Var6.f4204a = string9;
                                arrayList3.add(d0Var6);
                                arrayList3.addAll(arrayListE6);
                                obj = arrayList3;
                            }
                        } else {
                            obj = nm.o.f18313e;
                        }
                        v0Var = new c9.w0("com.spotify.music/", str3);
                        String str6 = c2Var.f10485g;
                        v0Var.n(str6);
                        v0Var.f4272e.addAll(obj);
                        Intent intent2 = new Intent("android.intent.action.VIEW");
                        intent2.setData(Uri.parse("spotify:search:".concat(str3)));
                        v0Var.f4273f = str6;
                        intent2.setFlags(32);
                        intent2.addFlags(268468224);
                        intent2.putExtra("android.intent.extra.REFERRER", Uri.parse("android-app://" + c2Var.f10486h));
                        v0Var.f4278k = intent2;
                    } catch (Throwable th14) {
                        th = th14;
                        httpURLConnection2 = httpURLConnection4;
                    }
                    break;
                } else {
                    v0Var = new c9.v0("com.spotify.music/", this.f11733h);
                }
                return uh.a.O(v0Var);
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object j(Continuation continuation) {
        u2 u2Var;
        if (continuation instanceof u2) {
            u2Var = (u2) continuation;
            int i6 = u2Var.f12005i;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                u2Var.f12005i = i6 - Integer.MIN_VALUE;
            } else {
                u2Var = new u2(this, continuation);
            }
        } else {
            u2Var = new u2(this, continuation);
        }
        Object objC = u2Var.f12003e;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = u2Var.f12005i;
        if (i10 == 0) {
            uh.a.l0(objC);
            f9.y yVar = (f9.y) this.f12044m;
            u2Var.f12005i = 1;
            objC = yVar.c(u2Var);
            if (objC == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(objC);
        }
        Iterable iterable = (Iterable) objC;
        ArrayList arrayList = new ArrayList(cn.n.u0(iterable, 10));
        Iterator it = iterable.iterator();
        while (it.hasNext()) {
            arrayList.add(new c9.w((String) it.next()));
        }
        return arrayList;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x2(String str, ContentResolver contentResolver, f9.y yVar, f9.t0 t0Var) {
        super("PREDICT_KEYWORD", str);
        gi.k.m(yVar, "historyDataManager");
        gi.k.m(t0Var, "preferenceManager");
        this.f12043l = contentResolver;
        this.f12044m = yVar;
        this.f12045n = t0Var;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x2(String str, f9.c2 c2Var) {
        String str2;
        super("com.spotify.music/", str);
        gi.k.m(c2Var, "spotifySearchManager");
        this.f12043l = c2Var;
        try {
            byte[] bArrDecode = Base64.decode("NTY1MzBmZjU2N2ExNDg2NWEyNmUwNGU3MGUyM2M0OGU=", 2);
            gi.k.l(bArrDecode, "decode(\n                …NO_WRAP\n                )");
            str2 = new String(bArrDecode, dn.a.f9100a);
        } catch (UnsatisfiedLinkError unused) {
            str2 = null;
        }
        this.f12044m = str2;
        this.f12045n = "SearchEngineSpotify";
    }
}
