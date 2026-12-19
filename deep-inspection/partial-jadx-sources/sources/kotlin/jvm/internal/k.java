package kotlin.jvm.internal;

import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public abstract class k implements h, Serializable {
    private final int arity;

    public k(int i6) {
        this.arity = i6;
    }

    @Override // kotlin.jvm.internal.h
    public int getArity() {
        return this.arity;
    }

    public String toString() {
        a0.f16605a.getClass();
        String strA = b0.a(this);
        gi.k.l(strA, "renderLambdaToString(this)");
        return strA;
    }
}
