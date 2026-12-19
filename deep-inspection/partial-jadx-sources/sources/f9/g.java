package f9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class g extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public j f10530e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Mutex f10531h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f10532i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f10533j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ j f10534k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f10535l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(j jVar, Continuation continuation) {
        super(continuation);
        this.f10534k = jVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f10533j = obj;
        this.f10535l |= Integer.MIN_VALUE;
        return this.f10534k.b(0, this);
    }
}
