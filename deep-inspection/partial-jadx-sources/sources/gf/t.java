package gf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.common.data.WidgetListOption;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListRecyclerView;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f12199e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ a0 f12200h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(a0 a0Var, Continuation continuation) {
        super(2, continuation);
        this.f12200h = a0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        t tVar = new t(this.f12200h, continuation);
        tVar.f12199e = ((Boolean) obj).booleanValue();
        return tVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ArrayList arrayList;
        WidgetListViewModel widgetListViewModelC;
        WidgetListOption widgetListOption;
        ComponentKey expandComponentKey;
        h hVar;
        Object next;
        h hVar2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f12199e;
        a0 a0Var = this.f12200h;
        LogTagBuildersKt.info(a0Var, "observeLoading ? " + z2);
        mm.n nVar = mm.n.f17980a;
        if (z2) {
            return nVar;
        }
        WidgetListOption widgetListOption2 = a0Var.c().f7434o;
        if ((widgetListOption2 != null ? widgetListOption2.getSearchModeText() : null) == null && (arrayList = (ArrayList) a0Var.c().w.getValue()) != null) {
            h hVar3 = a0Var.f12130n;
            if (hVar3 != null) {
                ArrayList arrayList2 = new ArrayList();
                for (Object obj2 : arrayList) {
                    if (!gi.k.d(((WidgetListData) obj2).getComponentKey().getPackageName(), BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_SUGGESTION)) {
                        arrayList2.add(obj2);
                    }
                }
                hVar3.b().addAll(hVar3.b().size(), arrayList2);
                hVar3.notifyItemRangeInserted(hVar3.b().size(), arrayList2.size());
            } else {
                a0Var.b(arrayList);
            }
            if (!gi.k.d(((WidgetListData) arrayList.get(0)).getComponentKey().getPackageName(), BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_SUGGESTION) && a0Var.c().f7435p && (hVar2 = a0Var.f12130n) != null) {
                hVar2.c((WidgetListData) arrayList.get(0), a0Var.c());
            }
            WidgetListOption widgetListOption3 = a0Var.c().f7434o;
            if (widgetListOption3 != null && widgetListOption3.getExpandComponentKey() != null && (widgetListOption = (widgetListViewModelC = a0Var.c()).f7434o) != null && (expandComponentKey = widgetListOption.getExpandComponentKey()) != null && (hVar = a0Var.f12130n) != null) {
                Iterator it = hVar.b().iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!((WidgetListData) next).getComponentKey().equals(expandComponentKey));
                WidgetListData widgetListData = (WidgetListData) next;
                if (widgetListData != null) {
                    hVar.c(widgetListData, widgetListViewModelC);
                    ListRecyclerView listRecyclerView = a0Var.f12129m;
                    if (listRecyclerView == null) {
                        gi.k.Z("listRecyclerView");
                        throw null;
                    }
                    listRecyclerView.post(new r(a0Var, widgetListViewModelC, 1));
                    WidgetListOption widgetListOption4 = widgetListViewModelC.f7434o;
                    if (widgetListOption4 != null) {
                        widgetListOption4.setExpandComponentKey(null);
                    }
                    LogTagBuildersKt.info(widgetListViewModelC, "scrollToExpandPosition: " + widgetListViewModelC.H);
                }
            }
        }
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(a0Var.getHoneyScreenManager(), a0Var.c().f7433n, 0.0f, true, false, false, false, false, 0L, 0.0f, 506, null);
        return nVar;
    }
}
