package ka;

import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class i1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16276e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16277h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16277h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i1 i1Var = new i1(this.f16277h, continuation);
        i1Var.f16276e = obj;
        return i1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i1 i1Var = (i1) create((HomeUpDataSource.IconViewData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        i1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HomeUpDataSource.IconViewData iconViewData = (HomeUpDataSource.IconViewData) this.f16276e;
        y1 y1Var = this.f16277h;
        LogTagBuildersKt.info(y1Var, "iconView label : " + iconViewData);
        boolean z2 = iconViewData.getHideLabel() || !iconViewData.getShowAppsLabel();
        ApplistViewModel applistViewModelH = y1Var.h();
        float sizeScale = iconViewData.getSizeScale();
        ha.q qVar = applistViewModelH.A;
        if (qVar != null) {
            qVar.f12999r.setHideLabel(z2);
            Integer num = qVar.f12998q;
            if (num != null) {
                qVar.f12999r.setIconSize((int) (num.intValue() * sizeScale));
            }
            Iterator<T> it = applistViewModelH.C.iterator();
            while (it.hasNext()) {
                IconItem iconItemC = ((ha.e) it.next()).c();
                if (!(iconItemC instanceof IconItem)) {
                    iconItemC = null;
                }
                if (iconItemC != null) {
                    MutableLiveData<IconStyle> style = iconItemC.getStyle();
                    IconStyle iconStyle = qVar.f12999r;
                    style.setValue(iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : 0, (32766 & 2) != 0 ? iconStyle.hideLabel : false, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false));
                }
            }
        }
        return mm.n.f17980a;
    }
}
