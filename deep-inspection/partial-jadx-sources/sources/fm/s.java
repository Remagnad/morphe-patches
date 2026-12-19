package fm;

import android.os.AsyncTask;
import androidx.appcompat.widget.v4;
import com.google.api.client.http.HttpMethods;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.net.SocketException;
import java.net.UnknownHostException;
import java.util.Locale;
import java.util.concurrent.TimeUnit;
import nn.a0;
import nn.c0;
import nn.t;
import nn.x;
import nn.y;
import org.json.JSONException;
import org.json.JSONObject;
import tn.d0;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends AsyncTask {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final nn.r f11308k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final t f11309l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static long f11310m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static long f11311n;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f11312a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final r f11313b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public w8.h f11314c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final JSONObject f11315d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public JSONObject f11316e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f11318g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f11319h;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public x f11321j;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Object f11317f = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f11320i = String.format(new Locale("en", "US"), "%.0f", Double.valueOf(Math.pow(10.0d, 16.0d) * Math.random()));

    static {
        nn.r rVarA;
        try {
            rVarA = nn.r.a("application/json; charset=utf-8");
        } catch (IllegalArgumentException unused) {
            rVarA = null;
        }
        f11308k = rVarA;
        nn.s sVar = new nn.s();
        TimeUnit timeUnit = TimeUnit.MILLISECONDS;
        byte[] bArr = on.c.f19545a;
        if (timeUnit == null) {
            throw new NullPointerException("unit == null");
        }
        long millis = timeUnit.toMillis(6000L);
        if (millis > 2147483647L) {
            throw new IllegalArgumentException("timeout too large.");
        }
        if (millis == 0) {
            throw new IllegalArgumentException("timeout too small.");
        }
        sVar.f18470s = (int) millis;
        sVar.f18469r = true;
        f11309l = new t(sVar);
        f11310m = -1L;
        f11311n = -1L;
    }

    public s(String str, JSONObject jSONObject, r rVar, boolean z2) {
        this.f11312a = str;
        this.f11315d = jSONObject;
        this.f11313b = rVar;
        this.f11318g = z2;
    }

    @Override // android.os.AsyncTask
    public final Object doInBackground(Object[] objArr) {
        JSONObject lVar;
        l lVar2;
        String str = this.f11320i;
        a0 a0VarC = null;
        String str2 = this.f11312a;
        JSONObject jSONObject = this.f11315d;
        if (jSONObject == null) {
            w8.h hVar = new w8.h();
            hVar.g(HttpMethods.GET, null);
            this.f11314c = hVar;
        } else {
            boolean zEquals = str2.equals("https://vulcan.branch.io/v1/search/");
            nn.r rVar = f11308k;
            if (zEquals || str2.equals("https://vulcan.branch.io/v2/queryhint") || str2.equals("https://vulcan.branch.io/v2/autosuggest")) {
                try {
                    this.f11316e = new JSONObject().put("data", zn.a.p(jSONObject.toString(), str).trim()).put("iv", str);
                    w8.h hVar2 = new w8.h();
                    hVar2.g(HttpMethods.POST, androidx.activity.result.j.a(rVar, this.f11316e.toString()));
                    this.f11314c = hVar2;
                    c4.c cVar = (c4.c) hVar2.f24856j;
                    cVar.getClass();
                    nn.o.a("X-Branch-Encryption");
                    nn.o.b("2be9fb0d-c5c3-44d4-9abe-2931ba4bb3ae", "X-Branch-Encryption");
                    cVar.a("X-Branch-Encryption", "2be9fb0d-c5c3-44d4-9abe-2931ba4bb3ae");
                } catch (Exception unused) {
                    w8.h hVar3 = new w8.h();
                    hVar3.g(HttpMethods.POST, androidx.activity.result.j.a(rVar, jSONObject.toString()));
                    this.f11314c = hVar3;
                }
            } else {
                w8.h hVar4 = new w8.h();
                hVar4.g(HttpMethods.POST, androidx.activity.result.j.a(rVar, jSONObject.toString()));
                this.f11314c = hVar4;
            }
        }
        c4.c cVar2 = (c4.c) this.f11314c.f24856j;
        cVar2.getClass();
        nn.o.a("Accept");
        nn.o.b("application/json", "Accept");
        cVar2.a("Accept", "application/json");
        w8.h hVar5 = this.f11314c;
        hVar5.getClass();
        if (str2 == null) {
            throw new NullPointerException("url == null");
        }
        int i6 = 4;
        if (str2.regionMatches(true, 0, "ws:", 0, 3)) {
            str2 = "http:" + str2.substring(3);
        } else if (str2.regionMatches(true, 0, "wss:", 0, 4)) {
            str2 = "https:" + str2.substring(4);
        }
        v4 v4Var = new v4();
        v4Var.e(null, str2);
        hVar5.i(v4Var.a());
        long jCurrentTimeMillis = System.currentTimeMillis();
        y yVarA = this.f11314c.a();
        t tVar = f11309l;
        tVar.getClass();
        x xVarE = x.e(tVar, yVarA, false);
        this.f11321j = xVarE;
        try {
            try {
                try {
                    try {
                        a0VarC = xVarE.c();
                        long jCurrentTimeMillis2 = System.currentTimeMillis();
                        if (this.f11318g) {
                            f11310m = jCurrentTimeMillis2 - jCurrentTimeMillis;
                        } else {
                            f11311n = jCurrentTimeMillis2 - jCurrentTimeMillis;
                        }
                        int i10 = a0VarC.f18336i;
                        if (i10 >= 500) {
                            lVar = new l(7);
                        } else {
                            c0 c0Var = a0VarC.f18340m;
                            if (c0Var == null) {
                                lVar = new l(1);
                            } else {
                                try {
                                    JSONObject jSONObject2 = new JSONObject(c0Var.U());
                                    if ((this.f11316e != null) && "2be9fb0d-c5c3-44d4-9abe-2931ba4bb3ae".equals(a0VarC.N("X-Branch-Encryption")) && jSONObject2.has("data") && jSONObject2.has("iv")) {
                                        try {
                                            lVar = new JSONObject(zn.a.l(jSONObject2.getString("data"), jSONObject2.getString("iv")));
                                        } catch (Exception unused2) {
                                            lVar = new l(7);
                                        }
                                    } else {
                                        lVar = jSONObject2;
                                    }
                                    if (i10 != 200) {
                                        try {
                                            if (lVar.has("error") && lVar.getJSONObject("error").has("message")) {
                                                lVar2 = new l(lVar.getJSONObject("error"));
                                            } else if (lVar.has("code") && lVar.has("message")) {
                                                lVar2 = new l(lVar);
                                            } else if (i10 >= 400) {
                                                if (i10 == 400) {
                                                    i6 = 2;
                                                } else if (i10 == 401) {
                                                    i6 = 3;
                                                } else if (i10 != 404) {
                                                    i6 = 1;
                                                }
                                                lVar2 = new l(i6);
                                            }
                                            try {
                                                a0VarC.close();
                                                return lVar2;
                                            } catch (Exception unused3) {
                                                return lVar2;
                                            }
                                        } catch (JSONException unused4) {
                                        }
                                    }
                                } catch (JSONException unused5) {
                                    lVar = new l(7);
                                }
                            }
                        }
                    } catch (InterruptedIOException | SocketException | d0 unused6) {
                        lVar = new l(8);
                        if (0 != 0) {
                        }
                        return lVar;
                    }
                } catch (UnknownHostException unused7) {
                    lVar = new l(6);
                    if (0 != 0) {
                    }
                    return lVar;
                } catch (IOException unused8) {
                    lVar = new l(1);
                    if (0 != 0) {
                    }
                    return lVar;
                }
                a0VarC.close();
            } catch (Exception unused9) {
            }
            return lVar;
        } catch (Throwable th2) {
            if (0 != 0) {
                try {
                    a0VarC.close();
                } catch (Exception unused10) {
                }
            }
            throw th2;
        }
    }

    @Override // android.os.AsyncTask
    public final void onCancelled() {
        super.onCancelled();
        synchronized (this.f11317f) {
            if (!this.f11319h) {
                r rVar = this.f11313b;
                if (rVar != null) {
                    rVar.b(new l(9));
                }
                this.f11319h = true;
            }
        }
    }

    @Override // android.os.AsyncTask
    public final void onPostExecute(Object obj) {
        JSONObject jSONObject = (JSONObject) obj;
        super.onPostExecute(jSONObject);
        synchronized (this.f11317f) {
            if (!this.f11319h) {
                r rVar = this.f11313b;
                if (rVar != null) {
                    rVar.b(jSONObject);
                }
                this.f11319h = true;
            }
        }
    }
}
