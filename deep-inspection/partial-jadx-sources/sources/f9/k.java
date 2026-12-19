package f9;

import java.util.Collection;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class k extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public l f10588e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Collection f10589h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object f10590i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Object f10591j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Object f10592k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Object f10593l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Object f10594m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Object f10595n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f10596o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public /* synthetic */ Object f10597p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ l f10598q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f10599r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(l lVar, Continuation continuation) {
        super(continuation);
        this.f10598q = lVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f10597p = obj;
        this.f10599r |= Integer.MIN_VALUE;
        return this.f10598q.a(null, 0L, this);
    }
}
