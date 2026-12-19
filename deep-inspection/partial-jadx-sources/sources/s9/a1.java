package s9;

import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class a1 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public y0 f22091e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f22092h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ArrayList f22093i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f22094j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ b1 f22095k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f22096l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a1(b1 b1Var, Continuation continuation) {
        super(continuation);
        this.f22095k = b1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f22094j = obj;
        this.f22096l |= Integer.MIN_VALUE;
        return this.f22095k.a(null, this);
    }
}
