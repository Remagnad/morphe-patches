package pb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.history.viewmodel.HistoryViewModel;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import mm.n;
import nm.m;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19953e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HistoryViewModel f19954h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ long f19955i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ String f19956j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(HistoryViewModel historyViewModel, long j10, String str, Continuation continuation) {
        super(2, continuation);
        this.f19954h = historyViewModel;
        this.f19955i = j10;
        this.f19956j = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j(this.f19954h, this.f19955i, this.f19956j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0087 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:35:0x00a4 A[Catch: all -> 0x011a, TryCatch #0 {, blocks: (B:32:0x008f, B:33:0x009e, B:35:0x00a4, B:37:0x00b0, B:39:0x00cc, B:40:0x00d2, B:41:0x00e0, B:42:0x00e7, B:44:0x00ed, B:46:0x00f5, B:47:0x00fb, B:48:0x00fe, B:49:0x00ff), top: B:59:0x008f }] */
    /* JADX WARN: Code duplicated, block: B:44:0x00ed A[Catch: all -> 0x011a, TryCatch #0 {, blocks: (B:32:0x008f, B:33:0x009e, B:35:0x00a4, B:37:0x00b0, B:39:0x00cc, B:40:0x00d2, B:41:0x00e0, B:42:0x00e7, B:44:0x00ed, B:46:0x00f5, B:47:0x00fb, B:48:0x00fe, B:49:0x00ff), top: B:59:0x008f }] */
    /* JADX WARN: Code duplicated, block: B:46:0x00f5 A[Catch: all -> 0x011a, LOOP:1: B:42:0x00e7->B:46:0x00f5, LOOP_END, TryCatch #0 {, blocks: (B:32:0x008f, B:33:0x009e, B:35:0x00a4, B:37:0x00b0, B:39:0x00cc, B:40:0x00d2, B:41:0x00e0, B:42:0x00e7, B:44:0x00ed, B:46:0x00f5, B:47:0x00fb, B:48:0x00fe, B:49:0x00ff), top: B:59:0x008f }] */
    /* JADX WARN: Code duplicated, block: B:53:0x0116 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:59:0x008f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:61:0x00b0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:62:0x00d2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:63:0x00cc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:65:0x009e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:69:0x00fb A[SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Integer num;
        List<lb.a> list;
        HistoryViewModel historyViewModel;
        List listW0;
        int i6;
        CoroutineDispatcher coroutineDispatcher;
        i iVar;
        int i10;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = this.f19953e;
        if (i11 != 0) {
            if (i11 == 1) {
                uh.a.l0(obj);
            } else if (i11 == 2) {
                uh.a.l0(obj);
                num = (Integer) this.f19954h.F.getValue();
                if (num == null || num.intValue() != 1) {
                    return n.f17980a;
                }
                HistoryViewModel historyViewModel2 = this.f19954h;
                this.f19953e = 3;
                obj = ((jb.d) historyViewModel2.f6853k).e(this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                list = (List) obj;
                historyViewModel = this.f19954h;
                synchronized (historyViewModel.f6864v) {
                    listW0 = m.W0(historyViewModel.f6864v);
                    historyViewModel.f6864v.clear();
                    for (lb.a aVar : list) {
                        if (!HistoryViewModel.a(historyViewModel, aVar)) {
                            LogTagBuildersKt.info(historyViewModel, "loadItem : " + aVar.f16823h);
                            if (listW0.contains(aVar)) {
                                historyViewModel.f6864v.add(listW0.get(listW0.indexOf(aVar)));
                            } else {
                                historyViewModel.f6864v.add(aVar);
                            }
                        }
                    }
                    ArrayList arrayList = historyViewModel.f6864v;
                    i6 = 0;
                    for (Object obj2 : arrayList) {
                        i10 = i6 + 1;
                        if (i6 < 0) {
                            uh.a.k0();
                            throw null;
                        }
                        ((lb.a) obj2).f16824i = i6;
                        i6 = i10;
                    }
                    m.G0(arrayList);
                    HistoryViewModel historyViewModel3 = this.f19954h;
                    coroutineDispatcher = historyViewModel3.f6851i;
                    iVar = new i(historyViewModel3, this.f19956j, null);
                    this.f19953e = 4;
                    if (BuildersKt.withContext(coroutineDispatcher, iVar, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else if (i11 == 3) {
                uh.a.l0(obj);
                list = (List) obj;
                historyViewModel = this.f19954h;
                synchronized (historyViewModel.f6864v) {
                    listW0 = m.W0(historyViewModel.f6864v);
                    historyViewModel.f6864v.clear();
                    while (r11.hasNext()) {
                        if (!HistoryViewModel.a(historyViewModel, aVar)) {
                            LogTagBuildersKt.info(historyViewModel, "loadItem : " + aVar.f16823h);
                            if (listW0.contains(aVar)) {
                                historyViewModel.f6864v.add(aVar);
                            } else {
                                historyViewModel.f6864v.add(listW0.get(listW0.indexOf(aVar)));
                            }
                        }
                    }
                    ArrayList arrayList2 = historyViewModel.f6864v;
                    i6 = 0;
                    while (r1.hasNext()) {
                        i10 = i6 + 1;
                        if (i6 < 0) {
                            uh.a.k0();
                            throw null;
                        }
                        ((lb.a) obj2).f16824i = i6;
                        i6 = i10;
                    }
                    m.G0(arrayList2);
                }
                HistoryViewModel historyViewModel4 = this.f19954h;
                coroutineDispatcher = historyViewModel4.f6851i;
                iVar = new i(historyViewModel4, this.f19956j, null);
                this.f19953e = 4;
                if (BuildersKt.withContext(coroutineDispatcher, iVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i11 != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
        uh.a.l0(obj);
        LogTagBuildersKt.info(this.f19954h, "loadItems() called - " + this.f19955i);
        HistoryViewModel historyViewModel5 = this.f19954h;
        CoroutineDispatcher coroutineDispatcher2 = historyViewModel5.f6851i;
        h hVar = new h(historyViewModel5, null);
        this.f19953e = 1;
        if (BuildersKt.withContext(coroutineDispatcher2, hVar, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        long j10 = this.f19955i;
        this.f19953e = 2;
        if (DelayKt.delay(j10, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        num = (Integer) this.f19954h.F.getValue();
        if (num == null) {
            HistoryViewModel historyViewModel6 = this.f19954h;
            this.f19953e = 3;
            obj = ((jb.d) historyViewModel6.f6853k).e(this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            list = (List) obj;
            historyViewModel = this.f19954h;
            synchronized (historyViewModel.f6864v) {
                listW0 = m.W0(historyViewModel.f6864v);
                historyViewModel.f6864v.clear();
                while (r11.hasNext()) {
                    if (!HistoryViewModel.a(historyViewModel, aVar)) {
                        LogTagBuildersKt.info(historyViewModel, "loadItem : " + aVar.f16823h);
                        if (listW0.contains(aVar)) {
                            historyViewModel.f6864v.add(aVar);
                        } else {
                            historyViewModel.f6864v.add(listW0.get(listW0.indexOf(aVar)));
                        }
                    }
                }
                ArrayList arrayList3 = historyViewModel.f6864v;
                i6 = 0;
                while (r1.hasNext()) {
                    i10 = i6 + 1;
                    if (i6 < 0) {
                        uh.a.k0();
                        throw null;
                    }
                    ((lb.a) obj2).f16824i = i6;
                    i6 = i10;
                }
                m.G0(arrayList3);
                HistoryViewModel historyViewModel7 = this.f19954h;
                coroutineDispatcher = historyViewModel7.f6851i;
                iVar = new i(historyViewModel7, this.f19956j, null);
                this.f19953e = 4;
                if (BuildersKt.withContext(coroutineDispatcher, iVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return n.f17980a;
            }
        }
        return n.f17980a;
    }
}
