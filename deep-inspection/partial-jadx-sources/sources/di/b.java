package di;

import com.samsung.app.honeyspace.edge.appsedge.app.bnr.AppsEdgeBRReceiver;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AppsEdgeBRReceiver f8875e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f8876h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ArrayList f8877i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f8878j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeBRReceiver f8879k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f8880l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(AppsEdgeBRReceiver appsEdgeBRReceiver, Continuation continuation) {
        super(continuation);
        this.f8879k = appsEdgeBRReceiver;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8878j = obj;
        this.f8880l |= Integer.MIN_VALUE;
        int i6 = AppsEdgeBRReceiver.f7718u;
        return this.f8879k.c(null, this);
    }
}
