package g9;

import java.util.Collection;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class o0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c1 f11906e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public v f11907h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Collection f11908i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f11909j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Object f11910k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f11911l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public /* synthetic */ Object f11912m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ c1 f11913n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f11914o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o0(c1 c1Var, Continuation continuation) {
        super(continuation);
        this.f11913n = c1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11912m = obj;
        this.f11914o |= Integer.MIN_VALUE;
        return this.f11913n.j(null, 0, 0, this);
    }
}
