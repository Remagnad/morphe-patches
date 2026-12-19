package dj;

import com.honeyspace.ui.common.util.GroupTask;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public y f9008e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f9009h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object f9010i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public List f9011j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public List f9012k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Object f9013l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Object f9014m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Object f9015n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public GroupTask f9016o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f9017p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f9018q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public /* synthetic */ Object f9019r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ y f9020s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f9021t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(y yVar, Continuation continuation) {
        super(continuation);
        this.f9020s = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f9019r = obj;
        this.f9021t |= Integer.MIN_VALUE;
        return y.a(this.f9020s, this);
    }
}
