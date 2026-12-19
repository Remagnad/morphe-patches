package g9;

import android.content.ContentResolver;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.SemSystemProperties;
import android.text.TextUtils;
import android.util.Log;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.constants.ParserConstants;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;

/* JADX INFO: loaded from: classes.dex */
public final class i3 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ContentResolver f11785k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f11786l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Uri f11787m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f11788n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f11789o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f11790p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f11791q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i3(f9.t0 t0Var, ContentResolver contentResolver, String str) {
        super("WEB_SEARCH_SUGGESTION", str);
        gi.k.m(t0Var, "preferenceManager");
        this.f11785k = contentResolver;
        this.f11786l = "SearchEngineWebSuggestionKeyword";
        this.f11787m = Uri.parse("content://com.google.settings/partner");
        this.f11788n = FlagManager.EXTRA_NAME;
        this.f11789o = "value";
        this.f11790p = "search_client_id";
        this.f11791q = 9000;
    }

    /* JADX WARN: Code duplicated, block: B:103:0x02af  */
    /* JADX WARN: Code duplicated, block: B:116:0x020e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:130:0x0170 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:138:0x0269 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:38:0x00de  */
    /* JADX WARN: Code duplicated, block: B:41:0x010e  */
    /* JADX WARN: Code duplicated, block: B:43:0x0131  */
    /* JADX WARN: Code duplicated, block: B:46:0x0138  */
    /* JADX WARN: Code duplicated, block: B:51:0x0167  */
    /* JADX WARN: Code duplicated, block: B:57:0x01cd  */
    /* JADX WARN: Code duplicated, block: B:60:0x01e8 A[Catch: Exception -> 0x023f, TRY_LEAVE, TryCatch #10 {Exception -> 0x023f, blocks: (B:58:0x01e4, B:60:0x01e8), top: B:120:0x01e4 }] */
    /* JADX WARN: Code duplicated, block: B:65:0x0214 A[Catch: all -> 0x022c, TRY_LEAVE, TryCatch #8 {all -> 0x022c, blocks: (B:63:0x020e, B:65:0x0214), top: B:116:0x020e }] */
    /* JADX WARN: Code duplicated, block: B:68:0x0224 A[Catch: Exception -> 0x022a, TRY_LEAVE, TryCatch #2 {Exception -> 0x022a, blocks: (B:67:0x021f, B:68:0x0224), top: B:106:0x021f }] */
    /* JADX WARN: Code duplicated, block: B:82:0x023a  */
    /* JADX WARN: Code duplicated, block: B:87:0x0249 A[PHI: r8
      0x0249: PHI (r8v5 java.net.HttpURLConnection) = 
      (r8v6 java.net.HttpURLConnection)
      (r8v4 java.net.HttpURLConnection)
      (r8v13 java.net.HttpURLConnection)
      (r8v15 java.net.HttpURLConnection)
     binds: [B:86:0x0240, B:59:0x01e6, B:69:0x0228, B:82:0x023a] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:89:0x0255 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:90:0x0257  */
    /* JADX WARN: Code duplicated, block: B:91:0x025a  */
    /* JADX WARN: Code duplicated, block: B:93:0x0261  */
    /* JADX WARN: Code duplicated, block: B:95:0x0264  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) throws Throwable {
        String string;
        HttpURLConnection httpURLConnection;
        boolean zE;
        Uri.Builder builderBuildUpon;
        String str;
        String strJ;
        String str2;
        ContentResolver contentResolver;
        Cursor cursorQuery;
        HttpURLConnection httpURLConnection2;
        ArrayList arrayList;
        Iterator it;
        String strL0;
        StringBuffer stringBuffer;
        int i6;
        c9.w0 w0Var = new c9.w0("WEB_SEARCH_SUGGESTION", this.f11733h);
        String str3 = w0Var.f4269b;
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(new c9.w(str3));
        int i10 = this.f11791q;
        String str4 = this.f11786l;
        Log.i(str4, "get JSON from web api");
        HttpURLConnection httpURLConnection3 = null;
        try {
            URLConnection uRLConnectionOpenConnection = new URL("https://www.google.com/complete/search?client=samsung-mobile&tpsf=smec&xssi=t&q=" + str3 + "&oit=1&%20pgcl=4&gs_rn=42&psi=CE1OVKa23nLSt-T4&sugkey=dummytoken").openConnection();
            gi.k.k(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
            try {
                try {
                    httpURLConnection.setConnectTimeout(i10);
                    httpURLConnection.setReadTimeout(i10);
                    if (httpURLConnection.getResponseCode() == 200) {
                        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream(), "ISO-8859-1"));
                        try {
                            StringBuilder sb2 = new StringBuilder();
                            while (true) {
                                String line = bufferedReader.readLine();
                                if (line == null) {
                                    break;
                                }
                                sb2.append(line);
                                sb2.append(ParserConstants.NEW_LINE);
                            }
                            string = sb2.toString();
                            try {
                                k9.c.l(bufferedReader, null);
                            } catch (Exception e3) {
                                e = e3;
                                try {
                                    Log.i(str4, "can not get JSON from web api: " + e);
                                    if (httpURLConnection != null) {
                                    }
                                    Log.d(str4, "result = " + ((Object) string));
                                    if (string != null) {
                                        List listD0 = dn.n.D0((CharSequence) dn.n.D0(string, new String[]{"["}).get(2), new String[]{","});
                                        arrayList = new ArrayList(cn.n.u0(listD0, 10));
                                        it = listD0.iterator();
                                        while (it.hasNext()) {
                                            strL0 = dn.n.L0(dn.n.L0((String) it.next(), ']'), '\"');
                                            stringBuffer = new StringBuffer();
                                            if (strL0 != null) {
                                                i6 = 0;
                                                while (i6 < strL0.length()) {
                                                    if ('\\' == strL0.charAt(i6)) {
                                                        stringBuffer.append(strL0.charAt(i6));
                                                    } else {
                                                        stringBuffer.append(strL0.charAt(i6));
                                                    }
                                                    i6++;
                                                }
                                            }
                                            String string2 = stringBuffer.toString();
                                            gi.k.l(string2, "sb.toString()");
                                            c9.w wVar = new c9.w(string2);
                                            Log.i(str4, "create content : " + wVar + ",  size : " + arrayList2.size());
                                            arrayList.add(Boolean.valueOf(arrayList2.add(wVar)));
                                        }
                                    }
                                    List<c9.w> listH0 = cn.m.H0(cn.m.G0(cn.m.x0(cn.m.z0(nm.m.C0(nm.m.W0(arrayList2)), j8.j0.w), j8.j0.f15026x), 5));
                                    for (c9.w wVar2 : listH0) {
                                        String str5 = wVar2.f4267m;
                                        zE = vVar.e();
                                        builderBuildUpon = Uri.parse("https://www.google.com/search?").buildUpon();
                                        try {
                                            contentResolver = this.f11785k;
                                            if (contentResolver != null) {
                                                try {
                                                    cursorQuery = contentResolver.query(this.f11787m, null, this.f11788n + " = ? ", new String[]{this.f11790p}, null);
                                                    if (cursorQuery == null) {
                                                        try {
                                                            if (cursorQuery.moveToFirst()) {
                                                                String string3 = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(this.f11789o));
                                                                httpURLConnection2 = null;
                                                                try {
                                                                    k9.c.l(cursorQuery, null);
                                                                    httpURLConnection3 = null;
                                                                    strJ = string3;
                                                                } catch (Exception e10) {
                                                                    e = e10;
                                                                    httpURLConnection3 = httpURLConnection2;
                                                                    android.support.v4.media.e.y("getClientIdForGoogle: error ", e.getMessage(), str4);
                                                                    str = SemSystemProperties.get("ro.com.google.clientidbase.ms");
                                                                    if (TextUtils.isEmpty(str)) {
                                                                        strJ = httpURLConnection3;
                                                                    } else {
                                                                        if (zE) {
                                                                            str2 = "tablet-";
                                                                        } else {
                                                                            str2 = "ms-";
                                                                        }
                                                                        strJ = com.honeyspace.ui.common.parser.a.j(str2, str);
                                                                    }
                                                                }
                                                            } else {
                                                                k9.c.l(cursorQuery, null);
                                                                httpURLConnection3 = null;
                                                            }
                                                        } catch (Throwable th2) {
                                                            try {
                                                                throw th2;
                                                            } catch (Throwable th3) {
                                                                try {
                                                                    k9.c.l(cursorQuery, th2);
                                                                    throw th3;
                                                                } catch (Exception e11) {
                                                                    e = e11;
                                                                    httpURLConnection2 = null;
                                                                    httpURLConnection3 = httpURLConnection2;
                                                                    android.support.v4.media.e.y("getClientIdForGoogle: error ", e.getMessage(), str4);
                                                                    str = SemSystemProperties.get("ro.com.google.clientidbase.ms");
                                                                    if (TextUtils.isEmpty(str)) {
                                                                        if (zE) {
                                                                            str2 = "tablet-";
                                                                        } else {
                                                                            str2 = "ms-";
                                                                        }
                                                                        strJ = com.honeyspace.ui.common.parser.a.j(str2, str);
                                                                    } else {
                                                                        strJ = httpURLConnection3;
                                                                    }
                                                                    if (strJ != 0) {
                                                                        builderBuildUpon.appendQueryParameter("client", strJ);
                                                                    }
                                                                    builderBuildUpon.appendQueryParameter("q", str5);
                                                                    Uri uriBuild = builderBuildUpon.build();
                                                                    gi.k.l(uriBuild, "parse(\"https://www.googl…eyword)\n        }.build()");
                                                                    Intent intent = new Intent("android.intent.action.VIEW");
                                                                    intent.setData(uriBuild);
                                                                    intent.addFlags(270598144);
                                                                    wVar2.j(intent);
                                                                }
                                                            }
                                                        }
                                                    } else {
                                                        httpURLConnection3 = null;
                                                    }
                                                } catch (Exception e12) {
                                                    e = e12;
                                                    httpURLConnection3 = null;
                                                }
                                                str = SemSystemProperties.get("ro.com.google.clientidbase.ms");
                                                if (TextUtils.isEmpty(str)) {
                                                    if (zE) {
                                                        str2 = "tablet-";
                                                    } else {
                                                        str2 = "ms-";
                                                    }
                                                    strJ = com.honeyspace.ui.common.parser.a.j(str2, str);
                                                } else {
                                                    strJ = httpURLConnection3;
                                                }
                                            } else {
                                                str = SemSystemProperties.get("ro.com.google.clientidbase.ms");
                                                if (TextUtils.isEmpty(str)) {
                                                    if (zE) {
                                                        str2 = "tablet-";
                                                    } else {
                                                        str2 = "ms-";
                                                    }
                                                    strJ = com.honeyspace.ui.common.parser.a.j(str2, str);
                                                } else {
                                                    strJ = httpURLConnection3;
                                                }
                                            }
                                        } catch (Exception e13) {
                                            e = e13;
                                        }
                                        if (strJ != 0) {
                                            builderBuildUpon.appendQueryParameter("client", strJ);
                                        }
                                        builderBuildUpon.appendQueryParameter("q", str5);
                                        Uri uriBuild2 = builderBuildUpon.build();
                                        gi.k.l(uriBuild2, "parse(\"https://www.googl…eyword)\n        }.build()");
                                        Intent intent2 = new Intent("android.intent.action.VIEW");
                                        intent2.setData(uriBuild2);
                                        intent2.addFlags(270598144);
                                        wVar2.j(intent2);
                                    }
                                    w0Var.f4272e.addAll(listH0);
                                    Log.i(str4, "queryImpl, " + listH0.size());
                                    return uh.a.O(w0Var);
                                } catch (Throwable th4) {
                                    th = th4;
                                    httpURLConnection3 = httpURLConnection;
                                    httpURLConnection = httpURLConnection3;
                                    if (httpURLConnection != null) {
                                        httpURLConnection.disconnect();
                                    }
                                    throw th;
                                }
                            }
                        } catch (Throwable th5) {
                            try {
                                throw th5;
                            } catch (Throwable th6) {
                                k9.c.l(bufferedReader, th5);
                                throw th6;
                            }
                        }
                    } else {
                        Log.i(str4, "URL Connection Error code: " + httpURLConnection.getResponseCode());
                        string = null;
                    }
                } catch (Throwable th7) {
                    th = th7;
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    throw th;
                }
            } catch (Exception e14) {
                e = e14;
                string = null;
            }
        } catch (Exception e15) {
            e = e15;
            string = null;
            httpURLConnection = null;
        } catch (Throwable th8) {
            th = th8;
            httpURLConnection = httpURLConnection3;
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
            throw th;
        }
        httpURLConnection.disconnect();
        Log.d(str4, "result = " + ((Object) string));
        if (string != null) {
            List listD1 = dn.n.D0((CharSequence) dn.n.D0(string, new String[]{"["}).get(2), new String[]{","});
            arrayList = new ArrayList(cn.n.u0(listD1, 10));
            it = listD1.iterator();
            while (it.hasNext()) {
                strL0 = dn.n.L0(dn.n.L0((String) it.next(), ']'), '\"');
                stringBuffer = new StringBuffer();
                if (strL0 != null) {
                    i6 = 0;
                    while (i6 < strL0.length()) {
                        if ('\\' == strL0.charAt(i6) || 'u' != strL0.charAt(i6 + 1)) {
                            stringBuffer.append(strL0.charAt(i6));
                        } else {
                            String strSubstring = strL0.substring(i6 + 2, i6 + 6);
                            gi.k.l(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
                            tm.a.i(16);
                            stringBuffer.append((char) Integer.parseInt(strSubstring, 16));
                            i6 += 5;
                        }
                        i6++;
                    }
                }
                String string4 = stringBuffer.toString();
                gi.k.l(string4, "sb.toString()");
                c9.w wVar3 = new c9.w(string4);
                Log.i(str4, "create content : " + wVar3 + ",  size : " + arrayList2.size());
                arrayList.add(Boolean.valueOf(arrayList2.add(wVar3)));
            }
        }
        List<c9.w> listH1 = cn.m.H0(cn.m.G0(cn.m.x0(cn.m.z0(nm.m.C0(nm.m.W0(arrayList2)), j8.j0.w), j8.j0.f15026x), 5));
        while (r5.hasNext()) {
            String str6 = wVar2.f4267m;
            zE = vVar.e();
            builderBuildUpon = Uri.parse("https://www.google.com/search?").buildUpon();
            contentResolver = this.f11785k;
            if (contentResolver != null) {
                cursorQuery = contentResolver.query(this.f11787m, null, this.f11788n + " = ? ", new String[]{this.f11790p}, null);
                if (cursorQuery == null) {
                    httpURLConnection3 = null;
                } else if (cursorQuery.moveToFirst()) {
                    String string5 = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(this.f11789o));
                    httpURLConnection2 = null;
                    k9.c.l(cursorQuery, null);
                    httpURLConnection3 = null;
                    strJ = string5;
                } else {
                    k9.c.l(cursorQuery, null);
                    httpURLConnection3 = null;
                }
                str = SemSystemProperties.get("ro.com.google.clientidbase.ms");
                if (TextUtils.isEmpty(str)) {
                    if (zE) {
                        str2 = "tablet-";
                    } else {
                        str2 = "ms-";
                    }
                    strJ = com.honeyspace.ui.common.parser.a.j(str2, str);
                } else {
                    strJ = httpURLConnection3;
                }
            } else {
                str = SemSystemProperties.get("ro.com.google.clientidbase.ms");
                if (TextUtils.isEmpty(str)) {
                    if (zE) {
                        str2 = "tablet-";
                    } else {
                        str2 = "ms-";
                    }
                    strJ = com.honeyspace.ui.common.parser.a.j(str2, str);
                } else {
                    strJ = httpURLConnection3;
                }
            }
            if (strJ != 0) {
                builderBuildUpon.appendQueryParameter("client", strJ);
            }
            builderBuildUpon.appendQueryParameter("q", str6);
            Uri uriBuild3 = builderBuildUpon.build();
            gi.k.l(uriBuild3, "parse(\"https://www.googl…eyword)\n        }.build()");
            Intent intent3 = new Intent("android.intent.action.VIEW");
            intent3.setData(uriBuild3);
            intent3.addFlags(270598144);
            wVar2.j(intent3);
        }
        w0Var.f4272e.addAll(listH1);
        Log.i(str4, "queryImpl, " + listH1.size());
        return uh.a.O(w0Var);
    }
}
