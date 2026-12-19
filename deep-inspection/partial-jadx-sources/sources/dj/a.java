package dj;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f8947e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y f8948h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f8949i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(y yVar, Continuation continuation) {
        super(continuation);
        this.f8948h = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8947e = obj;
        this.f8949i |= Integer.MIN_VALUE;
        return this.f8948h.b(this);
    }
}
