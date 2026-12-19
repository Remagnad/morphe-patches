package gf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.ui.common.data.WidgetListOption;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f12203e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ a0 f12204h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(a0 a0Var, Continuation continuation) {
        super(2, continuation);
        this.f12204h = a0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        v vVar = new v(this.f12204h, continuation);
        vVar.f12203e = ((Boolean) obj).booleanValue();
        return vVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((v) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        h hVar;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f12203e;
        a0 a0Var = this.f12204h;
        LogTagBuildersKt.info(a0Var, "observeSuggestionLoading ? " + z2);
        mm.n nVar = mm.n.f17980a;
        if (z2) {
            return nVar;
        }
        WidgetListViewModel widgetListViewModelC = a0Var.c();
        WidgetListOption widgetListOption = widgetListViewModelC.f7434o;
        Object obj2 = null;
        if ((widgetListOption != null ? widgetListOption.getSearchModeText() : null) == null) {
            ArrayList arrayList = (ArrayList) widgetListViewModelC.w.getValue();
            if (arrayList != null) {
                a0Var.b(arrayList);
                WidgetListOption widgetListOption2 = widgetListViewModelC.f7434o;
                if ((widgetListOption2 != null ? widgetListOption2.getExpandComponentKey() : null) == null && widgetListViewModelC.I && (hVar = a0Var.f12130n) != null) {
                    for (Object obj3 : arrayList) {
                        if (gi.k.d(((WidgetListData) obj3).getComponentKey().getPackageName(), BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_SUGGESTION)) {
                            obj2 = obj3;
                            break;
                        }
                    }
                    hVar.c((WidgetListData) obj2, a0Var.c());
                }
            }
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(a0Var.getHoneyScreenManager(), widgetListViewModelC.f7433n, 0.0f, true, false, false, false, false, 0L, 0.0f, 506, null);
        }
        return nVar;
    }
}
