package md;

import java.util.Iterator;
import java.util.Set;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public n f17802e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Set f17803h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Set f17804i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Set f17805j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Iterator f17806k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Set f17807l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public /* synthetic */ Object f17808m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ n f17809n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f17810o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(n nVar, Continuation continuation) {
        super(continuation);
        this.f17809n = nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17808m = obj;
        this.f17810o |= Integer.MIN_VALUE;
        return this.f17809n.a(null, null, null, this);
    }
}
