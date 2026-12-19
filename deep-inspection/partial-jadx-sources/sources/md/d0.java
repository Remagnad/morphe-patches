package md;

import java.util.Iterator;
import java.util.Set;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public e0 f17757e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Set f17758h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Set f17759i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f17760j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Set f17761k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f17762l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ e0 f17763m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f17764n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(e0 e0Var, Continuation continuation) {
        super(continuation);
        this.f17763m = e0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17762l = obj;
        this.f17764n |= Integer.MIN_VALUE;
        return this.f17763m.a(null, null, null, this);
    }
}
