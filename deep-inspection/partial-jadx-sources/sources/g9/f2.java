package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class f2 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c9.w0 f11739e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public c9.w0 f11740h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f11741i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ g2 f11742j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f11743k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f2(g2 g2Var, Continuation continuation) {
        super(continuation);
        this.f11742j = g2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11741i = obj;
        this.f11743k |= Integer.MIN_VALUE;
        return this.f11742j.g(null, this);
    }
}
