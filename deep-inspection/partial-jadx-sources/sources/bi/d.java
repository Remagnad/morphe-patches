package bi;

import com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeDataProvider;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AppsEdgeDataProvider f3821e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public w f3822h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f3823i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeDataProvider f3824j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f3825k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(AppsEdgeDataProvider appsEdgeDataProvider, Continuation continuation) {
        super(continuation);
        this.f3824j = appsEdgeDataProvider;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f3823i = obj;
        this.f3825k |= Integer.MIN_VALUE;
        return AppsEdgeDataProvider.a(this.f3824j, this);
    }
}
