package s9;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class x0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f22334e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f22335h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f22336i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ y0 f22337j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f22338k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x0(y0 y0Var, Continuation continuation) {
        super(continuation);
        this.f22337j = y0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f22336i = obj;
        this.f22338k |= Integer.MIN_VALUE;
        return this.f22337j.c(null, this);
    }
}
