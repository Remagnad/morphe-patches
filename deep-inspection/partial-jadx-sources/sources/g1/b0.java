package g1;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f11431e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f11432h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object f11433i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public kotlin.jvm.internal.z f11434j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public k0 f11435k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f11436l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ c0 f11437m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f11438n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(c0 c0Var, Continuation continuation) {
        super(continuation);
        this.f11437m = c0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11436l = obj;
        this.f11438n |= Integer.MIN_VALUE;
        return this.f11437m.a(null, this);
    }
}
