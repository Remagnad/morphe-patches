package jh;

import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends hh.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f15641a;

    static {
        HashMap map = new HashMap();
        f15641a = map;
        map.put("isColdStartable", new a(0));
        map.put("prepare", new a(1));
        map.put("getAttachmentInfo", new a(2));
        map.put("upload", new a(3));
        map.put("download", new a(4));
        map.put("deleteItem", new a(5));
        map.put("complete", new a(6));
    }

    @Override // hh.a
    public final Object a() {
        return null;
    }

    @Override // hh.a
    public final hh.b b(String str) {
        return (hh.b) f15641a.get(str);
    }
}
