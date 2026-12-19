package tk;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import android.widget.Toast;
import com.google.api.client.http.HttpMethods;
import com.honeyspace.common.stub.ExtukManager;
import com.honeyspace.common.stub.SamsungAccountManager;
import com.honeyspace.common.stub.StubUtils;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.sec.android.app.launcher.R;
import ie.c0;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.SocketException;
import java.net.URL;
import java.net.UnknownHostException;
import java.text.DecimalFormat;
import java.util.ArrayList;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: classes2.dex */
public final class h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final boolean f23307e = hi.a.P0();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f23308f = Build.MODEL;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final String f23309g = String.valueOf(Build.VERSION.SDK_INT);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f23310a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Toast f23311b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final SamsungAccountManager f23312c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ExtukManager f23313d;

    public h(Context context) {
        this.f23310a = context;
        SamsungAccountManager samsungAccountManager = new SamsungAccountManager();
        this.f23312c = samsungAccountManager;
        samsungAccountManager.setListener(new e(this, context, 0));
        ExtukManager extukManager = new ExtukManager();
        this.f23313d = extukManager;
        extukManager.setListener(new e(this, context, 1));
    }

    public final ArrayList a(String str) {
        URL url;
        g gVarB;
        String str2;
        String strK;
        String string = str != null ? str.toString() : "";
        if (TextUtils.isEmpty(string)) {
            url = null;
        } else {
            String strEncode = Uri.encode(string);
            Context context = this.f23310a;
            String mcc = StubUtils.getMCC(context);
            StringBuilder sbQ = com.honeyspace.ui.common.parser.a.q(com.honeyspace.ui.common.parser.a.j(com.honeyspace.ui.common.parser.a.j(com.honeyspace.ui.common.parser.a.k(StubUtils.isPDEnabled() ? "https://52.18.34.211/mercury/myApps/display/searchAppList.as?" : "https://vas.samsungapps.com/myApps/display/searchAppList.as?", "keyword=", strEncode), "&imgWidth=160"), "&alignOrder=bestMatch"), "&deviceId=");
            sbQ.append(f23308f);
            StringBuilder sbQ2 = com.honeyspace.ui.common.parser.a.q(com.honeyspace.ui.common.parser.a.k(com.honeyspace.ui.common.parser.a.j(com.honeyspace.ui.common.parser.a.j(sbQ.toString(), "&startNum=1"), "&endNum=40"), "&mcc=", mcc), "&mnc=");
            sbQ2.append(StubUtils.getMNC(context));
            StringBuilder sbQ3 = com.honeyspace.ui.common.parser.a.q(sbQ2.toString(), "&csc=");
            sbQ3.append(StubUtils.getCSC());
            StringBuilder sbQ4 = com.honeyspace.ui.common.parser.a.q(sbQ3.toString(), "&cc=");
            SamsungAccountManager samsungAccountManager = this.f23312c;
            sbQ4.append(samsungAccountManager == null ? "" : samsungAccountManager.getCountryCode());
            StringBuilder sbQ5 = com.honeyspace.ui.common.parser.a.q(sbQ4.toString(), "&extuk=");
            ExtukManager extukManager = this.f23313d;
            sbQ5.append(extukManager != null ? extukManager.getExtuk() : "");
            StringBuilder sbQ6 = com.honeyspace.ui.common.parser.a.q(sbQ5.toString(), "&abiType=");
            sbQ6.append(StubUtils.getAbiType());
            StringBuilder sbQ7 = com.honeyspace.ui.common.parser.a.q(sbQ6.toString(), "&osVersion=");
            sbQ7.append(f23309g);
            String strJ = com.honeyspace.ui.common.parser.a.j(com.honeyspace.ui.common.parser.a.j(com.honeyspace.ui.common.parser.a.j(com.honeyspace.ui.common.parser.a.j(com.honeyspace.ui.common.parser.a.j(sbQ7.toString(), "&srcType=EDGE"), "&clientType=GALAXYAPPS"), "&sdlVersion=2302"), "&contentCategoryID=0000004299"), "&callerId=com.samsung.android.app.cocktailbarservice");
            try {
                Log.i("Edge.SearchEngineGalaxyApps", "prepare URL : " + strJ);
                url = new URL(strJ);
            } catch (Exception e3) {
                Log.i("Edge.SearchEngineGalaxyApps", "Fail to get update result: " + e3);
                url = null;
            }
        }
        ArrayList arrayList = new ArrayList();
        if (url != null && (gVarB = b(url)) != null) {
            arrayList = new ArrayList();
            ArrayList<f> arrayList2 = gVarB.f23306k;
            if (arrayList2 != null) {
                Log.i("Edge.SearchEngineGalaxyApps", "actual content size : " + arrayList2.size());
                for (f fVar : arrayList2) {
                    String str3 = fVar.f23287d;
                    if (!TextUtils.isEmpty(str3)) {
                        d dVar = new d(fVar.f23285b, fVar.f23286c, fVar.f23291h);
                        dVar.f23278d = str3;
                        "Y".equals(fVar.f23295l);
                        String strC = c(Double.valueOf(fVar.f23292i).doubleValue(), gVarB.f23299d, gVarB.f23301f == 1, gVarB.f23303h == 1, gVarB.f23300e == 1);
                        if ("Y".equals(fVar.f23293j)) {
                            str2 = strC;
                            String strC2 = c(Double.valueOf(fVar.f23294k).doubleValue(), gVarB.f23299d, gVarB.f23301f == 1, gVarB.f23303h == 1, gVarB.f23300e == 1);
                            if (!TextUtils.isEmpty(strC2)) {
                                strK = com.honeyspace.ui.common.parser.a.k(str2, "|", strC2);
                            }
                            dVar.f23279e = strK;
                            Intent intent = new Intent();
                            intent.setData(Uri.parse("samsungapps://ProductDetail/" + fVar.f23287d));
                            intent.addFlags(335544352);
                            dVar.f23280f = intent;
                            arrayList.add(dVar);
                        } else {
                            str2 = strC;
                        }
                        strK = str2;
                        dVar.f23279e = strK;
                        Intent intent2 = new Intent();
                        intent2.setData(Uri.parse("samsungapps://ProductDetail/" + fVar.f23287d));
                        intent2.addFlags(335544352);
                        dVar.f23280f = intent2;
                        arrayList.add(dVar);
                    }
                }
            }
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:210:0x057e  */
    /* JADX WARN: Code duplicated, block: B:214:0x0573 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:279:? A[SYNTHETIC] */
    public final g b(URL url) throws Throwable {
        Throwable th2;
        HttpURLConnection httpURLConnection;
        XmlPullParserException xmlPullParserException;
        InputStream inputStream;
        IOException iOException;
        UnknownHostException unknownHostException;
        SocketException socketException;
        Context context = this.f23310a;
        InputStream inputStream2 = null;
        try {
            try {
                httpURLConnection = (HttpURLConnection) url.openConnection();
                try {
                    httpURLConnection.setRequestMethod(HttpMethods.GET);
                    httpURLConnection.setRequestProperty("Content-Type", "text/xml");
                    httpURLConnection.setConnectTimeout(5000);
                    httpURLConnection.setReadTimeout(5000);
                    httpURLConnection.setUseCaches(false);
                    httpURLConnection.setDoOutput(true);
                    if ("52.18.34.211".equals(url.getAuthority())) {
                        httpURLConnection.setRequestProperty("Host", "vas.samsungapps.com");
                    }
                    inputStream = httpURLConnection.getInputStream();
                    try {
                        XmlPullParser xmlPullParserNewPullParser = XmlPullParserFactory.newInstance().newPullParser();
                        xmlPullParserNewPullParser.setInput(inputStream, null);
                        int eventType = xmlPullParserNewPullParser.getEventType();
                        g gVar = new g();
                        ArrayList arrayList = gVar.f23306k;
                        f fVar = null;
                        for (int i6 = 1; eventType != i6; i6 = 1) {
                            if (eventType == 2) {
                                String name = xmlPullParserNewPullParser.getName();
                                if (name.equals("resultCode")) {
                                    gVar.f23296a = xmlPullParserNewPullParser.nextText();
                                } else if (name.equals("resultMsg")) {
                                    gVar.f23297b = xmlPullParserNewPullParser.nextText();
                                } else if (name.equals("totalCount")) {
                                    gVar.f23298c = xmlPullParserNewPullParser.nextText();
                                } else if (name.equals("currencyUnit")) {
                                    gVar.f23299d = xmlPullParserNewPullParser.nextText();
                                } else if (name.equals("currencyUnitPrecedes")) {
                                    String strNextText = xmlPullParserNewPullParser.nextText();
                                    if (!TextUtils.isEmpty(strNextText)) {
                                        gVar.f23300e = Integer.parseInt(strNextText);
                                    }
                                } else if (name.equals("currencyUnitHasPenny")) {
                                    String strNextText2 = xmlPullParserNewPullParser.nextText();
                                    if (!TextUtils.isEmpty(strNextText2)) {
                                        gVar.f23301f = Integer.parseInt(strNextText2);
                                    }
                                } else if (name.equals("decimalSymbol")) {
                                    gVar.f23302g = xmlPullParserNewPullParser.nextText();
                                } else if (name.equals("currencyUnitDivision")) {
                                    String strNextText3 = xmlPullParserNewPullParser.nextText();
                                    if (!TextUtils.isEmpty(strNextText3)) {
                                        gVar.f23303h = Integer.parseInt(strNextText3);
                                    }
                                } else if (name.equals("digitGroupingSymbol")) {
                                    gVar.f23304i = xmlPullParserNewPullParser.nextText();
                                } else if (name.equals("content")) {
                                    fVar = new f();
                                } else if (name.equals("keyword")) {
                                    gVar.f23305j = xmlPullParserNewPullParser.nextText();
                                } else if (name.equals("productID")) {
                                    if (fVar != null) {
                                        fVar.f23284a = xmlPullParserNewPullParser.nextText();
                                    }
                                } else if (name.equals("productName")) {
                                    if (fVar != null) {
                                        fVar.f23285b = xmlPullParserNewPullParser.nextText();
                                    }
                                } else if (name.equals("panelImgUrl")) {
                                    if (fVar != null) {
                                        fVar.f23286c = xmlPullParserNewPullParser.nextText();
                                    }
                                } else if (name.equals(WidgetSearchProvider.APP_ID)) {
                                    if (fVar != null) {
                                        fVar.f23287d = xmlPullParserNewPullParser.nextText();
                                    }
                                } else if (name.equals("versionCode")) {
                                    if (fVar != null) {
                                        fVar.f23288e = xmlPullParserNewPullParser.nextText();
                                    }
                                } else if (name.equals("realContentSize")) {
                                    if (fVar != null) {
                                        fVar.f23289f = xmlPullParserNewPullParser.nextText();
                                    }
                                } else if (name.equals("sellerName")) {
                                    if (fVar != null) {
                                        fVar.f23290g = xmlPullParserNewPullParser.nextText();
                                    }
                                } else if (name.equals("rating")) {
                                    String strNextText4 = xmlPullParserNewPullParser.nextText();
                                    if (fVar != null && !TextUtils.isEmpty(strNextText4)) {
                                        fVar.f23291h = Float.parseFloat(strNextText4);
                                    }
                                } else if (name.equals("price")) {
                                    if (fVar != null) {
                                        fVar.f23292i = xmlPullParserNewPullParser.nextText();
                                    }
                                } else if (name.equals("discountFlag")) {
                                    if (fVar != null) {
                                        fVar.f23293j = xmlPullParserNewPullParser.nextText();
                                    }
                                } else if (name.equals("discountPrice")) {
                                    if (fVar != null) {
                                        fVar.f23294k = xmlPullParserNewPullParser.nextText();
                                    }
                                } else if (name.equals("IAPSupportYn") && fVar != null) {
                                    fVar.f23295l = xmlPullParserNewPullParser.nextText();
                                }
                            } else if (eventType == 3 && xmlPullParserNewPullParser.getName().equals("content")) {
                                arrayList.add(fVar);
                            }
                            eventType = xmlPullParserNewPullParser.next();
                        }
                        Log.i("Edge.SearchEngineGalaxyApps", "resultCode:" + gVar.f23296a);
                        Log.i("Edge.SearchEngineGalaxyApps", "resultMsg:" + gVar.f23297b);
                        Log.i("Edge.SearchEngineGalaxyApps", "totalCount:" + gVar.f23298c);
                        Log.i("Edge.SearchEngineGalaxyApps", "currencyUnit:" + gVar.f23299d);
                        Log.i("Edge.SearchEngineGalaxyApps", "currencyUnitPrecedes:" + gVar.f23300e);
                        Log.i("Edge.SearchEngineGalaxyApps", "currencyUnitHasPenny:" + gVar.f23301f);
                        Log.i("Edge.SearchEngineGalaxyApps", "decimalSymbol:" + gVar.f23302g);
                        Log.i("Edge.SearchEngineGalaxyApps", "currencyUnitDivision:" + gVar.f23303h);
                        Log.i("Edge.SearchEngineGalaxyApps", "digitGroupingSymbol:" + gVar.f23304i);
                        Log.i("Edge.SearchEngineGalaxyApps", "keyword:" + gVar.f23305j);
                        if (f23307e) {
                            for (int i10 = 0; i10 < arrayList.size(); i10++) {
                                Log.i("Edge.SearchEngineGalaxyApps", "productID:" + ((f) arrayList.get(i10)).f23284a);
                                Log.i("Edge.SearchEngineGalaxyApps", "productName:" + ((f) arrayList.get(i10)).f23285b);
                                Log.i("Edge.SearchEngineGalaxyApps", "panelImgUrl:" + ((f) arrayList.get(i10)).f23286c);
                                Log.i("Edge.SearchEngineGalaxyApps", "appID:" + ((f) arrayList.get(i10)).f23287d);
                                Log.i("Edge.SearchEngineGalaxyApps", "versionCode:" + ((f) arrayList.get(i10)).f23288e);
                                Log.i("Edge.SearchEngineGalaxyApps", "realContentSize:" + ((f) arrayList.get(i10)).f23289f);
                                Log.i("Edge.SearchEngineGalaxyApps", "sellerName:" + ((f) arrayList.get(i10)).f23290g);
                                Log.i("Edge.SearchEngineGalaxyApps", "rating:" + ((f) arrayList.get(i10)).f23291h);
                                Log.i("Edge.SearchEngineGalaxyApps", "price:" + ((f) arrayList.get(i10)).f23292i);
                                Log.i("Edge.SearchEngineGalaxyApps", "discountFlag:" + ((f) arrayList.get(i10)).f23293j);
                                Log.i("Edge.SearchEngineGalaxyApps", "discountPrice:" + ((f) arrayList.get(i10)).f23294k);
                                Log.i("Edge.SearchEngineGalaxyApps", "iapSupport:" + ((f) arrayList.get(i10)).f23295l);
                            }
                        }
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (IOException e3) {
                                e3.printStackTrace();
                            }
                        }
                        httpURLConnection.disconnect();
                        return gVar;
                    } catch (SocketException e10) {
                        socketException = e10;
                        String string = context.getString(R.string.cannot_connect_to_service);
                        try {
                            if (context instanceof Activity) {
                                ((Activity) context).runOnUiThread(new c0(8, this, string));
                            }
                            Log.e("Edge.SearchEngineGalaxyApps", "network is unavailable");
                            Log.e("Edge.SearchEngineGalaxyApps", socketException.getStackTrace()[0].toString());
                            socketException.printStackTrace();
                            if (inputStream != null) {
                                try {
                                    inputStream.close();
                                } catch (IOException e11) {
                                    e11.printStackTrace();
                                }
                            }
                            if (httpURLConnection != null) {
                                httpURLConnection.disconnect();
                            }
                            return null;
                        } catch (Throwable th3) {
                            th = th3;
                            th2 = th;
                            inputStream2 = inputStream;
                            if (inputStream2 != null) {
                                try {
                                    inputStream2.close();
                                } catch (IOException e12) {
                                    e12.printStackTrace();
                                }
                            }
                            if (httpURLConnection != null) {
                                throw th2;
                            }
                            httpURLConnection.disconnect();
                            throw th2;
                        }
                    } catch (UnknownHostException e13) {
                        unknownHostException = e13;
                        String string2 = context.getString(R.string.cannot_connect_to_service);
                        try {
                            if (context instanceof Activity) {
                                ((Activity) context).runOnUiThread(new c0(8, this, string2));
                            }
                            Log.e("Edge.SearchEngineGalaxyApps", "Unknown host error");
                            Log.e("Edge.SearchEngineGalaxyApps", unknownHostException.getStackTrace()[0].toString());
                            unknownHostException.printStackTrace();
                            if (inputStream != null) {
                                try {
                                    inputStream.close();
                                } catch (IOException e14) {
                                    e14.printStackTrace();
                                }
                            }
                            if (httpURLConnection != null) {
                                httpURLConnection.disconnect();
                            }
                            return null;
                        } catch (Throwable th4) {
                            th = th4;
                            th2 = th;
                            inputStream2 = inputStream;
                            if (inputStream2 != null) {
                                inputStream2.close();
                            }
                            if (httpURLConnection != null) {
                                throw th2;
                            }
                            httpURLConnection.disconnect();
                            throw th2;
                        }
                    } catch (IOException e15) {
                        iOException = e15;
                        Log.e("Edge.SearchEngineGalaxyApps", "Input error");
                        Log.e("Edge.SearchEngineGalaxyApps", iOException.getStackTrace()[0].toString());
                        iOException.printStackTrace();
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (IOException e16) {
                                e16.printStackTrace();
                            }
                        }
                        if (httpURLConnection != null) {
                            httpURLConnection.disconnect();
                        }
                        return null;
                    } catch (XmlPullParserException e17) {
                        xmlPullParserException = e17;
                        Log.e("Edge.SearchEngineGalaxyApps", "xml parsing error");
                        Log.e("Edge.SearchEngineGalaxyApps", xmlPullParserException.getStackTrace()[0].toString());
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (IOException e18) {
                                e18.printStackTrace();
                            }
                        }
                        if (httpURLConnection != null) {
                            httpURLConnection.disconnect();
                        }
                        return null;
                    }
                } catch (SocketException e19) {
                    socketException = e19;
                    inputStream = null;
                } catch (UnknownHostException e20) {
                    unknownHostException = e20;
                    inputStream = null;
                } catch (IOException e21) {
                    iOException = e21;
                    inputStream = null;
                } catch (XmlPullParserException e22) {
                    xmlPullParserException = e22;
                    inputStream = null;
                } catch (Throwable th5) {
                    th2 = th5;
                    if (inputStream2 != null) {
                        inputStream2.close();
                    }
                    if (httpURLConnection != null) {
                        throw th2;
                    }
                    httpURLConnection.disconnect();
                    throw th2;
                }
            } catch (Throwable th6) {
                th = th6;
                th2 = th;
                inputStream2 = inputStream;
                if (inputStream2 != null) {
                    inputStream2.close();
                }
                if (httpURLConnection != null) {
                    throw th2;
                }
                httpURLConnection.disconnect();
                throw th2;
            }
        } catch (SocketException e23) {
            socketException = e23;
            httpURLConnection = null;
            inputStream = null;
        } catch (UnknownHostException e24) {
            unknownHostException = e24;
            httpURLConnection = null;
            inputStream = null;
        } catch (IOException e25) {
            iOException = e25;
            httpURLConnection = null;
            inputStream = null;
        } catch (XmlPullParserException e26) {
            xmlPullParserException = e26;
            httpURLConnection = null;
            inputStream = null;
        } catch (Throwable th7) {
            th2 = th7;
            httpURLConnection = null;
        }
    }

    public final String c(double d3, String str, boolean z2, boolean z3, boolean z9) {
        if (d3 == 0.0d) {
            return this.f23310a.getResources().getString(R.string.results_apps_store_pay_free);
        }
        String string = Integer.toString((int) d3);
        String str2 = " ";
        if (z2) {
            try {
                string = new DecimalFormat("0.00").format(d3);
            } catch (IllegalArgumentException unused) {
                string = " ";
            }
        }
        if (!z3 || string.length() <= 3) {
            str2 = string;
        } else {
            try {
                DecimalFormat decimalFormat = new DecimalFormat("#,###");
                if (z2) {
                    decimalFormat = new DecimalFormat("#,##0.00");
                }
                str2 = decimalFormat.format(d3);
            } catch (IllegalArgumentException unused2) {
            }
        }
        return z9 ? String.format("%s%s", str, str2) : String.format("%s%s", str2, str);
    }
}
