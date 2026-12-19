package dn;

import java.util.Map;
import jn.v0;
import pf.a1;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final i f9116h = new i(0);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final i f9117i = new i(1);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final i f9118j = new i(2);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final i f9119k = new i(3);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9120e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ i(int i6) {
        super(1);
        this.f9120e = i6;
    }

    public final void a(hn.a aVar) {
        switch (this.f9120e) {
            case 1:
                gi.k.m(aVar, "$receiver");
                break;
            default:
                gi.k.m(aVar, "$receiver");
                hn.a.a(aVar, "JsonPrimitive", new v0(a1.f20011l));
                hn.a.a(aVar, "JsonNull", new v0(a1.f20012m));
                hn.a.a(aVar, "JsonLiteral", new v0(a1.f20013n));
                hn.a.a(aVar, "JsonObject", new v0(a1.f20014o));
                hn.a.a(aVar, "JsonArray", new v0(a1.f20015p));
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f9120e) {
            case 0:
                String str = (String) obj;
                gi.k.m(str, "line");
                return str;
            case 1:
                a((hn.a) obj);
                return nVar;
            case 2:
                a((hn.a) obj);
                return nVar;
            default:
                Map.Entry entry = (Map.Entry) obj;
                gi.k.m(entry, "<name for destructuring parameter 0>");
                String str2 = (String) entry.getKey();
                kn.j jVar = (kn.j) entry.getValue();
                StringBuilder sb2 = new StringBuilder();
                ln.o.a(sb2, str2);
                sb2.append(':');
                sb2.append(jVar);
                String string = sb2.toString();
                gi.k.l(string, "StringBuilder().apply(builderAction).toString()");
                return string;
        }
    }
}
