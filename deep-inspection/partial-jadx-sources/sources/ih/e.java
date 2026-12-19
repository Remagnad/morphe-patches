package ih;

import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends hh.a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final /* synthetic */ int f14548g = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f14549a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f14550b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f14551c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f14552d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f14553e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f14554f;

    public e(b bVar) {
        HashMap map = new HashMap();
        this.f14549a = map;
        this.f14550b = bVar;
        map.put("getClientInfo", new c(this, 0));
        map.put("backup", new c(this, 1));
        map.put("restore", new c(this, 2));
        map.put("get_status", new c(this, 3));
    }

    @Override // hh.a
    public final Object a() {
        return this.f14550b;
    }

    @Override // hh.a
    public final hh.b b(String str) {
        return (hh.b) this.f14549a.get(str);
    }
}
