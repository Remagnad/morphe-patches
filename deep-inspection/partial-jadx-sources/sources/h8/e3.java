package h8;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class e3 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public g3 f12826e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f12827h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g3 f12828i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f12829j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e3(g3 g3Var, Continuation continuation) {
        super(continuation);
        this.f12828i = g3Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f12827h = obj;
        this.f12829j |= Integer.MIN_VALUE;
        return this.f12828i.getCurrentSpace(this);
    }
}
