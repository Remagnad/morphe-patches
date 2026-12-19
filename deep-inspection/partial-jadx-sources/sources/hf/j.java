package hf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13663e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WidgetListViewModel f13664h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(WidgetListViewModel widgetListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13664h = widgetListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j jVar = new j(this.f13664h, continuation);
        jVar.f13663e = obj;
        return jVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        j jVar = (j) create((Outcome) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        jVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ArrayList arrayList;
        Object next;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Outcome outcome = (Outcome) this.f13663e;
        boolean z2 = outcome instanceof Outcome.Start;
        WidgetListViewModel widgetListViewModel = this.f13664h;
        if (z2) {
            LogTagBuildersKt.info(widgetListViewModel, "start : loadSuggestionWidget");
            widgetListViewModel.f7438s.setValue(Boxing.boxBoolean(true));
        } else if (outcome instanceof Outcome.Success) {
            LogTagBuildersKt.info(widgetListViewModel, "success: loadSuggestionWidget " + widgetListViewModel.f7436q.getValue() + " " + widgetListViewModel.I);
            widgetListViewModel.f7438s.setValue(Boxing.boxBoolean(false));
            if (!((Boolean) widgetListViewModel.f7436q.getValue()).booleanValue() && widgetListViewModel.I && (arrayList = (ArrayList) widgetListViewModel.w.getValue()) != null) {
                Iterator it = arrayList.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!gi.k.d(((WidgetListData) next).getComponentKey().getPackageName(), BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_SUGGESTION));
                WidgetListData widgetListData = (WidgetListData) next;
                if (widgetListData != null) {
                    widgetListViewModel.f7440u.add(0, widgetListData);
                }
            }
        } else if (outcome instanceof Outcome.Progress) {
            LogTagBuildersKt.info(widgetListViewModel, "progress: loadSuggestionWidget");
            WidgetListData widgetListData2 = (WidgetListData) ((Outcome.Progress) outcome).getData();
            if (widgetListData2 != null) {
                if (!widgetListData2.getWidgetData().isEmpty()) {
                    ArrayList arrayList2 = (ArrayList) widgetListViewModel.w.getValue();
                    if (arrayList2 != null) {
                        arrayList2.add(0, widgetListData2);
                    }
                } else {
                    widgetListViewModel.I = false;
                }
            }
        }
        return mm.n.f17980a;
    }
}
