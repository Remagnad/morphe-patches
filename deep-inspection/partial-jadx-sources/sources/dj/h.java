package dj;

import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item;
import java.util.Collection;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f8976e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f8977h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public i f8978i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ i f8979j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public FlowCollector f8980k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Collection f8981l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Iterator f8982m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Collection f8983n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Item f8984o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(i iVar, Continuation continuation) {
        super(continuation);
        this.f8979j = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8976e = obj;
        this.f8977h |= Integer.MIN_VALUE;
        return this.f8979j.emit(null, this);
    }
}
