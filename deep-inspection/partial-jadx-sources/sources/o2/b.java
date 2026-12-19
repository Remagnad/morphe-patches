package o2;

import gi.k;
import java.util.List;
import n2.c;

/* JADX INFO: loaded from: classes.dex */
public final class b implements n2.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f18540a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f18541b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List f18542c;

    public b(c cVar, String str, List list) {
        k.m(str, "group");
        k.m(list, "appDataList");
        this.f18540a = cVar;
        this.f18541b = str;
        this.f18542c = list;
    }

    @Override // n2.b
    public final c f() {
        return this.f18540a;
    }
}
