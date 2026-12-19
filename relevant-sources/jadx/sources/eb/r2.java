package eb;

import android.content.Context;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes2.dex */
public final class r2 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final hb.i0 f9545e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyPot f9546h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ShortcutDataSource f9547i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneySystemSource f9548j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f9549k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final fb.e f9550l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final fb.g f9551m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final s2 f9552n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f9553o;

    public r2(Context context, hb.i0 i0Var, HoneyPot honeyPot, ShortcutDataSource shortcutDataSource, HoneySystemSource honeySystemSource, z4.a aVar, a2 a2Var, View view, c2 c2Var) {
        gi.k.m(context, "context");
        gi.k.m(i0Var, "viewModel");
        gi.k.m(honeyPot, "parentHoney");
        this.f9545e = i0Var;
        this.f9546h = honeyPot;
        this.f9547i = shortcutDataSource;
        this.f9548j = honeySystemSource;
        this.f9549k = "OpenFolderIconInflater";
        this.f9552n = new s2(view, i0Var);
        this.f9553o = gi.k.d(honeyPot.getRoot().getType(), HoneyType.OVERLAY_APPS.getType());
        if (i0Var.r0()) {
            this.f9550l = new t5.e(context);
            this.f9551m = new fb.b(context, i0Var);
        } else {
            this.f9550l = new fb.c(i0Var, aVar, new z4.a(3, this));
            this.f9551m = new fb.d(i0Var, a2Var, c2Var);
        }
    }

    public final View a(cb.n nVar) {
        hb.i0 i0Var = this.f9545e;
        IconStyle iconStyle = i0Var.I;
        MutableLiveData<IconStyle> mutableLiveData = new MutableLiveData<>(iconStyle != null ? iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : 0, (32766 & 2) != 0 ? iconStyle.hideLabel : false, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false) : null);
        IconItem iconItemD = nVar.d();
        iconItemD.setStyle(mutableLiveData);
        iconItemD.setMultiSelectMode(i0Var.f13065e0);
        MutableLiveData<Boolean> mutableLiveData2 = i0Var.f0;
        iconItemD.setShowMinusButton(mutableLiveData2);
        int i6 = 1;
        Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this.f9546h, null, HoneyType.APPICON.getType(), nVar.d().getId(), uh.a.Q(nVar.f().getValue(), iconItemD), 1, null);
        if (honeyCreateHoney$default == null) {
            throw new IllegalStateException("HoneyIcon is null...".toString());
        }
        View view = honeyCreateHoney$default.getView();
        if (this.f9553o && IconState.Companion.isPromisedState(nVar.d().getIconState().getValue())) {
            view.setClickable(false);
            view.setEnabled(false);
        }
        view.setOnClickListener(new v1.d(15, this, nVar));
        if (!i0Var.r0() && !i0Var.O0()) {
            view.setOnTouchListener(new androidx.picker.widget.f(i6, this, nVar));
        }
        view.setOnLongClickListener(new t9.i(3, this, nVar));
        if (gi.k.d(mutableLiveData2.getValue(), Boolean.TRUE)) {
            IconView iconView = view instanceof IconView ? (IconView) view : null;
            if (iconView != null) {
                iconView.setMinusButtonCallback(new p8.t(this, view, 8, nVar));
            }
        }
        view.setOnKeyListener(this.f9552n);
        LogTagBuildersKt.info(this, "inflateAndAddAppIcon " + nVar.d().getLabel() + " " + nVar + ".getType()");
        return view;
    }

    public final View b(cb.j jVar) {
        AppItem appItem = jVar.f4430e;
        LogTagBuildersKt.info(this, "inflateAndAddAppIcon " + appItem.getLabel() + " " + jVar + ".getType()");
        View viewA = a(jVar);
        LiveIconSupplier.Companion.attach(appItem, viewA);
        return viewA;
    }

    public final View c(cb.k kVar) {
        LogTagBuildersKt.info(this, "inflateAndAddAppIcon " + kVar.f4433e.getLabel() + " " + kVar + ".getType()");
        View viewA = a(kVar);
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain().getImmediate()), null, null, new p2(kVar, viewA, this, null), 3, null);
        return viewA;
    }

    public final View d(cb.l lVar) {
        View viewA = a(lVar);
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain().getImmediate()), null, null, new q2(lVar, this, viewA, null), 3, null);
        return viewA;
    }

    public final void e(View view, cb.n nVar) {
        LogTagBuildersKt.info(this, "clicked " + nVar.d() + " rank: " + nVar.e());
        boolean zE0 = this.f9545e.e0();
        fb.e eVar = this.f9550l;
        if (!zE0) {
            eVar.a(view, nVar);
            return;
        }
        IconItem iconItemD = nVar.d();
        if (iconItemD instanceof ShortcutItem) {
            eVar.d(view, nVar, new b2(1, this));
        } else if (iconItemD instanceof PairAppsItem) {
            eVar.c(view, nVar, new la.f(2, this, view));
        } else {
            eVar.a(view, nVar);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f9549k;
    }
}
