package ci;

import android.content.Context;
import com.samsung.app.honeyspace.edge.appsedge.app.addpair.AppsEdgeAddPairReceiver;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AppsEdgeAddPairReceiver f4614e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f4615h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f4616i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Object f4617j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Context f4618k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f4619l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public /* synthetic */ Object f4620m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeAddPairReceiver f4621n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f4622o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(AppsEdgeAddPairReceiver appsEdgeAddPairReceiver, Continuation continuation) {
        super(continuation);
        this.f4621n = appsEdgeAddPairReceiver;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f4620m = obj;
        this.f4622o |= Integer.MIN_VALUE;
        return AppsEdgeAddPairReceiver.b(this.f4621n, null, null, this);
    }
}
