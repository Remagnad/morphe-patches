package s9;

import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i0 f22146e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public c9.w0 f22147h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f22148i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f22149j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f22150k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ArrayList f22151l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public /* synthetic */ Object f22152m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ i0 f22153n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f22154o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(i0 i0Var, Continuation continuation) {
        super(continuation);
        this.f22153n = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f22152m = obj;
        this.f22154o |= Integer.MIN_VALUE;
        return this.f22153n.i(null, this);
    }
}
