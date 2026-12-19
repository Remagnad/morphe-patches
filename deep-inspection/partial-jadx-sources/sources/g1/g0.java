package g1;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class g0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f11473e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f11474h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f11475i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ k0 f11476j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f11477k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(k0 k0Var, Continuation continuation) {
        super(continuation);
        this.f11476j = k0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11475i = obj;
        this.f11477k |= Integer.MIN_VALUE;
        return this.f11476j.h(this);
    }
}
