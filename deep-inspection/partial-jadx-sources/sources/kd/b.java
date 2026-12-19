package kd;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public d f16446e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f16447h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f16448i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f16449j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ d f16450k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f16451l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(d dVar, Continuation continuation) {
        super(continuation);
        this.f16450k = dVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f16449j = obj;
        this.f16451l |= Integer.MIN_VALUE;
        return this.f16450k.b(false, false, 0, this);
    }
}
