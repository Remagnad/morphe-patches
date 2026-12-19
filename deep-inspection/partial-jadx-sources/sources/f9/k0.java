package f9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class k0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public l0 f10600e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f10601h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f10602i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ l0 f10603j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f10604k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k0(l0 l0Var, Continuation continuation) {
        super(continuation);
        this.f10603j = l0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f10602i = obj;
        this.f10604k |= Integer.MIN_VALUE;
        return this.f10603j.c(null, null, this);
    }
}
