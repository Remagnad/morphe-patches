package kh;

import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends hh.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f16539a;

    static {
        HashMap map = new HashMap();
        f16539a = map;
        map.put("isSyncable", new jh.a(7));
        map.put("isColdStartable", new jh.a(8));
        map.put("lastSyncTime", new jh.a(9));
        map.put("ready", new jh.a(10));
        map.put("getLocalFiles", new jh.a(11));
        map.put("fileWriteDone", new jh.a(12));
        map.put("complete", new jh.a(13));
        map.put("getLocalInfo", new jh.a(14));
    }

    @Override // hh.a
    public final Object a() {
        return null;
    }

    @Override // hh.a
    public final hh.b b(String str) {
        return (hh.b) f16539a.get(str);
    }
}
