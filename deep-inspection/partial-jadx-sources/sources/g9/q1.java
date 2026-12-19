package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class q1 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public r1 f11944e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public kotlin.jvm.internal.z f11945h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f11946i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ r1 f11947j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f11948k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q1(r1 r1Var, Continuation continuation) {
        super(continuation);
        this.f11947j = r1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11946i = obj;
        this.f11948k |= Integer.MIN_VALUE;
        return this.f11947j.emit(null, this);
    }
}
