package f3;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class g0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public d0 f10206e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public um.c f10207h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f10208i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f10209j;

    public g0(Continuation continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f10208i = obj;
        this.f10209j |= Integer.MIN_VALUE;
        return tm.a.w0(null, null, this);
    }
}
