package oc;

import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.text.InputFilter;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.TextView;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.ViewModelLazy;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.util.SearchInputFilter;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.honeypots.overlayapps.presentation.OverlayAppsContainer;
import com.honeyspace.ui.honeypots.overlayapps.presentation.OverlayAppsContainerView;
import com.honeyspace.ui.honeypots.overlayapps.viewmodel.OverlayAppsViewModel;
import com.sec.android.app.launcher.R;
import java.util.List;
import javax.inject.Inject;
import kotlin.jvm.internal.a0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends HoneyPot implements View.OnUnhandledKeyEventListener {
    public boolean A;
    public final k B;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySharedData f18903e;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyDataSource f18904h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final BackgroundUtils f18905i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CoverSyncHelper f18906j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final TaskbarUtil f18907k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f18908l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ViewModelLazy f18909m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Honey f18910n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f18911o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int[] f18912p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int[] f18913q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f18914r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f18915s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f18916t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public lc.a f18917u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final boolean f18918v;
    public f w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public e f18919x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public View f18920y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f18921z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public s(Context context, HoneySharedData honeySharedData, HoneyDataSource honeyDataSource, BackgroundUtils backgroundUtils, CoverSyncHelper coverSyncHelper, TaskbarUtil taskbarUtil) {
        super(context, null, 2, null);
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(backgroundUtils, "backgroundUtils");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f18903e = honeySharedData;
        this.f18904h = honeyDataSource;
        this.f18905i = backgroundUtils;
        this.f18906j = coverSyncHelper;
        this.f18907k = taskbarUtil;
        this.f18908l = "OverlayAppsPot";
        r rVar = new r(this);
        this.f18909m = new ViewModelLazy(a0.a(OverlayAppsViewModel.class), new r9.l(this, 14), rVar, null, 8, null);
        this.f18911o = -1;
        this.f18912p = new int[]{0, 0};
        this.f18913q = new int[]{0, 0};
        this.f18918v = Rune.Companion.getSUPPORT_REALTIME_BLUR();
        this.f18921z = true;
        this.A = true;
        this.B = new k(this);
    }

    public static final void a(s sVar) {
        sVar.getClass();
        LogTagBuildersKt.info(sVar, "closeWindow");
        if (sVar.f18914r == 1 && sVar.f18915s) {
            OverlayAppsViewModel overlayAppsViewModelD = sVar.d();
            overlayAppsViewModelD.getClass();
            try {
                overlayAppsViewModelD.f7047e.getContentResolver().call(Uri.parse("content://com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeDataProvider"), "openPanel", (String) null, (Bundle) null);
            } catch (SecurityException e3) {
                LogTagBuildersKt.errorInfo$default((LogTag) overlayAppsViewModelD, (Throwable) e3, false, 2, (Object) null);
            }
        }
        sVar.f18915s = false;
        OverlayAppsHelper.INSTANCE.notifyCloseOverlayApps(sVar.getHoneyPotScope(), sVar.f18903e);
    }

    public static final void b(s sVar, View view, float f10) {
        sVar.getClass();
        Drawable background = view != null ? view.getBackground() : null;
        if (background == null) {
            return;
        }
        background.setAlpha((int) (f10 * 255.0f));
    }

    public final void c() {
        if (this.f18916t) {
            return;
        }
        this.f18916t = true;
        this.f18915s = true;
        Honey honey = this.f18910n;
        if (honey != null) {
            honey.updateData(new HoneyData(this.f18911o, uh.a.O(OverlayAppsHelper.DATA_CANCEL_TO_LOAD), null, null, 12, null));
        }
        e eVar = this.f18919x;
        if (eVar != null) {
            eVar.a(false);
        } else {
            gi.k.Z("overlayAppsAnimator");
            throw null;
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        int i6;
        Flow flowOnEach;
        mc.b bVar;
        View viewInflate = getLayoutInflater().inflate(R.layout.overlay_apps, (ViewGroup) null, false);
        int i10 = lc.a.f16825n;
        lc.a aVar = (lc.a) ViewDataBinding.bind(DataBindingUtil.getDefaultComponent(), viewInflate, R.layout.overlay_apps);
        OverlayAppsViewModel overlayAppsViewModelD = d();
        Context context = getContext();
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isFoldModel()) {
            i6 = 2;
        } else {
            i6 = companion.isTabletModel() ? 3 : 1;
        }
        androidx.recyclerview.widget.t tVar = new androidx.recyclerview.widget.t(context, i6, this.f18906j, this.f18907k);
        if (!gi.k.d(overlayAppsViewModelD.f7058r, tVar)) {
            overlayAppsViewModelD.f7058r = tVar;
        }
        aVar.c(overlayAppsViewModelD);
        this.f18917u = aVar;
        aVar.setLifecycleOwner(this);
        aVar.executePendingBindings();
        lc.a aVar2 = this.f18917u;
        if (aVar2 == null) {
            gi.k.Z("overlayAppsBinding");
            throw null;
        }
        CoroutineScope honeyPotScope = getHoneyPotScope();
        OverlayAppsContainerView overlayAppsContainerView = aVar2.f16830k;
        BuildersKt__Builders_commonKt.launch$default(honeyPotScope, null, null, new l(this, overlayAppsContainerView, null), 3, null);
        overlayAppsContainerView.addOnUnhandledKeyEventListener(this);
        lc.a aVar3 = this.f18917u;
        if (aVar3 == null) {
            gi.k.Z("overlayAppsBinding");
            throw null;
        }
        lc.c cVar = aVar3.f16831l;
        cVar.f16837h.bringToFront();
        ViewGroup.LayoutParams layoutParams = cVar.f16839j.getLayoutParams();
        androidx.recyclerview.widget.t tVar2 = d().f7058r;
        Integer numValueOf = (tVar2 == null || (bVar = (mc.b) tVar2.f3452g) == null) ? null : Integer.valueOf(((mc.a) bVar).f17730f);
        gi.k.j(numValueOf);
        layoutParams.height = numValueOf.intValue();
        SearchInputFilter searchInputFilter = new SearchInputFilter(getContext());
        View.OnFocusChangeListener onFocusChangeListener = new View.OnFocusChangeListener() { // from class: oc.h
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z2) {
                OverlayAppsHelper.INSTANCE.sendSaLoggingForTapSearchBar();
            }
        };
        EditText editText = cVar.f16836e;
        editText.setOnFocusChangeListener(onFocusChangeListener);
        editText.setFilters(new InputFilter[]{searchInputFilter});
        editText.setPrivateImeOptions("disableImage=true;disableSticker=true;disableGifKeyboard=true;disableVoiceInput=true;disableSetting=true");
        FlowKt.launchIn(FlowKt.onEach(d().f7054n, new p(this, null)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(d().f7056p, new q(this, null)), getHoneyPotScope());
        MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f18903e, "ShowNoSearchResult");
        if (event != null && (flowOnEach = FlowKt.onEach(event, new o(this, null))) != null) {
            FlowKt.launchIn(flowOnEach, getHoneyPotScope());
        }
        lc.a aVar4 = this.f18917u;
        if (aVar4 == null) {
            gi.k.Z("overlayAppsBinding");
            throw null;
        }
        TextView textView = aVar4.f16829j;
        gi.k.l(textView, "overlayAppsBinding.noResultTextView");
        textView.setOnTouchListener(new androidx.picker.features.composable.widget.b(8, textView));
        OverlayAppsContainerView overlayAppsContainerView2 = aVar.f16830k;
        overlayAppsContainerView2.setAlpha(0.0f);
        OverlayAppsContainer overlayAppsContainer = aVar.f16827h;
        overlayAppsContainer.setChild(overlayAppsContainerView2);
        overlayAppsContainer.setClose(new hc.c(9, this));
        gi.k.l(viewInflate, "it");
        return viewInflate;
    }

    public final OverlayAppsViewModel d() {
        return (OverlayAppsViewModel) this.f18909m.getValue();
    }

    public final boolean e() {
        GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
        if (globalSettingsDataSource != null) {
            Integer num = (Integer) globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getREDUCE_TRANSPARENCY_ENABLED()).getValue();
            return num != null && num.intValue() == 1;
        }
        gi.k.Z("globalSettingsDataSource");
        throw null;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f18908l;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        super.onDestroy();
        e eVar = this.f18919x;
        if (eVar != null) {
            eVar.f18880e = null;
        } else {
            gi.k.Z("overlayAppsAnimator");
            throw null;
        }
    }

    @Override // android.view.View.OnUnhandledKeyEventListener
    public final boolean onUnhandledKeyEvent(View view, KeyEvent keyEvent) {
        if (keyEvent == null || keyEvent.getKeyCode() != 4 || keyEvent.getAction() != 1) {
            return false;
        }
        c();
        return true;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        f gVar;
        super.onViewCreated();
        LogTagBuildersKt.info(this, "onViewCreated");
        List<Object> data = getHoneyData().getData();
        Object obj = data != null ? data.get(0) : null;
        gi.k.k(obj, "null cannot be cast to non-null type android.content.Intent");
        Intent intent = (Intent) obj;
        if (intent.getIntArrayExtra("buttonPos") != null) {
            int[] intArrayExtra = intent.getIntArrayExtra("buttonPos");
            gi.k.k(intArrayExtra, "null cannot be cast to non-null type kotlin.IntArray");
            this.f18912p = intArrayExtra;
        }
        if (intent.getIntArrayExtra("buttonSize") != null) {
            int[] intArrayExtra2 = intent.getIntArrayExtra("buttonSize");
            gi.k.k(intArrayExtra2, "null cannot be cast to non-null type kotlin.IntArray");
            this.f18913q = intArrayExtra2;
        }
        intent.getIntExtra("tapToSplit", 0);
        this.f18914r = intent.getIntExtra("mode", 0);
        if (this.f18918v) {
            Context context = getContext();
            lc.a aVar = this.f18917u;
            if (aVar == null) {
                gi.k.Z("overlayAppsBinding");
                throw null;
            }
            gVar = new u(context, aVar, e());
        } else {
            Context context2 = getContext();
            BackgroundUtils backgroundUtils = this.f18905i;
            lc.a aVar2 = this.f18917u;
            if (aVar2 == null) {
                gi.k.Z("overlayAppsBinding");
                throw null;
            }
            gVar = new g(context2, backgroundUtils, aVar2, this.f18914r == 1 ? 2226 : 2038, e());
        }
        this.w = gVar;
        lc.a aVar3 = this.f18917u;
        if (aVar3 == null) {
            gi.k.Z("overlayAppsBinding");
            throw null;
        }
        OverlayAppsContainerView overlayAppsContainerView = aVar3.f16830k;
        gi.k.l(overlayAppsContainerView, "overlayAppsBinding.overlayAppsList");
        int[] iArr = this.f18912p;
        int[] iArr2 = this.f18913q;
        CoroutineScope honeyPotScope = getHoneyPotScope();
        k kVar = this.B;
        f fVar = this.w;
        if (fVar == null) {
            gi.k.Z("overlayAppsBlur");
            throw null;
        }
        this.f18919x = new e(overlayAppsContainerView, iArr, iArr2, honeyPotScope, kVar, fVar);
        FlowKt.launchIn(FlowKt.onEach(OverlayAppsHelper.INSTANCE.getAppExecuteNotifyFlow(), new m(this, null)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(d().f7052l, new n(this, null)), getHoneyPotScope());
        e eVar = this.f18919x;
        if (eVar != null) {
            eVar.a(true);
        } else {
            gi.k.Z("overlayAppsAnimator");
            throw null;
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void updateData(HoneyData honeyData) {
        gi.k.m(honeyData, "honeyData");
        List<Object> data = honeyData.getData();
        if (gi.k.d(data != null ? data.get(0) : null, OverlayAppsHelper.DATA_HIDE_BY_TOGGLE)) {
            c();
        }
    }
}
