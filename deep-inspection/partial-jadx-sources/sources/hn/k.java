package hn;

import kotlin.jvm.internal.a0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class k {
    public final int hashCode() {
        return toString().hashCode();
    }

    public final String toString() {
        String strB = a0.a(getClass()).b();
        gi.k.j(strB);
        return strB;
    }
}
