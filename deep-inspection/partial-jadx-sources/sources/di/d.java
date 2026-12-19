package di;

import com.samsung.app.honeyspace.edge.appsedge.app.bnr.AppsEdgeBRReceiver;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AppsEdgeBRReceiver f8885e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f8886h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeBRReceiver f8887i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f8888j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(AppsEdgeBRReceiver appsEdgeBRReceiver, Continuation continuation) {
        super(continuation);
        this.f8887i = appsEdgeBRReceiver;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8886h = obj;
        this.f8888j |= Integer.MIN_VALUE;
        int i6 = AppsEdgeBRReceiver.f7718u;
        return this.f8887i.e(null, this);
    }
}
