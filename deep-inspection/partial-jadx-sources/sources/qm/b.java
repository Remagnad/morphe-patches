package qm;

import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public class b extends pm.b {
    @Override // pm.b
    public final void a(Throwable th2, Throwable th3) {
        k.m(th2, "cause");
        k.m(th3, "exception");
        Integer num = a.f21035a;
        if (num == null || num.intValue() >= 19) {
            th2.addSuppressed(th3);
        } else {
            super.a(th2, th3);
        }
    }
}
