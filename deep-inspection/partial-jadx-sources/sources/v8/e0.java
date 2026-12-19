package v8;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i0 f24265e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f24266h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f24267i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ i0 f24268j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f24269k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(i0 i0Var, Continuation continuation) {
        super(continuation);
        this.f24268j = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f24267i = obj;
        this.f24269k |= Integer.MIN_VALUE;
        Object objA = this.f24268j.A(null, null, this);
        return objA == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objA : new mm.h(objA);
    }
}
