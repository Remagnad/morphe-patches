package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class k1 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public l1 f11810e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public v f11811h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public c9.w0 f11812i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public c9.w0 f11813j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public kotlin.jvm.internal.z f11814k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f11815l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ l1 f11816m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f11817n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k1(l1 l1Var, Continuation continuation) {
        super(continuation);
        this.f11816m = l1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11815l = obj;
        this.f11817n |= Integer.MIN_VALUE;
        return this.f11816m.g(null, this);
    }
}
