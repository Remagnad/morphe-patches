package hc;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k f13342e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f13343h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k f13344i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f13345j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(k kVar, Continuation continuation) {
        super(continuation);
        this.f13344i = kVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f13343h = obj;
        this.f13345j |= Integer.MIN_VALUE;
        return this.f13344i.shouldMakeVirtualView(0, this);
    }
}
