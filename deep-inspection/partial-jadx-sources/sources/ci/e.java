package ci;

import com.samsung.app.honeyspace.edge.appsedge.app.addpair.AppsEdgeAddPairReceiver;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AppsEdgeAddPairReceiver f4626e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f4627h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Item f4628i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f4629j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeAddPairReceiver f4630k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f4631l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(AppsEdgeAddPairReceiver appsEdgeAddPairReceiver, Continuation continuation) {
        super(continuation);
        this.f4630k = appsEdgeAddPairReceiver;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f4629j = obj;
        this.f4631l |= Integer.MIN_VALUE;
        int i6 = AppsEdgeAddPairReceiver.f7713n;
        return this.f4630k.c(null, null, null, this);
    }
}
