package g9;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.SemSystemProperties;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import com.google.api.client.http.HttpMethods;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.sec.android.app.launcher.R;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.SocketException;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.net.URLConnection;
import java.text.DecimalFormat;
import java.util.Arrays;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: classes.dex */
public final class n0 extends f0 {
    public final int A;
    public final int B;
    public final String C;
    public int D;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneySystemSource f11884k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f11885l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f11886m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f11887n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f11888o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f11889p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f11890q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f11891r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final String f11892s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final String f11893t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final String f11894u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final String f11895v;
    public final String w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f11896x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f11897y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final int f11898z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(String str, HoneySystemSource honeySystemSource) {
        super("com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity", str);
        gi.k.m(honeySystemSource, "honeySystemSource");
        this.f11884k = honeySystemSource;
        this.f11885l = "SearchEngineAppStoreSamsung";
        this.f11886m = "sKeyword";
        this.f11887n = 20;
        this.f11888o = "GT-I9300";
        this.f11889p = Build.MODEL;
        this.f11890q = "bestMatch";
        this.f11891r = "";
        this.f11892s = "";
        this.f11893t = "SFINDER";
        this.f11894u = "GALAXYAPPS";
        this.f11895v = "2302";
        this.w = String.valueOf(Build.VERSION.SDK_INT);
        this.f11896x = 135;
        this.f11897y = 1;
        this.f11898z = 40;
        this.A = 5000;
        this.B = 5000;
        this.C = "|";
    }

    public static Intent l(c9.k kVar, v vVar) {
        a aVar = vVar.f12009d;
        if (!(aVar != null ? aVar.f11638a : false)) {
            if (!kVar.f4226v) {
                Intent intent = new Intent();
                intent.setData(Uri.parse("samsungapps://ProductDetail/" + kVar.f4219o));
                intent.putExtra(SALoggingUtils.SA_SOURCE, "sfinder");
                a aVar2 = vVar.f12009d;
                if (aVar2 != null ? aVar2.f11638a : false) {
                    intent.addFlags(268435456);
                } else {
                    intent.putExtra("form", "popup");
                }
                intent.addFlags(32);
                intent.addFlags(67108896);
                return intent;
            }
            Intent launchIntentForPackage = vVar.f12006a.getPackageManager().getLaunchIntentForPackage(kVar.f4219o);
            if (launchIntentForPackage != null) {
                launchIntentForPackage.addFlags(268468224);
                return launchIntentForPackage;
            }
        }
        return null;
    }

    public static String m(v vVar, double d3, String str, boolean z2, boolean z3, boolean z9) {
        String str2;
        if (d3 == 0.0d) {
            String string = vVar.f12006a.getResources().getString(R.string.search_price_free);
            gi.k.l(string, "searchContext.context.re…string.search_price_free)");
            return string;
        }
        String strValueOf = String.valueOf((int) d3);
        String str3 = " ";
        if (z2) {
            try {
                strValueOf = new DecimalFormat("0.00").format(d3);
                gi.k.l(strValueOf, "{\n                    va…(price)\n                }");
            } catch (IllegalArgumentException unused) {
                strValueOf = " ";
            }
        }
        if (z3 && strValueOf.length() > 3) {
            try {
                DecimalFormat decimalFormat = new DecimalFormat("#,###");
                if (z2) {
                    decimalFormat = new DecimalFormat("#,##0.00");
                }
                strValueOf = decimalFormat.format(d3);
                gi.k.l(strValueOf, "format.format(price)");
            } catch (IllegalArgumentException unused2) {
            }
        }
        str3 = strValueOf;
        if (z9) {
            str2 = String.format("%s%s", Arrays.copyOf(new Object[]{str, str3}, 2));
            gi.k.l(str2, "format(format, *args)");
        } else {
            str2 = String.format("%s%s", Arrays.copyOf(new Object[]{str3, str}, 2));
            gi.k.l(str2, "format(format, *args)");
        }
        return str2;
    }

    public static boolean n(Context context, String str) {
        try {
            context.getPackageManager().getApplicationInfo(str, 128);
            return true;
        } catch (PackageManager.NameNotFoundException unused) {
            return false;
        }
    }

    @Override // g9.f0
    public final Object d(v vVar) {
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new m0(this, null), 3, null);
        return this.f11735j;
    }

    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        String str = this.f11732e;
        if (!vVar.d()) {
            return uh.a.O(new c9.w0("com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity", this.f11733h));
        }
        try {
            URL urlK = k(vVar, this.f11733h);
            return urlK != null ? uh.a.O(j(vVar, urlK)) : uh.a.O(new c9.v0(str, this.f11733h));
        } catch (Exception unused) {
            return uh.a.O(new c9.v0(str, this.f11733h));
        }
    }

    /* JADX WARN: Code duplicated, block: B:204:0x033d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:214:0x0330 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:26:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:58:0x01c9 A[Catch: all -> 0x01d1, IOException -> 0x034d, SocketTimeoutException -> 0x0350, SocketException -> 0x0353, XmlPullParserException -> 0x0356, TryCatch #12 {SocketException -> 0x0353, SocketTimeoutException -> 0x0350, IOException -> 0x034d, XmlPullParserException -> 0x0356, all -> 0x01d1, blocks: (B:18:0x009f, B:124:0x032a, B:27:0x00d3, B:29:0x00e2, B:39:0x0102, B:41:0x0118, B:51:0x0134, B:53:0x0146, B:56:0x015d, B:58:0x01c9, B:61:0x01d5, B:65:0x01e9, B:68:0x01f3, B:69:0x0200, B:71:0x0208, B:72:0x0213, B:75:0x021d, B:76:0x0229, B:79:0x0233, B:80:0x023c, B:83:0x0246, B:84:0x0252, B:87:0x025c, B:88:0x0268, B:91:0x0272, B:92:0x027b, B:95:0x0285, B:96:0x0291, B:99:0x029b, B:100:0x02a7, B:103:0x02b1, B:104:0x02bd, B:107:0x02c6, B:108:0x02d1, B:111:0x02da, B:112:0x02ec, B:115:0x02f5, B:116:0x0301, B:119:0x030a, B:120:0x0317, B:123:0x0320, B:125:0x0330), top: B:210:0x009f }] */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v11, types: [java.net.HttpURLConnection] */
    /* JADX WARN: Type inference failed for: r7v27 */
    /* JADX WARN: Type inference failed for: r7v5 */
    /* JADX WARN: Type inference failed for: r7v6 */
    public final c9.w0 j(v vVar, URL url) throws Throwable {
        Throwable th2;
        XmlPullParserException xmlPullParserException;
        HttpURLConnection httpURLConnection;
        IOException iOException;
        SocketTimeoutException socketTimeoutException;
        SocketException socketException;
        String str;
        String str2;
        String str3 = this.f11885l;
        c9.w0 w0Var = new c9.w0("com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity", b());
        int i6 = 0;
        byte[] bArrDecode = Base64.decode(ComponentConstants.SAMSUNG_APPS, 0);
        gi.k.l(bArrDecode, "decode(encoded, Base64.DEFAULT)");
        w0Var.n(new String(bArrDecode, dn.a.f9100a));
        Intent intent = new Intent();
        intent.setData(Uri.parse("samsungapps://SearchResult/"));
        intent.putExtra(this.f11886m, b());
        ?? r10 = 335544352;
        intent.setFlags(335544352);
        w0Var.p(intent);
        w0Var.o(b());
        InputStream inputStream = null;
        try {
            try {
                URLConnection uRLConnectionOpenConnection = url.openConnection();
                gi.k.k(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
                httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
                try {
                    httpURLConnection.setRequestMethod(HttpMethods.GET);
                    httpURLConnection.setRequestProperty("Content-Type", "text/xml");
                    httpURLConnection.setConnectTimeout(this.A);
                    httpURLConnection.setReadTimeout(this.B);
                    httpURLConnection.setUseCaches(false);
                    if (gi.k.d("52.18.34.211", url.getAuthority())) {
                        httpURLConnection.setRequestProperty("Host", "vas.samsungapps.com");
                    }
                    InputStream inputStream2 = httpURLConnection.getInputStream();
                    try {
                        XmlPullParserFactory xmlPullParserFactoryNewInstance = XmlPullParserFactory.newInstance();
                        gi.k.l(xmlPullParserFactoryNewInstance, "newInstance()");
                        XmlPullParser xmlPullParserNewPullParser = xmlPullParserFactoryNewInstance.newPullParser();
                        gi.k.l(xmlPullParserNewPullParser, "factory.newPullParser()");
                        xmlPullParserNewPullParser.setInput(inputStream2, null);
                        c9.k kVar = new c9.k();
                        String str4 = "";
                        int i10 = 0;
                        int i11 = 0;
                        for (int eventType = xmlPullParserNewPullParser.getEventType(); eventType != 1; eventType = xmlPullParserNewPullParser.next()) {
                            if (eventType == 2) {
                                String name = xmlPullParserNewPullParser.getName();
                                gi.k.l(name, "parser.name");
                                switch (name.hashCode()) {
                                    case -1491817446:
                                        if (name.equals("productName")) {
                                            String strNextText = xmlPullParserNewPullParser.nextText();
                                            gi.k.l(strNextText, "parser.nextText()");
                                            kVar.w(strNextText);
                                        }
                                        break;
                                    case -1419831681:
                                        if (name.equals("currencyUnitHasPenny")) {
                                            String strNextText2 = xmlPullParserNewPullParser.nextText();
                                            gi.k.l(strNextText2, "parser.nextText()");
                                            i10 = Integer.parseInt(strNextText2);
                                        }
                                        break;
                                    case -1181655806:
                                        if (name.equals("currencyUnitDivision")) {
                                            String strNextText3 = xmlPullParserNewPullParser.nextText();
                                            gi.k.l(strNextText3, "parser.nextText()");
                                            i11 = Integer.parseInt(strNextText3);
                                        }
                                        break;
                                    case -938102371:
                                        if (name.equals("rating")) {
                                            String strNextText4 = xmlPullParserNewPullParser.nextText();
                                            gi.k.l(strNextText4, "parser.nextText()");
                                            kVar.x(Float.parseFloat(strNextText4) / 2);
                                        }
                                        break;
                                    case -856631316:
                                        if (name.equals("IAPSupportYn")) {
                                            String strNextText5 = xmlPullParserNewPullParser.nextText();
                                            gi.k.l(strNextText5, "parser.nextText()");
                                            kVar.s(strNextText5);
                                        }
                                        break;
                                    case -146772856:
                                        if (name.equals("discountPrice")) {
                                            String strNextText6 = xmlPullParserNewPullParser.nextText();
                                            gi.k.l(strNextText6, "parser.nextText()");
                                            kVar.r(strNextText6);
                                        }
                                        break;
                                    case 93028092:
                                        if (name.equals(WidgetSearchProvider.APP_ID)) {
                                            String strNextText7 = xmlPullParserNewPullParser.nextText();
                                            gi.k.l(strNextText7, "parser.nextText()");
                                            kVar.p(strNextText7);
                                        }
                                        break;
                                    case 106934601:
                                        if (name.equals("price")) {
                                            String strNextText8 = xmlPullParserNewPullParser.nextText();
                                            gi.k.l(strNextText8, "parser.nextText()");
                                            kVar.u(strNextText8);
                                        }
                                        break;
                                    case 184837020:
                                        if (name.equals("realContentSize")) {
                                            gi.k.l(xmlPullParserNewPullParser.nextText(), "parser.nextText()");
                                        }
                                        break;
                                    case 316827306:
                                        if (name.equals("sellerName")) {
                                            String strNextText9 = xmlPullParserNewPullParser.nextText();
                                            gi.k.l(strNextText9, "parser.nextText()");
                                            kVar.y(strNextText9);
                                        }
                                        break;
                                    case 549150797:
                                        if (name.equals("discountFlag")) {
                                            String strNextText10 = xmlPullParserNewPullParser.nextText();
                                            gi.k.l(strNextText10, "parser.nextText()");
                                            kVar.q(strNextText10);
                                        }
                                        break;
                                    case 688591589:
                                        if (name.equals("versionCode")) {
                                            gi.k.l(xmlPullParserNewPullParser.nextText(), "parser.nextText()");
                                        }
                                        break;
                                    case 750257275:
                                        if (name.equals("productImgUrl")) {
                                            String strNextText11 = xmlPullParserNewPullParser.nextText();
                                            gi.k.l(strNextText11, "parser.nextText()");
                                            kVar.v(strNextText11);
                                        }
                                        break;
                                    case 1005309237:
                                        if (name.equals("currencyUnit")) {
                                            String strNextText12 = xmlPullParserNewPullParser.nextText();
                                            gi.k.l(strNextText12, "parser.nextText()");
                                            str4 = strNextText12;
                                        }
                                        break;
                                    case 1457138690:
                                        if (name.equals("currencyUnitPrecedes")) {
                                            String strNextText13 = xmlPullParserNewPullParser.nextText();
                                            gi.k.l(strNextText13, "parser.nextText()");
                                            i6 = Integer.parseInt(strNextText13);
                                        }
                                        break;
                                }
                            } else if (eventType == 3) {
                                String name2 = xmlPullParserNewPullParser.getName();
                                gi.k.l(name2, "parser.name");
                                if (gi.k.d(name2, "content")) {
                                    boolean z2 = true;
                                    String strM = m(vVar, Double.parseDouble(kVar.o()), str4, i10 == 1, i11 == 1, i6 == 1);
                                    if (gi.k.d("Y", kVar.m())) {
                                        double d3 = Double.parseDouble(kVar.n());
                                        boolean z3 = i10 == 1;
                                        boolean z9 = i11 == 1;
                                        if (i6 != 1) {
                                            z2 = false;
                                        }
                                        boolean z10 = z2;
                                        str = strM;
                                        String strM2 = m(vVar, d3, str4, z3, z9, z10);
                                        if (!TextUtils.isEmpty(strM2)) {
                                            str2 = str + this.C + strM2;
                                        }
                                        gi.k.m(str2, "<set-?>");
                                        kVar.f4222r = str2;
                                        Intent intent2 = new Intent();
                                        intent2.setData(Uri.parse("samsungapps://ProductDetail/" + kVar.l()));
                                        intent2.putExtra(SALoggingUtils.SA_SOURCE, "sfinder");
                                        intent2.addFlags(32);
                                        intent2.addFlags(335544352);
                                        kVar.j(intent2);
                                        kVar.t(n(vVar.b(), kVar.l()));
                                        kVar.k().a(l(kVar, vVar));
                                        w0Var.b().add(kVar);
                                        if (w0Var.b().size() < this.f11887n) {
                                            w0Var.i(w0Var.b().size());
                                            if (inputStream2 != null) {
                                                try {
                                                    inputStream2.close();
                                                } catch (IOException e3) {
                                                    android.support.v4.media.e.y("IOException: ", e3.getMessage(), str3);
                                                }
                                            }
                                            httpURLConnection.disconnect();
                                            return w0Var;
                                        }
                                        kVar = new c9.k();
                                    } else {
                                        str = strM;
                                    }
                                    str2 = str;
                                    gi.k.m(str2, "<set-?>");
                                    kVar.f4222r = str2;
                                    Intent intent3 = new Intent();
                                    intent3.setData(Uri.parse("samsungapps://ProductDetail/" + kVar.l()));
                                    intent3.putExtra(SALoggingUtils.SA_SOURCE, "sfinder");
                                    intent3.addFlags(32);
                                    intent3.addFlags(335544352);
                                    kVar.j(intent3);
                                    kVar.t(n(vVar.b(), kVar.l()));
                                    kVar.k().a(l(kVar, vVar));
                                    w0Var.b().add(kVar);
                                    if (w0Var.b().size() < this.f11887n) {
                                        w0Var.i(w0Var.b().size());
                                        if (inputStream2 != null) {
                                            inputStream2.close();
                                        }
                                        httpURLConnection.disconnect();
                                        return w0Var;
                                    }
                                    kVar = new c9.k();
                                }
                            }
                        }
                        w0Var.i(w0Var.b().size());
                        if (inputStream2 != null) {
                            inputStream2.close();
                        }
                    } catch (SocketException e10) {
                        socketException = e10;
                        inputStream = inputStream2;
                        httpURLConnection = httpURLConnection;
                        Log.i(str3, "network is unavailable");
                        Log.i(str3, socketException.getStackTrace()[0].toString());
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (IOException e11) {
                                android.support.v4.media.e.y("IOException: ", e11.getMessage(), str3);
                            }
                        }
                        if (httpURLConnection != null) {
                        }
                        return w0Var;
                    } catch (SocketTimeoutException e12) {
                        socketTimeoutException = e12;
                        inputStream = inputStream2;
                        httpURLConnection = httpURLConnection;
                        Log.i(str3, "network is too late");
                        Log.i(str3, socketTimeoutException.getStackTrace()[0].toString());
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (IOException e13) {
                                android.support.v4.media.e.y("IOException: ", e13.getMessage(), str3);
                            }
                        }
                        if (httpURLConnection != null) {
                        }
                        return w0Var;
                    } catch (IOException e14) {
                        iOException = e14;
                        inputStream = inputStream2;
                        httpURLConnection = httpURLConnection;
                        Log.i(str3, "network error");
                        Log.i(str3, iOException.getStackTrace()[0].toString());
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (IOException e15) {
                                android.support.v4.media.e.y("IOException: ", e15.getMessage(), str3);
                            }
                        }
                        if (httpURLConnection != null) {
                        }
                        return w0Var;
                    } catch (XmlPullParserException e16) {
                        xmlPullParserException = e16;
                        inputStream = inputStream2;
                        httpURLConnection = httpURLConnection;
                        Log.i(str3, "xml parsing error");
                        Log.i(str3, xmlPullParserException.getStackTrace()[0].toString());
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (IOException e17) {
                                android.support.v4.media.e.y("IOException: ", e17.getMessage(), str3);
                            }
                        }
                        if (httpURLConnection != null) {
                        }
                        return w0Var;
                    } catch (Throwable th3) {
                        th2 = th3;
                        inputStream = inputStream2;
                        r10 = httpURLConnection;
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (IOException e18) {
                                android.support.v4.media.e.y("IOException: ", e18.getMessage(), str3);
                            }
                        }
                        if (r10 == 0) {
                            throw th2;
                        }
                        r10.disconnect();
                        throw th2;
                    }
                } catch (SocketException e19) {
                    socketException = e19;
                    httpURLConnection = httpURLConnection;
                } catch (SocketTimeoutException e20) {
                    socketTimeoutException = e20;
                    httpURLConnection = httpURLConnection;
                } catch (IOException e21) {
                    iOException = e21;
                    httpURLConnection = httpURLConnection;
                } catch (XmlPullParserException e22) {
                    xmlPullParserException = e22;
                    httpURLConnection = httpURLConnection;
                }
            } catch (Throwable th4) {
                th2 = th4;
            }
        } catch (SocketException e23) {
            socketException = e23;
            httpURLConnection = null;
        } catch (SocketTimeoutException e24) {
            socketTimeoutException = e24;
            httpURLConnection = null;
        } catch (IOException e25) {
            iOException = e25;
            httpURLConnection = null;
        } catch (XmlPullParserException e26) {
            xmlPullParserException = e26;
            httpURLConnection = null;
        } catch (Throwable th5) {
            th2 = th5;
            r10 = 0;
        }
        httpURLConnection.disconnect();
        return w0Var;
    }

    public final URL k(v vVar, String str) {
        if (!TextUtils.isEmpty(str)) {
            String strEncode = Uri.encode(str);
            boolean zF = new f9.g2().f();
            new f9.g2();
            String strA = f9.g2.a();
            String strC = new f9.g2().c(vVar.b());
            String strValueOf = String.valueOf(System.currentTimeMillis() - SystemClock.elapsedRealtime());
            new f9.g2();
            String strD = f9.g2.d(vVar.b(), this.f11891r);
            new f9.g2();
            String strE = f9.g2.e(vVar.b(), this.f11892s);
            new f9.g2();
            String strB = f9.g2.b();
            int i6 = SemSystemProperties.getInt("ro.build.version.oneui", 0);
            StringBuilder sbQ = com.honeyspace.ui.common.parser.a.q(com.honeyspace.ui.common.parser.a.k(zF ? "http://52.18.34.211/mercury/myApps/display/searchAppList.as?" : "http://vas.samsungapps.com/myApps/display/searchAppList.as?", "keyword=", strEncode), "&imgWidth=");
            sbQ.append(this.f11896x);
            StringBuilder sbQ2 = com.honeyspace.ui.common.parser.a.q(sbQ.toString(), "&alignOrder=");
            sbQ2.append(this.f11890q);
            StringBuilder sbQ3 = com.honeyspace.ui.common.parser.a.q(com.honeyspace.ui.common.parser.a.k(sbQ2.toString(), "&deviceId=", zF ? this.f11888o : this.f11889p), "&startNum=");
            sbQ3.append(this.f11897y);
            StringBuilder sbQ4 = com.honeyspace.ui.common.parser.a.q(sbQ3.toString(), "&endNum=");
            sbQ4.append(this.f11898z);
            StringBuilder sbQ5 = com.honeyspace.ui.common.parser.a.q(com.honeyspace.ui.common.parser.a.k(com.honeyspace.ui.common.parser.a.k(com.honeyspace.ui.common.parser.a.k(sbQ4.toString(), "&mcc=", strD), "&mnc=", strE), "&csc=", strB), "&osVersion=");
            sbQ5.append(this.w);
            StringBuilder sbQ6 = com.honeyspace.ui.common.parser.a.q(sbQ5.toString(), "&srcType=");
            sbQ6.append(this.f11893t);
            StringBuilder sbQ7 = com.honeyspace.ui.common.parser.a.q(sbQ6.toString(), "&clientType=");
            sbQ7.append(this.f11894u);
            StringBuilder sbQ8 = com.honeyspace.ui.common.parser.a.q(sbQ7.toString(), "&sdlVersion=");
            sbQ8.append(this.f11895v);
            try {
                return new URL(com.honeyspace.ui.common.parser.a.j(com.honeyspace.ui.common.parser.a.k(com.honeyspace.ui.common.parser.a.k(com.honeyspace.ui.common.parser.a.k(sbQ8.toString(), "&abiType=", strA), "&extuk=", strC), "&systemId=", strValueOf), "&callerId=com.samsung.android.app.galaxyfinder") + "&oneUiVersion=" + i6);
            } catch (Exception e3) {
                Log.i(this.f11885l, "Fail to get update result: " + e3);
            }
        }
        return null;
    }
}
