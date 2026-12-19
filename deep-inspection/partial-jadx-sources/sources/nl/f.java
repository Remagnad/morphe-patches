package nl;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public g f18237e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f18238h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f18239i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ g f18240j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f18241k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(g gVar, Continuation continuation) {
        super(continuation);
        this.f18240j = gVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f18239i = obj;
        this.f18241k |= Integer.MIN_VALUE;
        return this.f18240j.a(false, this);
    }
}
