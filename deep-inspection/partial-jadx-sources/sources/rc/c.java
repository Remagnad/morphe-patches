package rc;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public MutableSharedFlow f21609e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f21610h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ a f21611i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f21612j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(a aVar, Continuation continuation) {
        super(continuation);
        this.f21611i = aVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f21610h = obj;
        this.f21612j |= Integer.MIN_VALUE;
        return this.f21611i.a(null, this);
    }
}
