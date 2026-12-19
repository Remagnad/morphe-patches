package o9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class i0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f18666e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Mutex f18667h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public k0 f18668i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f18669j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f18670k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ j0 f18671l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f18672m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i0(j0 j0Var, Continuation continuation) {
        super(continuation);
        this.f18671l = j0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f18670k = obj;
        this.f18672m |= Integer.MIN_VALUE;
        return this.f18671l.emit(null, this);
    }
}
