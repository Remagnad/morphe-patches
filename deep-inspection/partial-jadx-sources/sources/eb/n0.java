package eb;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class n0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public o0 f9480e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public bb.g f9481h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f9482i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f9483j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ o0 f9484k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f9485l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(o0 o0Var, Continuation continuation) {
        super(continuation);
        this.f9484k = o0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f9483j = obj;
        this.f9485l |= Integer.MIN_VALUE;
        return this.f9484k.B(false, this);
    }
}
