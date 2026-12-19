package jf;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public q f15532e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f15533h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ q f15534i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f15535j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(q qVar, Continuation continuation) {
        super(continuation);
        this.f15534i = qVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15533h = obj;
        this.f15535j |= Integer.MIN_VALUE;
        return this.f15534i.u(null, this);
    }
}
