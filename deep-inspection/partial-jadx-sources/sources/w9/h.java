package w9;

import c9.w0;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class h extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public w0 f24953e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f24954h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i f24955i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f24956j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(i iVar, Continuation continuation) {
        super(continuation);
        this.f24955i = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f24954h = obj;
        this.f24956j |= Integer.MIN_VALUE;
        return this.f24955i.f(null, null, null, this);
    }
}
