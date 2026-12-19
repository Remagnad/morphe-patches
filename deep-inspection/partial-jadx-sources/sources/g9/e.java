package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public g f11718e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11719h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g f11720i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f11721j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(g gVar, Continuation continuation) {
        super(continuation);
        this.f11720i = gVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11719h = obj;
        this.f11721j |= Integer.MIN_VALUE;
        return this.f11720i.g(null, this);
    }
}
