package hd;

import android.view.View;
import android.widget.FrameLayout;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.ui.common.data.WidgetListOption;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ StackedWidgetViewModel f13609e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(StackedWidgetViewModel stackedWidgetViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13609e = stackedWidgetViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j(this.f13609e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        j jVar = (j) create((CoroutineScope) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        jVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        StackedWidgetViewModel stackedWidgetViewModel = this.f13609e;
        cd.g gVar = stackedWidgetViewModel.f7146s;
        if (gVar != null) {
            Honey parent = stackedWidgetViewModel.p().getParent();
            Honey root = parent != null ? parent.getRoot() : null;
            gi.k.k(root, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot");
            HoneyPot honeyPot = (HoneyPot) root;
            String type = HoneyType.WIDGETLIST.getType();
            int[] iArr = {gVar.f4546b, gVar.f4547c};
            HomeScreen.EditStackWidgetList editStackWidgetList = HomeScreen.EditStackWidgetList.INSTANCE;
            MutableSharedFlow mutableSharedFlow = stackedWidgetViewModel.f7142o;
            if (mutableSharedFlow == null) {
                gi.k.Z("addItemToStackedWidgetFlow");
                throw null;
            }
            Honey honeyCreateHoney$default = HoneyPot.createHoney$default(honeyPot, null, type, 0, uh.a.O(new WidgetListOption(null, iArr, editStackWidgetList, false, null, mutableSharedFlow, stackedWidgetViewModel.f7145r, null, null, HttpStatusCodes.STATUS_CODE_UNAUTHORIZED, null)), 5, null);
            if (honeyCreateHoney$default != null) {
                FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
                View rootView = honeyPot.getRootView();
                if (rootView != null) {
                    ViewExtensionKt.addView(rootView, honeyCreateHoney$default.getView(), layoutParams);
                }
            }
        }
        return n.f17980a;
    }
}
