package kg;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f16535a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Class f16536b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f16537c = new ArrayList();

    public a(Class cls, String str) {
        this.f16535a = str;
        this.f16536b = cls;
    }

    public abstract String[] a();

    public abstract String b();

    public abstract void c();

    public abstract Object[] d(lg.a aVar);
}
