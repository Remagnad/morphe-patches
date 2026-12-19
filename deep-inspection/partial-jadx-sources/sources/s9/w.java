package s9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class w extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i0 f22313e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public c9.w0 f22314h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f22315i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ i0 f22316j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f22317k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(i0 i0Var, Continuation continuation) {
        super(continuation);
        this.f22316j = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f22315i = obj;
        this.f22317k |= Integer.MIN_VALUE;
        return this.f22316j.f(null, this);
    }
}
