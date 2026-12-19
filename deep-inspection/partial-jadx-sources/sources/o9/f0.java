package o9;

import c9.w0;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public g0 f18644e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public w0 f18645h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Mutex f18646i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public k0 f18647j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f18648k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f18649l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ g0 f18650m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f18651n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(g0 g0Var, Continuation continuation) {
        super(continuation);
        this.f18650m = g0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f18649l = obj;
        this.f18651n |= Integer.MIN_VALUE;
        return this.f18650m.emit(null, this);
    }
}
