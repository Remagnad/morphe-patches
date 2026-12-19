package gf;

import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import ue.i1;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f12171e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ListExpandContainer f12172h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ef.i f12173i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public f f12174j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public um.a f12175k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public WidgetExpandViewModel f12176l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f12177m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ ef.i f12178n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ ArrayList f12179o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ ListExpandContainer f12180p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ f f12181q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ um.a f12182r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(ef.i iVar, ArrayList arrayList, ListExpandContainer listExpandContainer, f fVar, um.a aVar, Continuation continuation) {
        super(2, continuation);
        this.f12178n = iVar;
        this.f12179o = arrayList;
        this.f12180p = listExpandContainer;
        this.f12181q = fVar;
        this.f12182r = aVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f12178n, this.f12179o, this.f12180p, this.f12181q, this.f12182r, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:22:0x00bf A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:23:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:26:0x00ed A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:27:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:30:0x0132 A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ef.i iVar;
        WidgetExpandViewModel widgetExpandViewModel;
        ArrayList arrayList;
        ListExpandContainer listExpandContainer;
        f fVar;
        um.a aVar;
        Flow flow;
        i1 i1Var;
        um.a aVar2;
        f fVar2;
        ef.i iVar2;
        ListExpandContainer listExpandContainer2;
        ArrayList arrayList2;
        Flow flow2;
        i1 i1Var2;
        um.a aVar3;
        f fVar3;
        ef.i iVar3;
        ListExpandContainer listExpandContainer3;
        ArrayList arrayList3;
        Flow flow3;
        l lVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f12177m;
        if (i6 == 0) {
            uh.a.l0(obj);
            iVar = this.f12178n;
            widgetExpandViewModel = iVar.f9770h;
            if (widgetExpandViewModel != null) {
                arrayList = this.f12179o;
                gi.k.m(arrayList, "widgetData");
                Flow flow4 = FlowKt.flow(new hf.c(arrayList, widgetExpandViewModel, null));
                i1 i1Var3 = new i1(1, arrayList);
                this.f12171e = arrayList;
                ListExpandContainer listExpandContainer4 = this.f12180p;
                this.f12172h = listExpandContainer4;
                this.f12173i = iVar;
                f fVar4 = this.f12181q;
                this.f12174j = fVar4;
                um.a aVar4 = this.f12182r;
                this.f12175k = aVar4;
                this.f12176l = widgetExpandViewModel;
                this.f12177m = 1;
                if (flow4.collect(i1Var3, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                listExpandContainer = listExpandContainer4;
                fVar = fVar4;
                aVar = aVar4;
                widgetExpandViewModel.getClass();
                gi.k.m(arrayList, "widgetData");
                flow = FlowKt.flow(new hf.f(arrayList, widgetExpandViewModel, null));
                i1Var = new i1(2, arrayList);
                this.f12171e = arrayList;
                this.f12172h = listExpandContainer;
                this.f12173i = iVar;
                this.f12174j = fVar;
                this.f12175k = aVar;
                this.f12176l = widgetExpandViewModel;
                this.f12177m = 2;
                if (flow.collect(i1Var, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                aVar2 = aVar;
                fVar2 = fVar;
                iVar2 = iVar;
                listExpandContainer2 = listExpandContainer;
                arrayList2 = arrayList;
                widgetExpandViewModel.getClass();
                gi.k.m(arrayList2, "widgetData");
                flow2 = FlowKt.flow(new hf.b(arrayList2, widgetExpandViewModel, null));
                i1Var2 = new i1(3, arrayList2);
                this.f12171e = arrayList2;
                this.f12172h = listExpandContainer2;
                this.f12173i = iVar2;
                this.f12174j = fVar2;
                this.f12175k = aVar2;
                this.f12176l = widgetExpandViewModel;
                this.f12177m = 3;
                if (flow2.collect(i1Var2, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                aVar3 = aVar2;
                fVar3 = fVar2;
                iVar3 = iVar2;
                ArrayList arrayList4 = arrayList2;
                listExpandContainer3 = listExpandContainer2;
                arrayList3 = arrayList4;
                nm.k.w0(arrayList3, new ma.a0(new ma.a0(new hb.a0(14), 5), 6));
                widgetExpandViewModel.getClass();
                flow3 = FlowKt.flow(new hf.g(arrayList3, widgetExpandViewModel, null));
                lVar = new l(arrayList3, listExpandContainer3, iVar3, fVar3, aVar3);
                this.f12171e = null;
                this.f12172h = null;
                this.f12173i = null;
                this.f12174j = null;
                this.f12175k = null;
                this.f12176l = null;
                this.f12177m = 4;
                if (flow3.collect(lVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else if (i6 == 1) {
            widgetExpandViewModel = this.f12176l;
            aVar = this.f12175k;
            fVar = this.f12174j;
            iVar = this.f12173i;
            listExpandContainer = this.f12172h;
            arrayList = this.f12171e;
            uh.a.l0(obj);
            widgetExpandViewModel.getClass();
            gi.k.m(arrayList, "widgetData");
            flow = FlowKt.flow(new hf.f(arrayList, widgetExpandViewModel, null));
            i1Var = new i1(2, arrayList);
            this.f12171e = arrayList;
            this.f12172h = listExpandContainer;
            this.f12173i = iVar;
            this.f12174j = fVar;
            this.f12175k = aVar;
            this.f12176l = widgetExpandViewModel;
            this.f12177m = 2;
            if (flow.collect(i1Var, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            aVar2 = aVar;
            fVar2 = fVar;
            iVar2 = iVar;
            listExpandContainer2 = listExpandContainer;
            arrayList2 = arrayList;
            widgetExpandViewModel.getClass();
            gi.k.m(arrayList2, "widgetData");
            flow2 = FlowKt.flow(new hf.b(arrayList2, widgetExpandViewModel, null));
            i1Var2 = new i1(3, arrayList2);
            this.f12171e = arrayList2;
            this.f12172h = listExpandContainer2;
            this.f12173i = iVar2;
            this.f12174j = fVar2;
            this.f12175k = aVar2;
            this.f12176l = widgetExpandViewModel;
            this.f12177m = 3;
            if (flow2.collect(i1Var2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            aVar3 = aVar2;
            fVar3 = fVar2;
            iVar3 = iVar2;
            ArrayList arrayList5 = arrayList2;
            listExpandContainer3 = listExpandContainer2;
            arrayList3 = arrayList5;
            nm.k.w0(arrayList3, new ma.a0(new ma.a0(new hb.a0(14), 5), 6));
            widgetExpandViewModel.getClass();
            flow3 = FlowKt.flow(new hf.g(arrayList3, widgetExpandViewModel, null));
            lVar = new l(arrayList3, listExpandContainer3, iVar3, fVar3, aVar3);
            this.f12171e = null;
            this.f12172h = null;
            this.f12173i = null;
            this.f12174j = null;
            this.f12175k = null;
            this.f12176l = null;
            this.f12177m = 4;
            if (flow3.collect(lVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else if (i6 == 2) {
            widgetExpandViewModel = this.f12176l;
            aVar2 = this.f12175k;
            fVar2 = this.f12174j;
            iVar2 = this.f12173i;
            listExpandContainer2 = this.f12172h;
            arrayList2 = this.f12171e;
            uh.a.l0(obj);
            widgetExpandViewModel.getClass();
            gi.k.m(arrayList2, "widgetData");
            flow2 = FlowKt.flow(new hf.b(arrayList2, widgetExpandViewModel, null));
            i1Var2 = new i1(3, arrayList2);
            this.f12171e = arrayList2;
            this.f12172h = listExpandContainer2;
            this.f12173i = iVar2;
            this.f12174j = fVar2;
            this.f12175k = aVar2;
            this.f12176l = widgetExpandViewModel;
            this.f12177m = 3;
            if (flow2.collect(i1Var2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            aVar3 = aVar2;
            fVar3 = fVar2;
            iVar3 = iVar2;
            ArrayList arrayList6 = arrayList2;
            listExpandContainer3 = listExpandContainer2;
            arrayList3 = arrayList6;
            nm.k.w0(arrayList3, new ma.a0(new ma.a0(new hb.a0(14), 5), 6));
            widgetExpandViewModel.getClass();
            flow3 = FlowKt.flow(new hf.g(arrayList3, widgetExpandViewModel, null));
            lVar = new l(arrayList3, listExpandContainer3, iVar3, fVar3, aVar3);
            this.f12171e = null;
            this.f12172h = null;
            this.f12173i = null;
            this.f12174j = null;
            this.f12175k = null;
            this.f12176l = null;
            this.f12177m = 4;
            if (flow3.collect(lVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else if (i6 == 3) {
            widgetExpandViewModel = this.f12176l;
            um.a aVar5 = this.f12175k;
            f fVar5 = this.f12174j;
            ef.i iVar4 = this.f12173i;
            ListExpandContainer listExpandContainer5 = this.f12172h;
            ArrayList arrayList7 = this.f12171e;
            uh.a.l0(obj);
            aVar3 = aVar5;
            fVar3 = fVar5;
            iVar3 = iVar4;
            listExpandContainer3 = listExpandContainer5;
            arrayList3 = arrayList7;
            nm.k.w0(arrayList3, new ma.a0(new ma.a0(new hb.a0(14), 5), 6));
            widgetExpandViewModel.getClass();
            flow3 = FlowKt.flow(new hf.g(arrayList3, widgetExpandViewModel, null));
            lVar = new l(arrayList3, listExpandContainer3, iVar3, fVar3, aVar3);
            this.f12171e = null;
            this.f12172h = null;
            this.f12173i = null;
            this.f12174j = null;
            this.f12175k = null;
            this.f12176l = null;
            this.f12177m = 4;
            if (flow3.collect(lVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 4) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
