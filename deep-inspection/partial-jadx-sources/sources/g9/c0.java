package g9;

import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class c0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f11682e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f11683h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object f11684i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Object f11685j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public List f11686k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Iterator f11687l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public /* synthetic */ Object f11688m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ d0 f11689n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f11690o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c0(d0 d0Var, Continuation continuation) {
        super(continuation);
        this.f11689n = d0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11688m = obj;
        this.f11690o |= Integer.MIN_VALUE;
        return this.f11689n.a(0, this);
    }
}
