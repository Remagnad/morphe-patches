package androidx.picker.model;

import gi.k;
import java.util.List;
import nm.o;
import o2.b;

/* JADX INFO: loaded from: classes.dex */
public final class AppData$GroupAppDataBuilder {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f2325a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f2326b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public List f2327c;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public AppData$GroupAppDataBuilder(b bVar) {
        this(bVar.f18540a.f18013h);
        k.m(bVar, "appData");
        this.f2326b = bVar.f18541b;
        List list = bVar.f18542c;
        k.m(list, "datas");
        this.f2327c = list;
    }

    public AppData$GroupAppDataBuilder(String str) {
        k.m(str, "key");
        this.f2325a = str;
        this.f2327c = o.f18313e;
    }
}
