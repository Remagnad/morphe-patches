package f3;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.CompletableJob;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public d0 f10195e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public CompletableJob f10196h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f10197i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f10198j;

    public f0(Continuation continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f10197i = obj;
        this.f10198j |= Integer.MIN_VALUE;
        return tm.a.s(null, this);
    }
}
