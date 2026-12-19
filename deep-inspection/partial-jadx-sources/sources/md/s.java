package md;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f17831e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ v f17832h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f17833i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(v vVar, Continuation continuation) {
        super(continuation);
        this.f17832h = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17831e = obj;
        this.f17833i |= Integer.MIN_VALUE;
        return this.f17832h.a(null, null, this);
    }
}
