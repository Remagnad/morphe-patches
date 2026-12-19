package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public f0 f11652e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public v f11653h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f11654i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ f0 f11655j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f11656k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(f0 f0Var, Continuation continuation) {
        super(continuation);
        this.f11655j = f0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11654i = obj;
        this.f11656k |= Integer.MIN_VALUE;
        return this.f11655j.i(null, this);
    }
}
