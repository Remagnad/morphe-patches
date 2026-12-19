package e9;

import f9.o;

/* JADX INFO: loaded from: classes.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final boolean f9250a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final boolean f9251b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final boolean f9252c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final boolean f9253d;

    static {
        f9250a = hi.a.P() >= 150100 && !o.a();
        f9251b = hi.a.P() >= 150100;
        f9252c = hi.a.P() >= 150100;
        f9253d = o.a() && !((Boolean) o.f10664c.getValue()).booleanValue();
    }
}
