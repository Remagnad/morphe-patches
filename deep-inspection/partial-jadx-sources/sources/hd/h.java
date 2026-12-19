package hd;

import android.os.UserHandle;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import g1.r;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13603e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ StackedWidgetViewModel f13604h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f13605i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(StackedWidgetViewModel stackedWidgetViewModel, int i6, Continuation continuation) {
        super(2, continuation);
        this.f13604h = stackedWidgetViewModel;
        this.f13605i = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h hVar = new h(this.f13604h, this.f13605i, continuation);
        hVar.f13603e = obj;
        return hVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h hVar = (h) create((Outcome) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        hVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Outcome outcome = (Outcome) this.f13603e;
        boolean z2 = outcome instanceof Outcome.Start;
        StackedWidgetViewModel stackedWidgetViewModel = this.f13604h;
        if (z2) {
            stackedWidgetViewModel.f7135k.clearJobs();
        } else {
            boolean z3 = outcome instanceof Outcome.Success;
            int i6 = this.f13605i;
            if (z3) {
                nm.k.w0(stackedWidgetViewModel.w, new com.honeyspace.ui.common.widget.c(2, r.f11528n));
                ArrayList arrayList = stackedWidgetViewModel.w;
                LogTagBuildersKt.info(stackedWidgetViewModel, "success " + arrayList);
                stackedWidgetViewModel.f7151y.setValue(Boxing.boxBoolean(true));
                LogTagBuildersKt.info(stackedWidgetViewModel, "ID=" + i6 + " load childItems success. childSize=" + arrayList.size());
                stackedWidgetViewModel.f7135k.runPendingPackageOperation(stackedWidgetViewModel.f7141n, ViewModelKt.getViewModelScope(stackedWidgetViewModel), new g(stackedWidgetViewModel));
            } else if (outcome instanceof Outcome.Failure) {
                stackedWidgetViewModel.f7151y.setValue(Boxing.boxBoolean(true));
                LogTagBuildersKt.info(stackedWidgetViewModel, "ID=" + i6 + " load childItems failed");
            } else if (outcome instanceof Outcome.Progress) {
                ItemData itemData = (ItemData) ((Outcome.Progress) outcome).getData();
                if (itemData != null) {
                    int id2 = itemData.getId();
                    int appWidgetId = itemData.getAppWidgetId();
                    String component = itemData.getComponent();
                    if (component == null) {
                        component = "";
                    }
                    int spanX = itemData.getSpanX();
                    int spanY = itemData.getSpanY();
                    UserHandle userHandleForUid = UserHandle.getUserHandleForUid(itemData.getProfileId());
                    gi.k.l(userHandleForUid, "getUserHandleForUid(item.profileId)");
                    Boxing.boxBoolean(stackedWidgetViewModel.w.add(new cd.e(0, null, new cd.f(id2, appWidgetId, component, spanX, spanY, userHandleForUid, itemData.getRank(), itemData.getRestored(), false, 256))));
                }
            } else {
                boolean z9 = outcome instanceof Outcome.PartialComplete;
            }
        }
        return n.f17980a;
    }
}
