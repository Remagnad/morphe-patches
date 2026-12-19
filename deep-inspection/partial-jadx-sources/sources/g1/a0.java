package g1;

import java.io.Serializable;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k0 f11422e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f11423h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Serializable f11424i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Object f11425j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public c0 f11426k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Iterator f11427l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public /* synthetic */ Object f11428m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ k0 f11429n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f11430o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(k0 k0Var, Continuation continuation) {
        super(continuation);
        this.f11429n = k0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11428m = obj;
        this.f11430o |= Integer.MIN_VALUE;
        return this.f11429n.d(this);
    }
}
