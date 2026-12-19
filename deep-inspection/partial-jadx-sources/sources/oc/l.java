package oc;

import android.content.Intent;
import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.ui.honeypots.overlayapps.presentation.OverlayAppsContainerView;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ s f18894e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ OverlayAppsContainerView f18895h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(s sVar, OverlayAppsContainerView overlayAppsContainerView, Continuation continuation) {
        super(2, continuation);
        this.f18894e = sVar;
        this.f18895h = overlayAppsContainerView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l(this.f18894e, this.f18895h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l lVar = (l) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        lVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0073  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        String str;
        View view;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        s sVar = this.f18894e;
        HoneyDataSource honeyDataSource = sVar.f18904h;
        HoneyType honeyType = HoneyType.APPLIST;
        List<ItemGroupData> honeyGroupData = honeyDataSource.getHoneyGroupData(honeyType.getType(), sVar.f18906j.getCurrentDisplay(true));
        sVar.f18911o = honeyGroupData.isEmpty() ? -1 : honeyGroupData.get(0).getId();
        OverlayAppsContainerView overlayAppsContainerView = this.f18895h;
        String packageName = overlayAppsContainerView.getContext().getPackageName();
        String type = honeyType.getType();
        int i6 = sVar.f18911o;
        List<Object> data = sVar.getHoneyData().getData();
        View view2 = null;
        Object obj2 = data != null ? data.get(0) : null;
        gi.k.k(obj2, "null cannot be cast to non-null type android.content.Intent");
        int intExtra = ((Intent) obj2).getIntExtra("mode", 0);
        if (intExtra == 0) {
            str = OverlayAppsHelper.DATA_FROM_TASKBAR;
        } else if (intExtra == 1) {
            str = OverlayAppsHelper.DATA_FROM_PANEL;
        } else if (intExtra == 2) {
            str = OverlayAppsHelper.DATA_FROM_RECENT;
        } else if (intExtra != 3) {
            str = OverlayAppsHelper.DATA_FROM_TASKBAR;
        } else {
            str = OverlayAppsHelper.DATA_FROM_MW;
        }
        Honey honeyCreateHoney = sVar.createHoney(packageName, type, i6, uh.a.O(str));
        sVar.f18910n = honeyCreateHoney;
        if (honeyCreateHoney != null && (view = honeyCreateHoney.getView()) != null) {
            View viewFindViewById = view.findViewById(view.getContext().getResources().getIdentifier(view.getContext().getPackageName() + ":id/applist_fast_recycler_view", null, null));
            if (viewFindViewById != null) {
                viewFindViewById.setOnTouchListener(new androidx.picker.features.composable.widget.b(8, viewFindViewById));
            }
            view2 = view;
        }
        sVar.f18920y = view2;
        overlayAppsContainerView.addView(sVar.f18920y, new FrameLayout.LayoutParams(-1, -1));
        return mm.n.f17980a;
    }
}
