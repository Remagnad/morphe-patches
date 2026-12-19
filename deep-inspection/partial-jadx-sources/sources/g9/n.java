package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class n extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public p f11880e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11881h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ p f11882i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f11883j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(p pVar, Continuation continuation) {
        super(continuation);
        this.f11882i = pVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11881h = obj;
        this.f11883j |= Integer.MIN_VALUE;
        return this.f11882i.g(null, this);
    }
}
