package tn;

import com.google.api.client.http.HttpMethods;
import com.honeyspace.common.log.SALogging;
import java.io.IOException;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public abstract class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final c[] f23380a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Map f23381b;

    static {
        c cVar = new c(c.f23358i, "");
        xn.i iVar = c.f23355f;
        xn.i iVar2 = c.f23356g;
        xn.i iVar3 = c.f23357h;
        xn.i iVar4 = c.f23354e;
        c[] cVarArr = {cVar, new c(iVar, HttpMethods.GET), new c(iVar, HttpMethods.POST), new c(iVar2, "/"), new c(iVar2, "/index.html"), new c(iVar3, "http"), new c(iVar3, "https"), new c(iVar4, "200"), new c(iVar4, SALogging.Constants.Screen.APPS_SELECT_MODE), new c(iVar4, SALogging.Constants.Screen.APPS_SORT_STATUS), new c(iVar4, SALogging.Constants.Screen.HOME_FOLDER_SELECT_MODE), new c(iVar4, "400"), new c(iVar4, SALogging.Constants.Screen.APPS_FOLDER_SELECT_MODE), new c(iVar4, SALogging.Constants.Screen.RECENTS), new c("accept-charset", ""), new c("accept-encoding", "gzip, deflate"), new c("accept-language", ""), new c("accept-ranges", ""), new c("accept", ""), new c("access-control-allow-origin", ""), new c("age", ""), new c("allow", ""), new c("authorization", ""), new c("cache-control", ""), new c("content-disposition", ""), new c("content-encoding", ""), new c("content-language", ""), new c("content-length", ""), new c("content-location", ""), new c("content-range", ""), new c("content-type", ""), new c("cookie", ""), new c("date", ""), new c("etag", ""), new c("expect", ""), new c("expires", ""), new c("from", ""), new c("host", ""), new c("if-match", ""), new c("if-modified-since", ""), new c("if-none-match", ""), new c("if-range", ""), new c("if-unmodified-since", ""), new c("last-modified", ""), new c("link", ""), new c("location", ""), new c("max-forwards", ""), new c("proxy-authenticate", ""), new c("proxy-authorization", ""), new c("range", ""), new c("referer", ""), new c("refresh", ""), new c("retry-after", ""), new c("server", ""), new c("set-cookie", ""), new c("strict-transport-security", ""), new c("transfer-encoding", ""), new c("user-agent", ""), new c("vary", ""), new c("via", ""), new c("www-authenticate", "")};
        f23380a = cVarArr;
        LinkedHashMap linkedHashMap = new LinkedHashMap(cVarArr.length);
        for (int i6 = 0; i6 < cVarArr.length; i6++) {
            if (!linkedHashMap.containsKey(cVarArr[i6].f23359a)) {
                linkedHashMap.put(cVarArr[i6].f23359a, Integer.valueOf(i6));
            }
        }
        f23381b = Collections.unmodifiableMap(linkedHashMap);
    }

    public static void a(xn.i iVar) throws IOException {
        int iJ = iVar.j();
        for (int i6 = 0; i6 < iJ; i6++) {
            byte bE = iVar.e(i6);
            if (bE >= 65 && bE <= 90) {
                throw new IOException("PROTOCOL_ERROR response malformed: mixed case name: " + iVar.m());
            }
        }
    }
}
