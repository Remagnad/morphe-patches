package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class m2 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public q2 f11876e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11877h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ q2 f11878i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f11879j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m2(q2 q2Var, Continuation continuation) {
        super(continuation);
        this.f11878i = q2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11877h = obj;
        this.f11879j |= Integer.MIN_VALUE;
        return this.f11878i.g(null, this);
    }
}
