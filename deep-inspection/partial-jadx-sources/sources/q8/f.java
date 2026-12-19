package q8;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class f extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public g f20811e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f20812h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g f20813i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f20814j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(g gVar, Continuation continuation) {
        super(continuation);
        this.f20813i = gVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f20812h = obj;
        this.f20814j |= Integer.MIN_VALUE;
        return this.f20813i.rebuildComponent(0, this);
    }
}
