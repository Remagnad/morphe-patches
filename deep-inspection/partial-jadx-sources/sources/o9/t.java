package o9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class t extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f18727e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Mutex f18728h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public k0 f18729i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f18730j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ u f18731k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f18732l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(u uVar, Continuation continuation) {
        super(continuation);
        this.f18731k = uVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f18730j = obj;
        this.f18732l |= Integer.MIN_VALUE;
        return this.f18731k.a(null, this);
    }
}
