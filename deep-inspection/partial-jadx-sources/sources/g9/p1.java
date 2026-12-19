package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class p1 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public u1 f11929e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f11930h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public c9.w0 f11931i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f11932j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ u1 f11933k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f11934l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p1(u1 u1Var, Continuation continuation) {
        super(continuation);
        this.f11933k = u1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11932j = obj;
        this.f11934l |= Integer.MIN_VALUE;
        return u1.j(this.f11933k, null, null, this);
    }
}
