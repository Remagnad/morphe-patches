package s9;

import java.util.Collection;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class x extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i0 f22323e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public c9.w0 f22324h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Collection f22325i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f22326j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public c9.i0 f22327k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Collection f22328l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f22329m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f22330n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public /* synthetic */ Object f22331o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ i0 f22332p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f22333q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(i0 i0Var, Continuation continuation) {
        super(continuation);
        this.f22332p = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f22331o = obj;
        this.f22333q |= Integer.MIN_VALUE;
        return this.f22332p.g(null, this);
    }
}
