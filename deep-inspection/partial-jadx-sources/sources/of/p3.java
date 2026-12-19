package of;

import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class p3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19220e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19221h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p3(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19221h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p3 p3Var = new p3(this.f19221h, continuation);
        p3Var.f19220e = obj;
        return p3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        p3 p3Var = (p3) create((HomeUpDataSource.IconViewData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        p3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HomeUpDataSource.IconViewData iconViewData = (HomeUpDataSource.IconViewData) this.f19220e;
        b5 b5Var = this.f19221h;
        LogTagBuildersKt.info(b5Var, "iconView label : " + iconViewData);
        boolean z2 = iconViewData.getHideLabel() || !iconViewData.getShowHomeLabel();
        WorkspaceViewModel workspaceViewModelK = b5Var.k();
        float sizeScale = iconViewData.getSizeScale();
        lf.s sVar = workspaceViewModelK.X;
        if (sVar != null) {
            sVar.f17052p.setHideLabel(z2);
            Integer num = sVar.f17053q;
            if (num != null) {
                sVar.f17052p.setIconSize((int) (num.intValue() * sizeScale));
            }
            Iterator<T> it = workspaceViewModelK.f7578e0.iterator();
            while (it.hasNext()) {
                BaseItem item = ((lf.i0) it.next()).getItem();
                IconItem iconItem = item instanceof IconItem ? (IconItem) item : null;
                if (iconItem != null) {
                    MutableLiveData<IconStyle> style = iconItem.getStyle();
                    IconStyle iconStyle = sVar.f17052p;
                    style.setValue(iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : 0, (32766 & 2) != 0 ? iconStyle.hideLabel : false, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false));
                }
            }
        }
        return mm.n.f17980a;
    }
}
