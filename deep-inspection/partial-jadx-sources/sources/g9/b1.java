package g9;

import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class b1 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c9.w0 f11657e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ArrayList f11658h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f11659i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ c1 f11660j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f11661k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b1(c1 c1Var, Continuation continuation) {
        super(continuation);
        this.f11660j = c1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11659i = obj;
        this.f11661k |= Integer.MIN_VALUE;
        return this.f11660j.g(null, this);
    }
}
