package lj;

import android.content.Context;
import android.util.Log;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.Outcome;
import com.samsung.android.gtscell.data.FieldName;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17147e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f17148h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f17149i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ m f17150j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ String f17151k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(int i6, m mVar, String str, Continuation continuation) {
        super(2, continuation);
        this.f17149i = i6;
        this.f17150j = mVar;
        this.f17151k = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g gVar = new g(this.f17149i, this.f17150j, this.f17151k, continuation);
        gVar.f17148h = obj;
        return gVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:33:0x00a7 A[Catch: e -> 0x00ec, TryCatch #0 {e -> 0x00ec, blocks: (B:31:0x009d, B:33:0x00a7, B:34:0x00ac, B:35:0x00b0, B:37:0x00b6, B:38:0x00c0, B:40:0x00c6, B:44:0x00e4, B:46:0x00e8), top: B:55:0x009d }] */
    /* JADX WARN: Code duplicated, block: B:34:0x00ac A[Catch: e -> 0x00ec, TryCatch #0 {e -> 0x00ec, blocks: (B:31:0x009d, B:33:0x00a7, B:34:0x00ac, B:35:0x00b0, B:37:0x00b6, B:38:0x00c0, B:40:0x00c6, B:44:0x00e4, B:46:0x00e8), top: B:55:0x009d }] */
    /* JADX WARN: Code duplicated, block: B:37:0x00b6 A[Catch: e -> 0x00ec, TryCatch #0 {e -> 0x00ec, blocks: (B:31:0x009d, B:33:0x00a7, B:34:0x00ac, B:35:0x00b0, B:37:0x00b6, B:38:0x00c0, B:40:0x00c6, B:44:0x00e4, B:46:0x00e8), top: B:55:0x009d }] */
    /* JADX WARN: Code duplicated, block: B:40:0x00c6 A[Catch: e -> 0x00ec, TryCatch #0 {e -> 0x00ec, blocks: (B:31:0x009d, B:33:0x00a7, B:34:0x00ac, B:35:0x00b0, B:37:0x00b6, B:38:0x00c0, B:40:0x00c6, B:44:0x00e4, B:46:0x00e8), top: B:55:0x009d }] */
    /* JADX WARN: Code duplicated, block: B:52:0x0116 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:57:0x00e8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:59:0x00b0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:61:0x00e3 A[SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        List arrayList;
        CopyOnWriteArrayList copyOnWriteArrayList;
        Outcome outcomeSuccess;
        ArrayList<pi.f> arrayListV;
        Iterator it;
        Object next;
        AppsEdgeItem appsEdgeItem;
        IconItem item;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17147e;
        String str = this.f17151k;
        m mVar = this.f17150j;
        try {
            if (i6 != 0) {
                if (i6 == 1) {
                    flowCollector = (FlowCollector) this.f17148h;
                    uh.a.l0(obj);
                } else if (i6 == 2) {
                    flowCollector = (FlowCollector) this.f17148h;
                    uh.a.l0(obj);
                    arrayList = (List) obj;
                    Context context = mVar.f17178e;
                    gi.k.m(context, "context");
                    gi.k.m(str, "word");
                    gi.k.m(arrayList, FieldName.ITEMS);
                    copyOnWriteArrayList = new CopyOnWriteArrayList();
                    arrayListV = s.V(context, str);
                    if (arrayListV.isEmpty()) {
                        copyOnWriteArrayList = s.K(str, arrayList);
                    } else {
                        for (pi.f fVar : arrayListV) {
                            it = arrayList.iterator();
                            do {
                                if (!it.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it.next();
                                item = ((AppsEdgeItem) next).getItem();
                                gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                            } while (!s.s(fVar, ((AppItem) item).getComponent()));
                            appsEdgeItem = (AppsEdgeItem) next;
                            if (appsEdgeItem != null) {
                                copyOnWriteArrayList.add(appsEdgeItem);
                            }
                        }
                    }
                    mVar.f17187p = copyOnWriteArrayList;
                    outcomeSuccess = Outcome.Companion.success(copyOnWriteArrayList);
                    this.f17148h = null;
                    this.f17147e = 4;
                    if (flowCollector.emit(outcomeSuccess, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else if (i6 == 3) {
                    flowCollector = (FlowCollector) this.f17148h;
                    uh.a.l0(obj);
                    arrayList = (List) obj;
                    Context context2 = mVar.f17178e;
                    gi.k.m(context2, "context");
                    gi.k.m(str, "word");
                    gi.k.m(arrayList, FieldName.ITEMS);
                    copyOnWriteArrayList = new CopyOnWriteArrayList();
                    arrayListV = s.V(context2, str);
                    if (arrayListV.isEmpty()) {
                        copyOnWriteArrayList = s.K(str, arrayList);
                    } else {
                        while (r3.hasNext()) {
                            it = arrayList.iterator();
                            do {
                                if (!it.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it.next();
                                item = ((AppsEdgeItem) next).getItem();
                                gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                            } while (!s.s(fVar, ((AppItem) item).getComponent()));
                            appsEdgeItem = (AppsEdgeItem) next;
                            if (appsEdgeItem != null) {
                                copyOnWriteArrayList.add(appsEdgeItem);
                            }
                        }
                    }
                    mVar.f17187p = copyOnWriteArrayList;
                    outcomeSuccess = Outcome.Companion.success(copyOnWriteArrayList);
                    this.f17148h = null;
                    this.f17147e = 4;
                    if (flowCollector.emit(outcomeSuccess, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i6 != 4) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                return n.f17980a;
            }
            uh.a.l0(obj);
            FlowCollector flowCollector2 = (FlowCollector) this.f17148h;
            Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
            this.f17148h = flowCollector2;
            this.f17147e = 1;
            if (flowCollector2.emit(outcomeStart$default, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            flowCollector = flowCollector2;
            arrayListV = s.V(context2, str);
            if (arrayListV.isEmpty()) {
                copyOnWriteArrayList = s.K(str, arrayList);
            } else {
                while (r3.hasNext()) {
                    it = arrayList.iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                        item = ((AppsEdgeItem) next).getItem();
                        gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                    } while (!s.s(fVar, ((AppItem) item).getComponent()));
                    appsEdgeItem = (AppsEdgeItem) next;
                    if (appsEdgeItem != null) {
                        copyOnWriteArrayList.add(appsEdgeItem);
                    }
                }
            }
        } catch (pi.e e3) {
            Log.w("AppsEdge.BixbySearchUtils", "getSearchResult : " + e3);
            copyOnWriteArrayList = s.K(str, arrayList);
        }
        int i10 = this.f17149i;
        if (i10 == 0) {
            ArrayList arrayListA = m.a(mVar);
            this.f17148h = flowCollector;
            this.f17147e = 2;
            obj = mVar.e(arrayListA, str, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            arrayList = (List) obj;
        } else if (i10 != 1) {
            arrayList = new ArrayList();
        } else {
            ArrayList arrayListB = m.b(mVar);
            this.f17148h = flowCollector;
            this.f17147e = 3;
            obj = mVar.e(arrayListB, str, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            arrayList = (List) obj;
        }
        Context context3 = mVar.f17178e;
        gi.k.m(context3, "context");
        gi.k.m(str, "word");
        gi.k.m(arrayList, FieldName.ITEMS);
        copyOnWriteArrayList = new CopyOnWriteArrayList();
        mVar.f17187p = copyOnWriteArrayList;
        outcomeSuccess = Outcome.Companion.success(copyOnWriteArrayList);
        this.f17148h = null;
        this.f17147e = 4;
        if (flowCollector.emit(outcomeSuccess, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return n.f17980a;
    }
}
