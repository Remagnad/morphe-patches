package hn;

import java.util.ArrayList;
import java.util.HashSet;
import nm.o;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final o f13948a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f13949b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashSet f13950c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f13951d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f13952e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList f13953f;

    public a(String str) {
        gi.k.m(str, "serialName");
        this.f13948a = o.f18313e;
        this.f13949b = new ArrayList();
        this.f13950c = new HashSet();
        this.f13951d = new ArrayList();
        this.f13952e = new ArrayList();
        this.f13953f = new ArrayList();
    }

    public static void a(a aVar, String str, g gVar) {
        o oVar = o.f18313e;
        aVar.getClass();
        gi.k.m(str, "elementName");
        gi.k.m(gVar, "descriptor");
        if (!aVar.f13950c.add(str)) {
            throw new IllegalArgumentException(android.support.v4.media.e.r("Element with name '", str, "' is already registered").toString());
        }
        aVar.f13949b.add(str);
        aVar.f13951d.add(gVar);
        aVar.f13952e.add(oVar);
        aVar.f13953f.add(false);
    }
}
