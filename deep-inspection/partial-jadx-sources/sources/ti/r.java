package ti;

import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public w f23189e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f23190h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ArrayList f23191i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f23192j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f23193k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ w f23194l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f23195m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(w wVar, Continuation continuation) {
        super(continuation);
        this.f23194l = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f23193k = obj;
        this.f23195m |= Integer.MIN_VALUE;
        return w.b(this.f23194l, null, this);
    }
}
