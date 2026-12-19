package xf;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25645e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ p f25646h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f25647i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(p pVar, Continuation continuation) {
        super(continuation);
        this.f25646h = pVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f25645e = obj;
        this.f25647i |= Integer.MIN_VALUE;
        return this.f25646h.c(null, null, null, this);
    }
}
