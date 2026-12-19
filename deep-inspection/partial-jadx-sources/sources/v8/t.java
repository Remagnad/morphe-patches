package v8;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class t extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i0 f24354e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f24355h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i0 f24356i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f24357j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(i0 i0Var, Continuation continuation) {
        super(continuation);
        this.f24356i = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f24355h = obj;
        this.f24357j |= Integer.MIN_VALUE;
        return this.f24356i.p(null, this);
    }
}
