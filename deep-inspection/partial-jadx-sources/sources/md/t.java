package md;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public v f17834e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f17835h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f17836i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ v f17837j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f17838k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(v vVar, Continuation continuation) {
        super(continuation);
        this.f17837j = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17836i = obj;
        this.f17838k |= Integer.MIN_VALUE;
        return this.f17837j.b(null, null, this);
    }
}
