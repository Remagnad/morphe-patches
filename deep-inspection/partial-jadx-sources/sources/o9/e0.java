package o9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k0 f18634e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public l9.a f18635h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public kotlin.jvm.internal.y f18636i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f18637j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ k0 f18638k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f18639l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(k0 k0Var, Continuation continuation) {
        super(continuation);
        this.f18638k = k0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f18637j = obj;
        this.f18639l |= Integer.MIN_VALUE;
        return k0.c(this.f18638k, null, null, this);
    }
}
