package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class r extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public t f11952e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11953h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ t f11954i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f11955j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(t tVar, Continuation continuation) {
        super(continuation);
        this.f11954i = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11953h = obj;
        this.f11955j |= Integer.MIN_VALUE;
        return this.f11954i.g(null, this);
    }
}
