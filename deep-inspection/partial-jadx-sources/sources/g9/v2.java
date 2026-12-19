package g9;

import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class v2 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c9.w0 f12021e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public c9.w0 f12022h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ArrayList f12023i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f12024j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ x2 f12025k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f12026l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v2(x2 x2Var, Continuation continuation) {
        super(continuation);
        this.f12025k = x2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f12024j = obj;
        this.f12026l |= Integer.MIN_VALUE;
        return this.f12025k.g(null, this);
    }
}
