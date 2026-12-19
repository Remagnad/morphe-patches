package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class j extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public l f11792e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11793h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ l f11794i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f11795j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(l lVar, Continuation continuation) {
        super(continuation);
        this.f11794i = lVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11793h = obj;
        this.f11795j |= Integer.MIN_VALUE;
        return this.f11794i.g(null, this);
    }
}
