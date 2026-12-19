package g9;

import android.util.Log;
import androidx.lifecycle.CoroutineLiveDataKt;
import com.honeyspace.common.constants.ParserConstants;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.TimeoutKt;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class g extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f11746k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final long f11747l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f11748m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f11749n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f11750o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f11751p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(String str) {
        super("PREDICT_CONTENTS", str);
        gi.k.m(str, "keyword");
        this.f11746k = "com.iloen.melon";
        this.f11747l = CoroutineLiveDataKt.DEFAULT_TIMEOUT;
        this.f11748m = 9000;
        this.f11749n = "SSFND";
        this.f11750o = "SSFND";
        this.f11751p = "PredictEngineMelon";
    }

    public static final JSONObject j(g gVar) throws Throwable {
        Throwable th2;
        HttpURLConnection httpURLConnection;
        Exception e3;
        JSONObject jSONObject;
        int i6 = gVar.f11748m;
        String str = gVar.f11751p;
        Log.i(str, "get JSON from web api");
        HttpURLConnection httpURLConnection2 = null;
        JSONObject jSONObject2 = null;
        JSONObject jSONObject3 = null;
        httpURLConnection2 = null;
        try {
            try {
                URLConnection uRLConnectionOpenConnection = new URL("https://alliance.melon.com/samsung/v1/finder/recommContents.json?cpId=" + gVar.f11749n + "&cpKey=" + gVar.f11750o).openConnection();
                gi.k.k(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
                httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
                try {
                    try {
                        httpURLConnection.setConnectTimeout(i6);
                        httpURLConnection.setReadTimeout(i6);
                        if (httpURLConnection.getResponseCode() == 200) {
                            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream()));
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
                                JSONObject jSONObject4 = new JSONObject(sb2.toString());
                                try {
                                    k9.c.l(bufferedReader, null);
                                    jSONObject2 = jSONObject4;
                                } catch (Exception e10) {
                                    e3 = e10;
                                    jSONObject3 = jSONObject4;
                                    JSONObject jSONObject5 = jSONObject3;
                                    httpURLConnection2 = httpURLConnection;
                                    jSONObject = jSONObject5;
                                    Log.i(str, "can not get JSON from web api: " + e3);
                                    if (httpURLConnection2 != null) {
                                        httpURLConnection2.disconnect();
                                    }
                                    jSONObject2 = jSONObject;
                                }
                            } catch (Throwable th3) {
                                try {
                                    throw th3;
                                } catch (Throwable th4) {
                                    k9.c.l(bufferedReader, th3);
                                    throw th4;
                                }
                            }
                        } else {
                            Log.i(str, "URL Connection Error code: " + httpURLConnection.getResponseCode());
                        }
                        httpURLConnection.disconnect();
                    } catch (Throwable th5) {
                        th2 = th5;
                        if (httpURLConnection != null) {
                            httpURLConnection.disconnect();
                        }
                        throw th2;
                    }
                } catch (Exception e11) {
                    e3 = e11;
                }
            } catch (Exception e12) {
                e3 = e12;
                jSONObject = null;
            }
            Log.d(str, "melon=" + jSONObject2);
            return jSONObject2;
        } catch (Throwable th6) {
            th2 = th6;
            httpURLConnection = httpURLConnection2;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        e eVar;
        if (continuation instanceof e) {
            eVar = (e) continuation;
            int i6 = eVar.f11721j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                eVar.f11721j = i6 - Integer.MIN_VALUE;
            } else {
                eVar = new e(this, continuation);
            }
        } else {
            eVar = new e(this, continuation);
        }
        Object objWithTimeoutOrNull = eVar.f11719h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = eVar.f11721j;
        if (i10 == 0) {
            uh.a.l0(objWithTimeoutOrNull);
            if (!vVar.d()) {
                return uh.a.O(new c9.v0("PREDICT_CONTENTS", this.f11733h));
            }
            f fVar = new f(this, null);
            eVar.f11718e = this;
            eVar.f11721j = 1;
            objWithTimeoutOrNull = TimeoutKt.withTimeoutOrNull(this.f11747l, fVar, eVar);
            if (objWithTimeoutOrNull == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            this = eVar.f11718e;
            uh.a.l0(objWithTimeoutOrNull);
        }
        Object v0Var = (c9.w0) objWithTimeoutOrNull;
        if (v0Var == null) {
            v0Var = new c9.v0("PREDICT_CONTENTS", this.f11733h);
        }
        return uh.a.O(v0Var);
    }
}
