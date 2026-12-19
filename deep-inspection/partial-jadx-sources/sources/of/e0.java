package of;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public f0 f19017e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f19018h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f19019i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ f0 f19020j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f19021k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(f0 f0Var, Continuation continuation) {
        super(continuation);
        this.f19020j = f0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f19019i = obj;
        this.f19021k |= Integer.MIN_VALUE;
        return this.f19020j.shouldMakeVirtualView(0, this);
    }
}
