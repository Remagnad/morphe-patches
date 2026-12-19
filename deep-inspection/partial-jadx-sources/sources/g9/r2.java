package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class r2 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f11962e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11963h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g1.v f11964i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r2(g1.v vVar, Continuation continuation) {
        super(continuation);
        this.f11964i = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11962e = obj;
        this.f11963h |= Integer.MIN_VALUE;
        return this.f11964i.emit(null, this);
    }
}
