package g1;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.CompletableDeferred;

/* JADX INFO: loaded from: classes.dex */
public final class z extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f11549e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public k0 f11550h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CompletableDeferred f11551i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f11552j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ k0 f11553k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f11554l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(k0 k0Var, Continuation continuation) {
        super(continuation);
        this.f11553k = k0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11552j = obj;
        this.f11554l |= Integer.MIN_VALUE;
        return k0.b(this.f11553k, null, this);
    }
}
