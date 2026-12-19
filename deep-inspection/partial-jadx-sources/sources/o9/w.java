package o9;

import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class w extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k0 f18737e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public g9.v f18738h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Map f18739i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Mutex f18740j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f18741k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f18742l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ k0 f18743m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f18744n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(k0 k0Var, Continuation continuation) {
        super(continuation);
        this.f18743m = k0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f18742l = obj;
        this.f18744n |= Integer.MIN_VALUE;
        return k0.a(this.f18743m, null, null, this);
    }
}
