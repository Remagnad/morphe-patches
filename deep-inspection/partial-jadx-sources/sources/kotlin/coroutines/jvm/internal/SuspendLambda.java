package kotlin.coroutines.jvm.internal;

import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.b0;
import kotlin.jvm.internal.h;

/* JADX INFO: loaded from: classes2.dex */
public abstract class SuspendLambda extends ContinuationImpl implements h, SuspendFunction {
    private final int arity;

    public SuspendLambda(int i6, Continuation<Object> continuation) {
        super(continuation);
        this.arity = i6;
    }

    @Override // kotlin.jvm.internal.h
    public int getArity() {
        return this.arity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public String toString() {
        if (getCompletion() != null) {
            return super.toString();
        }
        a0.f16605a.getClass();
        String strA = b0.a(this);
        k.l(strA, "renderLambdaToString(this)");
        return strA;
    }

    public SuspendLambda(int i6) {
        this(i6, null);
    }
}
