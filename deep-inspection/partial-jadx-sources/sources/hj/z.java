package hj;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Bundle;
import android.view.DragEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.PathInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.x1;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.common.utils.IconBaseInfo;
import com.honeyspace.common.utils.KeyguardManagerHelper;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.samsung.android.cocktailbar.SemAbsCocktailLoadablePanel;
import com.samsung.android.gtscell.data.FieldName;
import com.samsung.app.honeyspace.edge.appsedge.common.RoundedCornerLayout;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.common.ui.IconViewContainer;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeGridLayoutManager;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeRecyclerView;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeScrollView;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class z extends SemAbsCocktailLoadablePanel implements LogTag {
    public static final /* synthetic */ int G = 0;
    public boolean A;
    public Job B;
    public final w C;
    public final mm.j D;
    public final mm.j E;
    public final h F;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f13823e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AppsEdgeViewModel f13824h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyPot f13825i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f13826j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneySystemSource f13827k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneySharedData f13828l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f13829m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ej.a f13830n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public View f13831o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public c0 f13832p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public o0 f13833q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public f.o f13834r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public ValueAnimator f13835s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final n0 f13836t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public m0 f13837u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f13838v;
    public final boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f13839x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final boolean f13840y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f13841z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(Context context, HoneySharedData honeySharedData, HoneySystemSource honeySystemSource, HoneyPot honeyPot, AppsEdgeViewModel appsEdgeViewModel, boolean z2) {
        super(context);
        gi.k.m(context, "context");
        gi.k.m(appsEdgeViewModel, "viewModel");
        gi.k.m(honeyPot, "honeyPot");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(honeySharedData, "sharedData");
        this.f13823e = context;
        this.f13824h = appsEdgeViewModel;
        this.f13825i = honeyPot;
        this.f13826j = z2;
        this.f13827k = honeySystemSource;
        this.f13828l = honeySharedData;
        this.f13829m = android.support.v4.media.e.r("AppsEdge", z2 ? "Panel" : "Setting", ".Panel");
        int i6 = 2;
        this.f13835s = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.f13836t = new n0();
        boolean z3 = ki.d.f16552a;
        this.w = zl.b.G();
        this.f13839x = true;
        int i10 = 0;
        this.f13840y = z2 && ModelFeature.Companion.isFoldModel();
        this.C = new w(this);
        this.D = gi.k.G(new d(this, i6));
        this.E = gi.k.G(new d(this, i10));
        this.F = new h(this);
    }

    public static final void a(z zVar, AppsEdgeRecyclerView appsEdgeRecyclerView, int i6) {
        if (!((AccessibilityUtils) zVar.E.getValue()).isScreenReaderEnabled() || appsEdgeRecyclerView == null) {
            return;
        }
        appsEdgeRecyclerView.announceForAccessibility(zVar.f13823e.getString(i6));
    }

    public static final void b(z zVar, AppsEdgeItem appsEdgeItem) {
        if (zVar.f13826j || !(appsEdgeItem.getItem() instanceof AppItem)) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(zVar.f13825i.getHoneyPotScope(), null, null, new i(zVar, appsEdgeItem, null), 3, null);
    }

    public static final void c(z zVar, boolean z2) {
        Iterator it = ((Iterable) zVar.f13824h.J.getValue()).iterator();
        while (it.hasNext()) {
            ((AppsEdgeItem) it.next()).getItem().getShowMinusButton().setValue(Boolean.valueOf(z2));
        }
        m0 m0Var = zVar.f13837u;
        if (m0Var == null) {
            gi.k.Z("favoriteAdapter");
            throw null;
        }
        m0Var.b(null);
        m0 m0Var2 = zVar.f13837u;
        if (m0Var2 != null) {
            m0Var2.b((List) zVar.f13824h.J.getValue());
        } else {
            gi.k.Z("favoriteAdapter");
            throw null;
        }
    }

    public static final void d(z zVar, int i6) {
        int width;
        int height;
        Integer num;
        yi.i iVarF = zVar.f(i6);
        if (iVarF != null) {
            if (zVar.w) {
                if (zVar.f13826j) {
                    AppsEdgeViewModel appsEdgeViewModel = zVar.f13824h;
                    Context context = appsEdgeViewModel.f7767e;
                    width = appsEdgeViewModel.f7776p.c(context.getResources().getDimensionPixelSize(R.dimen.edge_panel_width), true);
                    if (((Number) appsEdgeViewModel.f7784y.getValue()).intValue() == 1) {
                        width = (int) context.getResources().getFraction(R.fraction.panel_single_column_width, width, 1);
                    }
                    AppsEdgeViewModel appsEdgeViewModel2 = zVar.f13824h;
                    height = appsEdgeViewModel2.f7776p.a(appsEdgeViewModel2.f7767e.getResources().getDimensionPixelSize(R.dimen.edge_panel_height), true);
                } else {
                    View view = zVar.f13831o;
                    width = view != null ? view.getWidth() : 0;
                    View view2 = zVar.f13831o;
                    height = view2 != null ? view2.getHeight() : 0;
                }
                int[] iArr = new int[2];
                View view3 = zVar.f13831o;
                if (view3 != null) {
                    view3.getLocationOnScreen(iArr);
                }
                int width2 = (zVar.f13826j && (num = (Integer) ((GlobalSettingsDataSource) zVar.D.getValue()).get(ki.a.f16540a).getValue()) != null && num.intValue() == 0) ? iArr[0] : (zVar.h().getWidth() - iArr[0]) - width;
                int height2 = (zVar.h().getHeight() - iArr[1]) - height;
                Point point = gi.n.f12250a;
                gi.n.f12250a = new Point(width2, height2);
            }
            eb.o0.x(iVarF, 0, null, false, 15);
        }
    }

    public static final void e(z zVar, boolean z2) {
        ej.a aVar = zVar.f13830n;
        if (aVar != null) {
            AppsEdgeScrollView appsEdgeScrollView = aVar.f9850i;
            ViewGroup.LayoutParams layoutParams = appsEdgeScrollView.getLayoutParams();
            LinearLayout.LayoutParams layoutParams2 = layoutParams instanceof LinearLayout.LayoutParams ? (LinearLayout.LayoutParams) layoutParams : null;
            if (layoutParams2 != null) {
                if (z2) {
                    layoutParams2.gravity = 48;
                    layoutParams2.topMargin = (aVar.f9849h.getHeight() - appsEdgeScrollView.getHeight()) / 2;
                } else {
                    layoutParams2.gravity = 17;
                    layoutParams2.topMargin = 0;
                }
            }
        }
    }

    public final yi.i f(int i6) {
        Object next;
        Iterator<T> it = this.f13825i.getHoneys().iterator();
        while (it.hasNext()) {
            next = it.next();
            Honey honey = (Honey) next;
            if (gi.k.d(honey.getType(), HoneyType.EDGE_FOLDER.getType()) && (honey instanceof yi.i) && i6 == ((yi.i) honey).getHoneyData().getId()) {
                return (yi.i) next;
            }
        }
        next = null;
        return (yi.i) next;
    }

    public final List g() {
        AppsEdgeRecyclerView appsEdgeRecyclerView;
        AppsEdgeRecyclerView appsEdgeRecyclerView2;
        ArrayList arrayList = new ArrayList();
        ej.a aVar = this.f13830n;
        if (aVar != null && (appsEdgeRecyclerView2 = aVar.f9854m) != null) {
            Iterator it = k9.a.B(appsEdgeRecyclerView2).iterator();
            while (it.hasNext()) {
                Object tag = ((View) it.next()).getTag();
                AppsEdgeItem appsEdgeItem = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
                if (appsEdgeItem != null) {
                    arrayList.add(appsEdgeItem);
                }
            }
        }
        ej.a aVar2 = this.f13830n;
        if (aVar2 != null && (appsEdgeRecyclerView = aVar2.f9858q) != null) {
            Iterator it2 = k9.a.B(appsEdgeRecyclerView).iterator();
            while (it2.hasNext()) {
                Object tag2 = ((View) it2.next()).getTag();
                AppsEdgeItem appsEdgeItem2 = tag2 instanceof AppsEdgeItem ? (AppsEdgeItem) tag2 : null;
                if (appsEdgeItem2 != null) {
                    arrayList.add(appsEdgeItem2);
                }
            }
        }
        return nm.m.W0(arrayList);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13829m;
    }

    public final View getView() {
        LogTagBuildersKt.info(this, "getView");
        return this.f13831o;
    }

    public final WindowBounds h() {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.f13823e), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(this.f13823e);
    }

    public final void i(int i6) {
        ej.a aVar;
        AppsEdgeScrollView appsEdgeScrollView;
        int scrollY;
        AppsEdgeScrollView appsEdgeScrollView2;
        int iP = this.f13824h.p();
        ej.a aVar2 = this.f13830n;
        Integer numValueOf = (aVar2 == null || (appsEdgeScrollView2 = aVar2.f9850i) == null) ? null : Integer.valueOf(appsEdgeScrollView2.getScrollY());
        StringBuilder sbS = android.support.v4.media.e.s("scroll : direction=", i6, " scrollHeight=", iP, " scrollY=");
        sbS.append(numValueOf);
        LogTagBuildersKt.info(this, sbS.toString());
        Job job = this.B;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        if (i6 == 0 || (aVar = this.f13830n) == null || (appsEdgeScrollView = aVar.f9850i) == null) {
            return;
        }
        int i10 = 30;
        if (i6 == 2) {
            scrollY = (this.f13824h.p() - appsEdgeScrollView.getScrollY()) / 30;
        } else {
            scrollY = (appsEdgeScrollView.getScrollY() + 30) / 30;
            i10 = -30;
        }
        this.B = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(appsEdgeScrollView), null, null, new x(scrollY, appsEdgeScrollView, i10, null), 3, null);
    }

    public final void j(final int i6, boolean z2) {
        int i10 = 1;
        final int iL = this.f13824h.l(!this.f13826j);
        final float fraction = this.f13823e.getResources().getFraction(R.fraction.panel_shrinking_width, iL, 1);
        if (this.f13835s.isRunning()) {
            this.f13835s.cancel();
        }
        View view = this.f13831o;
        ViewGroup.LayoutParams layoutParams = view != null ? view.getLayoutParams() : null;
        FrameLayout.LayoutParams layoutParams2 = layoutParams instanceof FrameLayout.LayoutParams ? (FrameLayout.LayoutParams) layoutParams : null;
        if (layoutParams2 != null) {
            AppsEdgeViewModel appsEdgeViewModel = this.f13824h;
            appsEdgeViewModel.getClass();
            Object value = appsEdgeViewModel.f7769i.get(ki.a.f16540a).getValue();
            gi.k.j(value);
            layoutParams2.gravity = ((Number) value).intValue() == 1 ? 8388613 : 8388611;
        }
        if (z2) {
            final ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            valueAnimatorOfFloat.setInterpolator(new PathInterpolator(0.33f, 0.0f, 0.4f, 1.0f));
            valueAnimatorOfFloat.setDuration(300L);
            valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: hj.b
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    z zVar = this;
                    gi.k.m(zVar, "this$0");
                    gi.k.m(valueAnimator, "it");
                    int i11 = i6;
                    ValueAnimator valueAnimator2 = valueAnimatorOfFloat;
                    float animatedFraction = i11 == 1 ? valueAnimator2.getAnimatedFraction() : ExtensionFloat.INSTANCE.comp(valueAnimator2.getAnimatedFraction());
                    View view2 = zVar.f13831o;
                    ViewGroup.LayoutParams layoutParams3 = view2 != null ? view2.getLayoutParams() : null;
                    if (layoutParams3 != null) {
                        layoutParams3.width = iL - ((int) (fraction * animatedFraction));
                    }
                    View view3 = zVar.f13831o;
                    if (view3 != null) {
                        view3.requestLayout();
                    }
                    if (i11 == 2) {
                        float animatedFraction2 = valueAnimator2.getAnimatedFraction();
                        ej.a aVar = zVar.f13830n;
                        AppsEdgeRecyclerView appsEdgeRecyclerView = aVar != null ? aVar.f9858q : null;
                        if (appsEdgeRecyclerView != null) {
                            appsEdgeRecyclerView.setAlpha(animatedFraction2);
                        }
                        ej.a aVar2 = zVar.f13830n;
                        AppsEdgeRecyclerView appsEdgeRecyclerView2 = aVar2 != null ? aVar2.f9854m : null;
                        if (appsEdgeRecyclerView2 == null) {
                            return;
                        }
                        appsEdgeRecyclerView2.setAlpha(animatedFraction2);
                    }
                }
            });
            valueAnimatorOfFloat.addListener(new y(this, 2));
            valueAnimatorOfFloat.addListener(new y(this, i10));
            valueAnimatorOfFloat.addListener(new y(this, 0));
            this.f13835s = valueAnimatorOfFloat;
            valueAnimatorOfFloat.start();
            return;
        }
        if (z2) {
            return;
        }
        gi.m mVar = this.f13824h.f7771k;
        mVar.getClass();
        LogTagBuildersKt.info(mVar, "stopResizePanelViewDown");
        mVar.a("stopResizePanelViewDown");
        View view2 = this.f13831o;
        ViewGroup.LayoutParams layoutParams3 = view2 != null ? view2.getLayoutParams() : null;
        if (layoutParams3 != null) {
            layoutParams3.width = i6 == 1 ? this.f13824h.l(!this.f13826j) - ((int) fraction) : this.f13824h.l(!this.f13826j);
        }
        View view3 = this.f13831o;
        if (view3 != null) {
            view3.requestLayout();
        }
    }

    public final void onConfigurationChanged(Configuration configuration, Bundle bundle) {
        yi.i iVarF;
        gi.k.m(configuration, FieldName.CONFIG);
        LogTagBuildersKt.info(this, "onConfigurationChanged : " + configuration);
        super.onConfigurationChanged(configuration, bundle);
        h().update(this.f13823e);
        boolean z2 = ki.c.f16551a;
        if (ki.b.c()) {
            IconBaseInfo.INSTANCE.updateHoneySpaceIconTextRatio(this.f13823e);
            m0 m0Var = this.f13837u;
            if (m0Var == null) {
                gi.k.Z("favoriteAdapter");
                throw null;
            }
            List<AppsEdgeItem> listA = m0Var.a();
            gi.k.l(listA, "favoriteAdapter.currentList");
            for (AppsEdgeItem appsEdgeItem : listA) {
                if (gi.k.d(appsEdgeItem.getType(), ItemType.FOLDER.getValue()) && (iVarF = f(appsEdgeItem.getItem().getId())) != null) {
                    iVarF.n().B1(configuration);
                    iVarF.n().A1();
                }
            }
            this.f13824h.z();
        }
    }

    public final void onCreate() {
        RoundedCornerLayout roundedCornerLayout;
        int i6;
        Flow flowOnEach;
        Flow flowOnEach2;
        LogTagBuildersKt.info(this, "onCreate");
        IconBaseInfo iconBaseInfo = IconBaseInfo.INSTANCE;
        iconBaseInfo.updateHoneySpaceIconDensity(this.f13823e);
        iconBaseInfo.updateHoneySpaceIconTextRatio(this.f13823e);
        h().update(this.f13823e);
        this.f13824h.f7781u.setValue(Boolean.valueOf(this.f13826j));
        AppsEdgeViewModel appsEdgeViewModel = this.f13824h;
        w wVar = this.C;
        appsEdgeViewModel.getClass();
        gi.k.m(wVar, "<set-?>");
        appsEdgeViewModel.f7782v = wVar;
        AppsEdgeViewModel appsEdgeViewModel2 = this.f13824h;
        boolean zBooleanValue = ((Boolean) appsEdgeViewModel2.f7781u.getValue()).booleanValue();
        Context context = appsEdgeViewModel2.f7767e;
        if (zBooleanValue) {
            FolderStyle folderStyle = appsEdgeViewModel2.folderStyle;
            if (folderStyle == null) {
                gi.k.Z("folderStyle");
                throw null;
            }
            Resources resources = context.getResources();
            gi.k.l(resources, "context.resources");
            folderStyle.initBackgroundData(resources);
        }
        appsEdgeViewModel2.f7770j.getClass();
        gi.k.m(context, "context");
        final int i10 = 0;
        if (context.getSharedPreferences("appsedge_pref", 0).getBoolean("reload_icon_cache", false)) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel2), null, null, new jj.c(appsEdgeViewModel2, null), 3, null);
            wi.a.a(context, "reload_icon_cache", Boolean.FALSE);
        }
        final int i11 = 1;
        if (context.getSharedPreferences("appsedge_pref", 0).getBoolean("is_first_launch", true)) {
            wi.a.a(context, "is_first_launch", Boolean.FALSE);
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel2), null, null, new jj.p(appsEdgeViewModel2, null), 3, null);
        } else {
            FlowKt.launchIn(FlowKt.onEach(appsEdgeViewModel2.O, new jj.f(appsEdgeViewModel2, null)), ViewModelKt.getViewModelScope(appsEdgeViewModel2));
        }
        appsEdgeViewModel2.w();
        SettingsKey settingsKey = ki.a.f16547h;
        GlobalSettingsDataSource globalSettingsDataSource = appsEdgeViewModel2.f7769i;
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(settingsKey), new jj.n(appsEdgeViewModel2, null)), ViewModelKt.getViewModelScope(appsEdgeViewModel2));
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(ki.a.f16545f), new jj.m(appsEdgeViewModel2, null)), ViewModelKt.getViewModelScope(appsEdgeViewModel2));
        LogTagBuildersKt.info(appsEdgeViewModel2, "initAppExecuteEventFromOverlayApps");
        FlowKt.launchIn(FlowKt.onEach(OverlayAppsHelper.INSTANCE.getAppExecuteRequestFlow(), new jj.k(appsEdgeViewModel2, null)), ViewModelKt.getViewModelScope(appsEdgeViewModel2));
        FlowKt.launchIn(FlowKt.onEach(((dj.y) appsEdgeViewModel2.f7768h).w, new jj.l(appsEdgeViewModel2, null)), ViewModelKt.getViewModelScope(appsEdgeViewModel2));
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel2), appsEdgeViewModel2.f7779s, null, new jj.v(appsEdgeViewModel2, null), 2, null);
        PackageEventOperator packageEventOperator = appsEdgeViewModel2.f7777q;
        ArrayList arrayList = appsEdgeViewModel2.T;
        PackageEventOperator.registerAppBadgeEvent$default(packageEventOperator, arrayList, ViewModelKt.getViewModelScope(appsEdgeViewModel2), appsEdgeViewModel2.getTag(), 0, 8, null);
        CoroutineScope viewModelScope = ViewModelKt.getViewModelScope(appsEdgeViewModel2);
        PackageEventOperator packageEventOperator2 = appsEdgeViewModel2.f7777q;
        packageEventOperator2.registerAppTimerEvent(arrayList, viewModelScope);
        PackageEventOperator packageEventOperator3 = appsEdgeViewModel2.f7777q;
        ArrayList arrayList2 = appsEdgeViewModel2.U;
        PackageEventOperator.registerAppBadgeEvent$default(packageEventOperator3, arrayList2, ViewModelKt.getViewModelScope(appsEdgeViewModel2), appsEdgeViewModel2.getTag(), 0, 8, null);
        packageEventOperator2.registerAppTimerEvent(arrayList2, ViewModelKt.getViewModelScope(appsEdgeViewModel2));
        HoneyPot honeyPot = this.f13825i;
        AppsEdgeViewModel appsEdgeViewModel3 = this.f13824h;
        r0 r0Var = new r0(honeyPot, appsEdgeViewModel3.w, appsEdgeViewModel3.A, this.f13826j, this.f13827k);
        r0Var.f13803n = this.F;
        FlowKt.launchIn(FlowKt.onEach(this.f13824h.L, new k(this, r0Var, null)), this.f13825i.getHoneyPotScope());
        HoneyPot honeyPot2 = this.f13825i;
        AppsEdgeViewModel appsEdgeViewModel4 = this.f13824h;
        MutableLiveData mutableLiveData = appsEdgeViewModel4.w;
        StateFlow stateFlow = appsEdgeViewModel4.A;
        boolean z2 = this.f13826j;
        m0 m0Var = new m0(honeyPot2, mutableLiveData, stateFlow, z2, this.f13827k, z2 ? appsEdgeViewModel4.T : null);
        m0Var.f13771o = this.F;
        FlowKt.launchIn(FlowKt.onEach(this.f13824h.J, new j(this, m0Var, null)), this.f13825i.getHoneyPotScope());
        this.f13837u = m0Var;
        final int i12 = 2;
        if (this.f13826j) {
            m0Var.f13774r = new g(this, i11);
            r0Var.f13804o = new g(this, i12);
        }
        ej.a aVar = (ej.a) DataBindingUtil.inflate(LayoutInflater.from(this.f13823e), R.layout.apps_panel_main_layout, null, false);
        this.f13831o = aVar.getRoot();
        aVar.c(this.f13824h);
        AppsEdgeRecyclerView appsEdgeRecyclerView = aVar.f9858q;
        appsEdgeRecyclerView.setAdapter(r0Var);
        appsEdgeRecyclerView.setLayoutManager(new GridLayoutManager(1));
        appsEdgeRecyclerView.setMotionEventSplittingEnabled(false);
        m0 m0Var2 = this.f13837u;
        if (m0Var2 == null) {
            gi.k.Z("favoriteAdapter");
            throw null;
        }
        AppsEdgeRecyclerView appsEdgeRecyclerView2 = aVar.f9854m;
        appsEdgeRecyclerView2.setAdapter(m0Var2);
        appsEdgeRecyclerView2.setLayoutManager(new AppsEdgeGridLayoutManager());
        appsEdgeRecyclerView2.setItemAnimator(this.f13836t);
        appsEdgeRecyclerView2.setMotionEventSplittingEnabled(false);
        aVar.setLifecycleOwner(this.f13825i);
        ViewGroup.LayoutParams layoutParams = aVar.f9849h.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams");
        RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) layoutParams;
        int fraction = (int) this.f13823e.getResources().getFraction(R.fraction.apps_panel_side_padding_by_panel_width, this.f13824h.l(!this.f13826j), 1);
        layoutParams2.setMarginStart(fraction);
        layoutParams2.setMarginEnd(fraction);
        FlowKt.launchIn(FlowKt.onEach(this.f13824h.f7784y, new p(aVar, this, r0Var, null)), this.f13825i.getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(this.f13824h.A, new q(this, aVar, null)), this.f13825i.getHoneyPotScope());
        aVar.getRoot().setOnDragListener(new View.OnDragListener(this) { // from class: hj.c

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ z f13696h;

            {
                this.f13696h = this;
            }

            /* JADX WARN: Code duplicated, block: B:216:0x03ba  */
            /* JADX WARN: Code duplicated, block: B:279:0x04ba  */
            /* JADX WARN: Code duplicated, block: B:281:0x04be  */
            /* JADX WARN: Code duplicated, block: B:283:0x04c7  */
            @Override // android.view.View.OnDragListener
            public final boolean onDrag(View view, DragEvent dragEvent) {
                t tVar;
                AppsEdgeItem appsEdgeItem;
                t tVar2;
                t tVar3;
                int i13;
                boolean z3;
                t tVar4;
                AppsEdgeItem appsEdgeItem2;
                t tVar5;
                t tVar6;
                int i14;
                int i15;
                int i16 = i10;
                z zVar = this.f13696h;
                switch (i16) {
                    case 0:
                        gi.k.m(zVar, "this$0");
                        o0 o0Var = zVar.f13833q;
                        if (o0Var != null) {
                            o0Var.checkLongLongClick(dragEvent);
                            return true;
                        }
                        gi.k.Z("panelContainerDragOperator");
                        throw null;
                    case 1:
                        gi.k.m(zVar, "this$0");
                        int i17 = 0;
                        if (5 == dragEvent.getAction()) {
                            f.o oVar = zVar.f13834r;
                            if (oVar == null) {
                                gi.k.Z("scrollDragOperator");
                                throw null;
                            }
                            oVar.f10081e = 0;
                            zVar.i(0);
                        }
                        c0 c0Var = zVar.f13832p;
                        if (c0Var == null) {
                            gi.k.Z("dragOperator");
                            throw null;
                        }
                        c0Var.checkLongLongClick(dragEvent);
                        c0 c0Var2 = zVar.f13832p;
                        if (c0Var2 == null) {
                            gi.k.Z("dragOperator");
                            throw null;
                        }
                        if (c0Var2.f13711u == null && c0Var2.f13713x == null) {
                            return true;
                        }
                        if (c0Var2.f13709s) {
                            if (dragEvent.getAction() == 4) {
                                LogTagBuildersKt.info(c0Var2, "onDrag: " + dragEvent.getAction());
                                c0Var2.l(false);
                                return true;
                            }
                            if (dragEvent.getAction() != 1) {
                                return true;
                            }
                            LogTagBuildersKt.info(c0Var2, "onDrag: " + dragEvent.getAction());
                            c0Var2.l(true);
                            c0Var2.f13715z = false;
                            return true;
                        }
                        int action = dragEvent.getAction();
                        AppsEdgeRecyclerView appsEdgeRecyclerView3 = c0Var2.f13698h;
                        AppsEdgeViewModel appsEdgeViewModel5 = c0Var2.f13699i;
                        switch (action) {
                            case 1:
                                LogTagBuildersKt.info(c0Var2, "onDragStarted");
                                c0Var2.f13706p = 1;
                                c0Var2.e();
                                c0Var2.f();
                                c0Var2.l(true);
                                t tVar7 = c0Var2.f13704n;
                                if (tVar7 != null) {
                                    z zVar2 = tVar7.f13807a;
                                    if (!zVar2.f13826j) {
                                        m0 m0Var3 = zVar2.f13837u;
                                        if (m0Var3 == null) {
                                            gi.k.Z("favoriteAdapter");
                                            throw null;
                                        }
                                        if (m0Var3.getItemCount() > 0) {
                                            if (((AppsEdgeItem) m0Var3.f3493e.f3232f.get(m0Var3.getItemCount() - 1)).isEmpty()) {
                                                m0Var3.f13772p = true;
                                                m0Var3.notifyItemChanged(m0Var3.getItemCount() - 1);
                                            }
                                        }
                                        z.e(zVar2, true);
                                    }
                                }
                                AppsEdgeItem appsEdgeItem3 = c0Var2.f13713x;
                                c0Var2.f13708r = appsEdgeItem3 != null ? appsEdgeItem3.isFavorite() : true;
                                AppsEdgeItem appsEdgeItem4 = c0Var2.f13713x;
                                c0Var2.f13707q = gi.k.d(appsEdgeItem4 != null ? appsEdgeItem4.getType() : null, ItemType.FOLDER.getValue());
                                c0Var2.f13710t = false;
                                int position = (c0Var2.f13708r && (appsEdgeItem = c0Var2.f13713x) != null) ? appsEdgeItem.getPosition() : -1;
                                c0Var2.f13701k = position;
                                c0Var2.f13703m = position;
                                c0Var2.f13702l = position;
                                MutableStateFlow mutableStateFlow = appsEdgeViewModel5.R;
                                Boolean bool = Boolean.FALSE;
                                mutableStateFlow.setValue(bool);
                                appsEdgeViewModel5.S.setValue(bool);
                                x1 layoutManager = appsEdgeRecyclerView3.getLayoutManager();
                                AppsEdgeGridLayoutManager appsEdgeGridLayoutManager = layoutManager instanceof AppsEdgeGridLayoutManager ? (AppsEdgeGridLayoutManager) layoutManager : null;
                                if (appsEdgeGridLayoutManager != null) {
                                    appsEdgeGridLayoutManager.V = new a0(c0Var2, 0);
                                }
                                if (!(22 <= appsEdgeViewModel5.e()) && !appsEdgeViewModel5.q() && ((Boolean) appsEdgeViewModel5.f7781u.getValue()).booleanValue() && !c0Var2.f13708r && c0Var2.f13703m == -1 && (tVar = c0Var2.f13704n) != null) {
                                    z zVar3 = tVar.f13807a;
                                    LogTagBuildersKt.info(zVar3, "onAddDummyItem");
                                    AppsEdgeRecyclerView appsEdgeRecyclerView4 = tVar.f13809c.f9854m;
                                    gi.k.l(appsEdgeRecyclerView4, "favoriteLayout");
                                    BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(appsEdgeRecyclerView4), null, null, new r(zVar3, null), 3, null);
                                }
                                c0Var2.f13715z = false;
                                return true;
                            case 2:
                                Iterator it = c0Var2.f13714y.iterator();
                                while (true) {
                                    if (it.hasNext()) {
                                        Object next = it.next();
                                        int i18 = i17 + 1;
                                        if (i17 < 0) {
                                            uh.a.k0();
                                            throw null;
                                        }
                                        if (!((Rect) next).contains((int) dragEvent.getX(), (int) dragEvent.getY())) {
                                            i17 = i18;
                                        }
                                    } else {
                                        i17 = -1;
                                    }
                                }
                                if (i17 != -1) {
                                    if (c0Var2.f13702l != i17) {
                                        if (((!((Boolean) appsEdgeViewModel5.f7781u.getValue()).booleanValue() && !c0Var2.f13708r) || i17 != 0 || !c0Var2.g(i17)) && (((Boolean) appsEdgeViewModel5.f7781u.getValue()).booleanValue() || !c0Var2.f13708r || !c0Var2.g(i17))) {
                                            LogTagBuildersKt.debug(c0Var2, c0Var2.f13701k + " -> " + i17);
                                            c0Var2.f13702l = i17;
                                            if (c0Var2.f13706p != 7) {
                                                c0Var2.a();
                                                c0Var2.k(c0Var2.f13701k, c0Var2.f13702l);
                                                c0Var2.f13706p = 6;
                                            }
                                        }
                                    } else if (c0Var2.f13701k != i17 && !c0Var2.g(i17) && !c0Var2.f13707q) {
                                        View childAt = appsEdgeRecyclerView3.getChildAt(i17);
                                        int i19 = c0Var2.f13706p;
                                        if (i19 == 6 || i19 == 3) {
                                            gi.k.l(childAt, "view");
                                            if (c0Var2.h(childAt, dragEvent)) {
                                                LogTagBuildersKt.info(c0Var2, "drawFolderRing");
                                                c0Var2.a();
                                                c0Var2.f13712v = i17;
                                                c0Var2.b(true);
                                                c0Var2.f13706p = 7;
                                            } else if (c0Var2.f13706p == 7) {
                                                gi.k.l(childAt, "view");
                                                if (!c0Var2.h(childAt, dragEvent)) {
                                                    LogTagBuildersKt.info(c0Var2, "hideFolderRing");
                                                    c0Var2.b(false);
                                                    c0Var2.k(c0Var2.f13701k, c0Var2.f13702l);
                                                    c0Var2.f13706p = 6;
                                                }
                                            }
                                        } else if (c0Var2.f13706p == 7) {
                                            gi.k.l(childAt, "view");
                                            if (!c0Var2.h(childAt, dragEvent)) {
                                                LogTagBuildersKt.info(c0Var2, "hideFolderRing");
                                                c0Var2.b(false);
                                                c0Var2.k(c0Var2.f13701k, c0Var2.f13702l);
                                                c0Var2.f13706p = 6;
                                            }
                                        }
                                    }
                                }
                                return true;
                            case 3:
                                boolean zA = c0Var2.a();
                                if (c0Var2.f13706p == 7) {
                                    LogTagBuildersKt.info(c0Var2, "onDropFolder: " + c0Var2.f13701k + " -> " + c0Var2.f13712v);
                                    View viewE = appsEdgeRecyclerView3.e(c0Var2.f13712v);
                                    Object tag = viewE != null ? viewE.getTag() : null;
                                    AppsEdgeItem appsEdgeItem5 = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
                                    if (appsEdgeItem5 != null) {
                                        if (!c0Var2.f13708r && (appsEdgeItem2 = c0Var2.f13713x) != null) {
                                            appsEdgeItem2.setFavorite(true);
                                        }
                                        int i20 = c0Var2.f13708r ? c0Var2.f13703m : -1;
                                        String type = appsEdgeItem5.getType();
                                        if (gi.k.d(type, ItemType.APP.getValue()) ? true : gi.k.d(type, ItemType.PAIR_APPS.getValue())) {
                                            int startPos = appsEdgeItem5.getStartPos();
                                            t tVar8 = c0Var2.f13704n;
                                            if (tVar8 != null) {
                                                AppsEdgeItem appsEdgeItem6 = c0Var2.f13708r ? null : c0Var2.f13713x;
                                                StringBuilder sbS = android.support.v4.media.e.s("onCreateFolder : ", i20, " -> ", startPos, " item=");
                                                sbS.append(appsEdgeItem6);
                                                String string = sbS.toString();
                                                z zVar4 = tVar8.f13807a;
                                                LogTagBuildersKt.info(zVar4, string);
                                                if (i20 != startPos) {
                                                    tVar8.f13808b.f13710t = true;
                                                    AppsEdgeViewModel appsEdgeViewModel6 = zVar4.f13824h;
                                                    appsEdgeViewModel6.getClass();
                                                    LogTagBuildersKt.debug(appsEdgeViewModel6, "createFolder : " + i20 + " -> " + startPos + " item=" + appsEdgeItem6);
                                                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel6), appsEdgeViewModel6.f7779s, null, new jj.d(appsEdgeViewModel6, i20, startPos, appsEdgeItem6, null), 2, null);
                                                    if (appsEdgeItem6 != null) {
                                                        z.b(zVar4, appsEdgeItem6);
                                                    }
                                                }
                                            }
                                            c0Var2.f13701k = c0Var2.f13712v;
                                            c0Var2.b(false);
                                            c0Var2.f13715z = true;
                                        } else if (gi.k.d(type, ItemType.FOLDER.getValue())) {
                                            int startPos2 = appsEdgeItem5.getStartPos();
                                            if (c0Var2.f13708r) {
                                                t tVar9 = c0Var2.f13704n;
                                                if (tVar9 != null) {
                                                    tVar9.e(c0Var2.f13701k, c0Var2.f13712v, null);
                                                }
                                                appsEdgeViewModel5.a(i20, startPos2, null);
                                            } else {
                                                t tVar10 = c0Var2.f13704n;
                                                if (tVar10 != null) {
                                                    tVar10.e(c0Var2.f13701k, c0Var2.f13712v, c0Var2.f13713x);
                                                }
                                                appsEdgeViewModel5.a(i20, startPos2, c0Var2.f13713x);
                                            }
                                            c0Var2.f13701k = c0Var2.f13712v;
                                            c0Var2.b(false);
                                        }
                                    }
                                } else {
                                    int i21 = c0Var2.f13703m;
                                    int i22 = c0Var2.f13702l;
                                    boolean z9 = c0Var2.f13708r;
                                    StringBuilder sbS2 = android.support.v4.media.e.s("onDropItem : ", i21, " -> ", i22, ", isFavorite = ");
                                    sbS2.append(z9);
                                    LogTagBuildersKt.info(c0Var2, sbS2.toString());
                                    int i23 = c0Var2.f13703m;
                                    if (i23 == -1 || (i13 = c0Var2.f13702l) == -1 || ((z3 = c0Var2.f13708r) && i23 == i13)) {
                                        if (i23 == -1 && !c0Var2.f13708r) {
                                            if (((Boolean) appsEdgeViewModel5.f7781u.getValue()).booleanValue()) {
                                                int i24 = c0Var2.f13702l;
                                                if (i24 != -1) {
                                                    int childCount = appsEdgeRecyclerView3.getChildCount();
                                                    int i25 = 0;
                                                    while (true) {
                                                        if (i25 >= childCount) {
                                                            i25 = -1;
                                                        } else {
                                                            View viewE2 = appsEdgeRecyclerView3.e(i25);
                                                            Object tag2 = viewE2 != null ? viewE2.getTag() : null;
                                                            AppsEdgeItem appsEdgeItem7 = tag2 instanceof AppsEdgeItem ? (AppsEdgeItem) tag2 : null;
                                                            if (!(appsEdgeItem7 != null && appsEdgeItem7.isDummy())) {
                                                                i25++;
                                                            }
                                                        }
                                                    }
                                                    if (i24 == i25) {
                                                        t tVar11 = c0Var2.f13704n;
                                                        if (tVar11 != null) {
                                                            tVar11.a(c0Var2.f13703m, c0Var2.f13702l, c0Var2.f13713x);
                                                        }
                                                    } else if (c0Var2.f13702l == -1 && c0Var2.c() == 0 && (tVar3 = c0Var2.f13704n) != null) {
                                                        tVar3.a(c0Var2.f13703m, 0, c0Var2.f13713x);
                                                    }
                                                } else if (c0Var2.f13702l == -1) {
                                                    tVar3.a(c0Var2.f13703m, 0, c0Var2.f13713x);
                                                }
                                            } else {
                                                int i26 = c0Var2.f13702l;
                                                if (i26 != -1 && i26 == c0Var2.c() && (tVar2 = c0Var2.f13704n) != null) {
                                                    tVar2.a(c0Var2.f13703m, c0Var2.f13702l, c0Var2.f13713x);
                                                }
                                            }
                                            c0Var2.f13715z = true;
                                        }
                                    } else if (z3) {
                                        if (zA && (tVar4 = c0Var2.f13704n) != null) {
                                            tVar4.b(i23, i13);
                                        }
                                        t tVar12 = c0Var2.f13704n;
                                        if (tVar12 != null) {
                                            tVar12.a(c0Var2.f13703m, c0Var2.f13702l, null);
                                        }
                                    } else {
                                        AppsEdgeItem appsEdgeItem8 = c0Var2.f13713x;
                                        if (appsEdgeItem8 != null) {
                                            appsEdgeItem8.setFavorite(true);
                                        }
                                        t tVar13 = c0Var2.f13704n;
                                        if (tVar13 != null) {
                                            tVar13.a(c0Var2.f13703m, c0Var2.f13702l, c0Var2.f13713x);
                                        }
                                        c0Var2.f13715z = true;
                                    }
                                }
                                c0Var2.f13706p = 5;
                                return true;
                            case 4:
                                LogTagBuildersKt.info(c0Var2, "onDragEnded");
                                c0Var2.l(false);
                                if (c0Var2.f13706p == 4) {
                                    c0Var2.a();
                                    if (!c0Var2.f13708r && (i14 = c0Var2.f13701k) != -1) {
                                        t tVar14 = c0Var2.f13704n;
                                        if (tVar14 != null) {
                                            tVar14.d(i14, ((Boolean) appsEdgeViewModel5.f7781u.getValue()).booleanValue());
                                        }
                                    } else if (((Boolean) appsEdgeViewModel5.f7781u.getValue()).booleanValue() && !appsEdgeViewModel5.q() && !c0Var2.f13710t && (tVar6 = c0Var2.f13704n) != null) {
                                        tVar6.c();
                                    }
                                } else if (((Boolean) appsEdgeViewModel5.f7781u.getValue()).booleanValue() && !appsEdgeViewModel5.q() && !c0Var2.f13710t && (tVar5 = c0Var2.f13704n) != null) {
                                    tVar5.c();
                                }
                                c0Var2.f13706p = 2;
                                int childCount2 = appsEdgeRecyclerView3.getChildCount();
                                for (int i27 = 0; i27 < childCount2; i27++) {
                                    View childAt2 = appsEdgeRecyclerView3.getChildAt(i27);
                                    childAt2.setVisibility(0);
                                    IconViewContainer iconViewContainer = childAt2 instanceof IconViewContainer ? (IconViewContainer) childAt2 : null;
                                    IconView iconView = iconViewContainer != null ? iconViewContainer.getIconView() : null;
                                    if (iconView != null) {
                                        iconView.setVisibility(0);
                                    }
                                }
                                t tVar15 = c0Var2.f13704n;
                                if (tVar15 != null) {
                                    z zVar5 = tVar15.f13807a;
                                    if (!zVar5.f13826j) {
                                        m0 m0Var4 = zVar5.f13837u;
                                        if (m0Var4 == null) {
                                            gi.k.Z("favoriteAdapter");
                                            throw null;
                                        }
                                        if (m0Var4.getItemCount() > 0) {
                                            if (((AppsEdgeItem) m0Var4.f3493e.f3232f.get(m0Var4.getItemCount() - 1)).isEmpty()) {
                                                m0Var4.f13772p = false;
                                                m0Var4.notifyItemChanged(m0Var4.getItemCount() - 1);
                                            }
                                        }
                                        z.e(zVar5, false);
                                    }
                                }
                                if (!KeyguardManagerHelper.INSTANCE.isDeviceLocked(c0Var2.f13697e)) {
                                    appsEdgeViewModel5.R.setValue(Boolean.TRUE);
                                }
                                appsEdgeViewModel5.S.setValue(Boolean.TRUE);
                                x1 layoutManager2 = appsEdgeRecyclerView3.getLayoutManager();
                                AppsEdgeGridLayoutManager appsEdgeGridLayoutManager2 = layoutManager2 instanceof AppsEdgeGridLayoutManager ? (AppsEdgeGridLayoutManager) layoutManager2 : null;
                                if (appsEdgeGridLayoutManager2 != null) {
                                    appsEdgeGridLayoutManager2.V = null;
                                }
                                c0Var2.b(false);
                                return true;
                            case 5:
                                LogTagBuildersKt.info(c0Var2, "onDragEntered");
                                c0Var2.f13706p = 3;
                                return true;
                            case 6:
                                LogTagBuildersKt.info(c0Var2, "onDragExited");
                                c0Var2.f13706p = 4;
                                c0Var2.a();
                                c0Var2.b(false);
                                if (c0Var2.f13708r || (i15 = c0Var2.f13701k) == -1) {
                                    return true;
                                }
                                t tVar16 = c0Var2.f13704n;
                                if (tVar16 != null) {
                                    tVar16.d(i15, false);
                                }
                                c0Var2.f13701k = -1;
                                c0Var2.f13703m = -1;
                                c0Var2.f13702l = -1;
                                return true;
                            default:
                                return true;
                        }
                    case 2:
                        gi.k.m(zVar, "this$0");
                        f.o oVar2 = zVar.f13834r;
                        if (oVar2 == null) {
                            gi.k.Z("scrollDragOperator");
                            throw null;
                        }
                        gi.k.l(view, "view");
                        gi.k.l(dragEvent, "event");
                        oVar2.d(view, dragEvent);
                        return true;
                    default:
                        gi.k.m(zVar, "this$0");
                        f.o oVar3 = zVar.f13834r;
                        if (oVar3 == null) {
                            gi.k.Z("scrollDragOperator");
                            throw null;
                        }
                        gi.k.l(view, "view");
                        gi.k.l(dragEvent, "event");
                        oVar3.d(view, dragEvent);
                        return true;
                }
            }
        });
        AppsEdgeViewModel appsEdgeViewModel5 = this.f13824h;
        View root = aVar.getRoot();
        gi.k.l(root, "root");
        o0 o0Var = new o0(appsEdgeViewModel5, root);
        this.f13833q = o0Var;
        final int i13 = 3;
        o0Var.setLongLongClickListener(new d(this, i13));
        appsEdgeRecyclerView2.setOnDragListener(new View.OnDragListener(this) { // from class: hj.c

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ z f13696h;

            {
                this.f13696h = this;
            }

            /* JADX WARN: Code duplicated, block: B:216:0x03ba  */
            /* JADX WARN: Code duplicated, block: B:279:0x04ba  */
            /* JADX WARN: Code duplicated, block: B:281:0x04be  */
            /* JADX WARN: Code duplicated, block: B:283:0x04c7  */
            @Override // android.view.View.OnDragListener
            public final boolean onDrag(View view, DragEvent dragEvent) {
                t tVar;
                AppsEdgeItem appsEdgeItem;
                t tVar2;
                t tVar3;
                int i14;
                boolean z3;
                t tVar4;
                AppsEdgeItem appsEdgeItem2;
                t tVar5;
                t tVar6;
                int i15;
                int i16;
                int i17 = i11;
                z zVar = this.f13696h;
                switch (i17) {
                    case 0:
                        gi.k.m(zVar, "this$0");
                        o0 o0Var2 = zVar.f13833q;
                        if (o0Var2 != null) {
                            o0Var2.checkLongLongClick(dragEvent);
                            return true;
                        }
                        gi.k.Z("panelContainerDragOperator");
                        throw null;
                    case 1:
                        gi.k.m(zVar, "this$0");
                        int i18 = 0;
                        if (5 == dragEvent.getAction()) {
                            f.o oVar = zVar.f13834r;
                            if (oVar == null) {
                                gi.k.Z("scrollDragOperator");
                                throw null;
                            }
                            oVar.f10081e = 0;
                            zVar.i(0);
                        }
                        c0 c0Var = zVar.f13832p;
                        if (c0Var == null) {
                            gi.k.Z("dragOperator");
                            throw null;
                        }
                        c0Var.checkLongLongClick(dragEvent);
                        c0 c0Var2 = zVar.f13832p;
                        if (c0Var2 == null) {
                            gi.k.Z("dragOperator");
                            throw null;
                        }
                        if (c0Var2.f13711u == null && c0Var2.f13713x == null) {
                            return true;
                        }
                        if (c0Var2.f13709s) {
                            if (dragEvent.getAction() == 4) {
                                LogTagBuildersKt.info(c0Var2, "onDrag: " + dragEvent.getAction());
                                c0Var2.l(false);
                                return true;
                            }
                            if (dragEvent.getAction() != 1) {
                                return true;
                            }
                            LogTagBuildersKt.info(c0Var2, "onDrag: " + dragEvent.getAction());
                            c0Var2.l(true);
                            c0Var2.f13715z = false;
                            return true;
                        }
                        int action = dragEvent.getAction();
                        AppsEdgeRecyclerView appsEdgeRecyclerView3 = c0Var2.f13698h;
                        AppsEdgeViewModel appsEdgeViewModel6 = c0Var2.f13699i;
                        switch (action) {
                            case 1:
                                LogTagBuildersKt.info(c0Var2, "onDragStarted");
                                c0Var2.f13706p = 1;
                                c0Var2.e();
                                c0Var2.f();
                                c0Var2.l(true);
                                t tVar7 = c0Var2.f13704n;
                                if (tVar7 != null) {
                                    z zVar2 = tVar7.f13807a;
                                    if (!zVar2.f13826j) {
                                        m0 m0Var3 = zVar2.f13837u;
                                        if (m0Var3 == null) {
                                            gi.k.Z("favoriteAdapter");
                                            throw null;
                                        }
                                        if (m0Var3.getItemCount() > 0) {
                                            if (((AppsEdgeItem) m0Var3.f3493e.f3232f.get(m0Var3.getItemCount() - 1)).isEmpty()) {
                                                m0Var3.f13772p = true;
                                                m0Var3.notifyItemChanged(m0Var3.getItemCount() - 1);
                                            }
                                        }
                                        z.e(zVar2, true);
                                    }
                                }
                                AppsEdgeItem appsEdgeItem3 = c0Var2.f13713x;
                                c0Var2.f13708r = appsEdgeItem3 != null ? appsEdgeItem3.isFavorite() : true;
                                AppsEdgeItem appsEdgeItem4 = c0Var2.f13713x;
                                c0Var2.f13707q = gi.k.d(appsEdgeItem4 != null ? appsEdgeItem4.getType() : null, ItemType.FOLDER.getValue());
                                c0Var2.f13710t = false;
                                int position = (c0Var2.f13708r && (appsEdgeItem = c0Var2.f13713x) != null) ? appsEdgeItem.getPosition() : -1;
                                c0Var2.f13701k = position;
                                c0Var2.f13703m = position;
                                c0Var2.f13702l = position;
                                MutableStateFlow mutableStateFlow = appsEdgeViewModel6.R;
                                Boolean bool = Boolean.FALSE;
                                mutableStateFlow.setValue(bool);
                                appsEdgeViewModel6.S.setValue(bool);
                                x1 layoutManager = appsEdgeRecyclerView3.getLayoutManager();
                                AppsEdgeGridLayoutManager appsEdgeGridLayoutManager = layoutManager instanceof AppsEdgeGridLayoutManager ? (AppsEdgeGridLayoutManager) layoutManager : null;
                                if (appsEdgeGridLayoutManager != null) {
                                    appsEdgeGridLayoutManager.V = new a0(c0Var2, 0);
                                }
                                if (!(22 <= appsEdgeViewModel6.e()) && !appsEdgeViewModel6.q() && ((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() && !c0Var2.f13708r && c0Var2.f13703m == -1 && (tVar = c0Var2.f13704n) != null) {
                                    z zVar3 = tVar.f13807a;
                                    LogTagBuildersKt.info(zVar3, "onAddDummyItem");
                                    AppsEdgeRecyclerView appsEdgeRecyclerView4 = tVar.f13809c.f9854m;
                                    gi.k.l(appsEdgeRecyclerView4, "favoriteLayout");
                                    BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(appsEdgeRecyclerView4), null, null, new r(zVar3, null), 3, null);
                                }
                                c0Var2.f13715z = false;
                                return true;
                            case 2:
                                Iterator it = c0Var2.f13714y.iterator();
                                while (true) {
                                    if (it.hasNext()) {
                                        Object next = it.next();
                                        int i19 = i18 + 1;
                                        if (i18 < 0) {
                                            uh.a.k0();
                                            throw null;
                                        }
                                        if (!((Rect) next).contains((int) dragEvent.getX(), (int) dragEvent.getY())) {
                                            i18 = i19;
                                        }
                                    } else {
                                        i18 = -1;
                                    }
                                }
                                if (i18 != -1) {
                                    if (c0Var2.f13702l != i18) {
                                        if (((!((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() && !c0Var2.f13708r) || i18 != 0 || !c0Var2.g(i18)) && (((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() || !c0Var2.f13708r || !c0Var2.g(i18))) {
                                            LogTagBuildersKt.debug(c0Var2, c0Var2.f13701k + " -> " + i18);
                                            c0Var2.f13702l = i18;
                                            if (c0Var2.f13706p != 7) {
                                                c0Var2.a();
                                                c0Var2.k(c0Var2.f13701k, c0Var2.f13702l);
                                                c0Var2.f13706p = 6;
                                            }
                                        }
                                    } else if (c0Var2.f13701k != i18 && !c0Var2.g(i18) && !c0Var2.f13707q) {
                                        View childAt = appsEdgeRecyclerView3.getChildAt(i18);
                                        int i110 = c0Var2.f13706p;
                                        if (i110 == 6 || i110 == 3) {
                                            gi.k.l(childAt, "view");
                                            if (c0Var2.h(childAt, dragEvent)) {
                                                LogTagBuildersKt.info(c0Var2, "drawFolderRing");
                                                c0Var2.a();
                                                c0Var2.f13712v = i18;
                                                c0Var2.b(true);
                                                c0Var2.f13706p = 7;
                                            } else if (c0Var2.f13706p == 7) {
                                                gi.k.l(childAt, "view");
                                                if (!c0Var2.h(childAt, dragEvent)) {
                                                    LogTagBuildersKt.info(c0Var2, "hideFolderRing");
                                                    c0Var2.b(false);
                                                    c0Var2.k(c0Var2.f13701k, c0Var2.f13702l);
                                                    c0Var2.f13706p = 6;
                                                }
                                            }
                                        } else if (c0Var2.f13706p == 7) {
                                            gi.k.l(childAt, "view");
                                            if (!c0Var2.h(childAt, dragEvent)) {
                                                LogTagBuildersKt.info(c0Var2, "hideFolderRing");
                                                c0Var2.b(false);
                                                c0Var2.k(c0Var2.f13701k, c0Var2.f13702l);
                                                c0Var2.f13706p = 6;
                                            }
                                        }
                                    }
                                }
                                return true;
                            case 3:
                                boolean zA = c0Var2.a();
                                if (c0Var2.f13706p == 7) {
                                    LogTagBuildersKt.info(c0Var2, "onDropFolder: " + c0Var2.f13701k + " -> " + c0Var2.f13712v);
                                    View viewE = appsEdgeRecyclerView3.e(c0Var2.f13712v);
                                    Object tag = viewE != null ? viewE.getTag() : null;
                                    AppsEdgeItem appsEdgeItem5 = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
                                    if (appsEdgeItem5 != null) {
                                        if (!c0Var2.f13708r && (appsEdgeItem2 = c0Var2.f13713x) != null) {
                                            appsEdgeItem2.setFavorite(true);
                                        }
                                        int i20 = c0Var2.f13708r ? c0Var2.f13703m : -1;
                                        String type = appsEdgeItem5.getType();
                                        if (gi.k.d(type, ItemType.APP.getValue()) ? true : gi.k.d(type, ItemType.PAIR_APPS.getValue())) {
                                            int startPos = appsEdgeItem5.getStartPos();
                                            t tVar8 = c0Var2.f13704n;
                                            if (tVar8 != null) {
                                                AppsEdgeItem appsEdgeItem6 = c0Var2.f13708r ? null : c0Var2.f13713x;
                                                StringBuilder sbS = android.support.v4.media.e.s("onCreateFolder : ", i20, " -> ", startPos, " item=");
                                                sbS.append(appsEdgeItem6);
                                                String string = sbS.toString();
                                                z zVar4 = tVar8.f13807a;
                                                LogTagBuildersKt.info(zVar4, string);
                                                if (i20 != startPos) {
                                                    tVar8.f13808b.f13710t = true;
                                                    AppsEdgeViewModel appsEdgeViewModel7 = zVar4.f13824h;
                                                    appsEdgeViewModel7.getClass();
                                                    LogTagBuildersKt.debug(appsEdgeViewModel7, "createFolder : " + i20 + " -> " + startPos + " item=" + appsEdgeItem6);
                                                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel7), appsEdgeViewModel7.f7779s, null, new jj.d(appsEdgeViewModel7, i20, startPos, appsEdgeItem6, null), 2, null);
                                                    if (appsEdgeItem6 != null) {
                                                        z.b(zVar4, appsEdgeItem6);
                                                    }
                                                }
                                            }
                                            c0Var2.f13701k = c0Var2.f13712v;
                                            c0Var2.b(false);
                                            c0Var2.f13715z = true;
                                        } else if (gi.k.d(type, ItemType.FOLDER.getValue())) {
                                            int startPos2 = appsEdgeItem5.getStartPos();
                                            if (c0Var2.f13708r) {
                                                t tVar9 = c0Var2.f13704n;
                                                if (tVar9 != null) {
                                                    tVar9.e(c0Var2.f13701k, c0Var2.f13712v, null);
                                                }
                                                appsEdgeViewModel6.a(i20, startPos2, null);
                                            } else {
                                                t tVar10 = c0Var2.f13704n;
                                                if (tVar10 != null) {
                                                    tVar10.e(c0Var2.f13701k, c0Var2.f13712v, c0Var2.f13713x);
                                                }
                                                appsEdgeViewModel6.a(i20, startPos2, c0Var2.f13713x);
                                            }
                                            c0Var2.f13701k = c0Var2.f13712v;
                                            c0Var2.b(false);
                                        }
                                    }
                                } else {
                                    int i21 = c0Var2.f13703m;
                                    int i22 = c0Var2.f13702l;
                                    boolean z9 = c0Var2.f13708r;
                                    StringBuilder sbS2 = android.support.v4.media.e.s("onDropItem : ", i21, " -> ", i22, ", isFavorite = ");
                                    sbS2.append(z9);
                                    LogTagBuildersKt.info(c0Var2, sbS2.toString());
                                    int i23 = c0Var2.f13703m;
                                    if (i23 == -1 || (i14 = c0Var2.f13702l) == -1 || ((z3 = c0Var2.f13708r) && i23 == i14)) {
                                        if (i23 == -1 && !c0Var2.f13708r) {
                                            if (((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue()) {
                                                int i24 = c0Var2.f13702l;
                                                if (i24 != -1) {
                                                    int childCount = appsEdgeRecyclerView3.getChildCount();
                                                    int i25 = 0;
                                                    while (true) {
                                                        if (i25 >= childCount) {
                                                            i25 = -1;
                                                        } else {
                                                            View viewE2 = appsEdgeRecyclerView3.e(i25);
                                                            Object tag2 = viewE2 != null ? viewE2.getTag() : null;
                                                            AppsEdgeItem appsEdgeItem7 = tag2 instanceof AppsEdgeItem ? (AppsEdgeItem) tag2 : null;
                                                            if (!(appsEdgeItem7 != null && appsEdgeItem7.isDummy())) {
                                                                i25++;
                                                            }
                                                        }
                                                    }
                                                    if (i24 == i25) {
                                                        t tVar11 = c0Var2.f13704n;
                                                        if (tVar11 != null) {
                                                            tVar11.a(c0Var2.f13703m, c0Var2.f13702l, c0Var2.f13713x);
                                                        }
                                                    } else if (c0Var2.f13702l == -1 && c0Var2.c() == 0 && (tVar3 = c0Var2.f13704n) != null) {
                                                        tVar3.a(c0Var2.f13703m, 0, c0Var2.f13713x);
                                                    }
                                                } else if (c0Var2.f13702l == -1) {
                                                    tVar3.a(c0Var2.f13703m, 0, c0Var2.f13713x);
                                                }
                                            } else {
                                                int i26 = c0Var2.f13702l;
                                                if (i26 != -1 && i26 == c0Var2.c() && (tVar2 = c0Var2.f13704n) != null) {
                                                    tVar2.a(c0Var2.f13703m, c0Var2.f13702l, c0Var2.f13713x);
                                                }
                                            }
                                            c0Var2.f13715z = true;
                                        }
                                    } else if (z3) {
                                        if (zA && (tVar4 = c0Var2.f13704n) != null) {
                                            tVar4.b(i23, i14);
                                        }
                                        t tVar12 = c0Var2.f13704n;
                                        if (tVar12 != null) {
                                            tVar12.a(c0Var2.f13703m, c0Var2.f13702l, null);
                                        }
                                    } else {
                                        AppsEdgeItem appsEdgeItem8 = c0Var2.f13713x;
                                        if (appsEdgeItem8 != null) {
                                            appsEdgeItem8.setFavorite(true);
                                        }
                                        t tVar13 = c0Var2.f13704n;
                                        if (tVar13 != null) {
                                            tVar13.a(c0Var2.f13703m, c0Var2.f13702l, c0Var2.f13713x);
                                        }
                                        c0Var2.f13715z = true;
                                    }
                                }
                                c0Var2.f13706p = 5;
                                return true;
                            case 4:
                                LogTagBuildersKt.info(c0Var2, "onDragEnded");
                                c0Var2.l(false);
                                if (c0Var2.f13706p == 4) {
                                    c0Var2.a();
                                    if (!c0Var2.f13708r && (i15 = c0Var2.f13701k) != -1) {
                                        t tVar14 = c0Var2.f13704n;
                                        if (tVar14 != null) {
                                            tVar14.d(i15, ((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue());
                                        }
                                    } else if (((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() && !appsEdgeViewModel6.q() && !c0Var2.f13710t && (tVar6 = c0Var2.f13704n) != null) {
                                        tVar6.c();
                                    }
                                } else if (((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() && !appsEdgeViewModel6.q() && !c0Var2.f13710t && (tVar5 = c0Var2.f13704n) != null) {
                                    tVar5.c();
                                }
                                c0Var2.f13706p = 2;
                                int childCount2 = appsEdgeRecyclerView3.getChildCount();
                                for (int i27 = 0; i27 < childCount2; i27++) {
                                    View childAt2 = appsEdgeRecyclerView3.getChildAt(i27);
                                    childAt2.setVisibility(0);
                                    IconViewContainer iconViewContainer = childAt2 instanceof IconViewContainer ? (IconViewContainer) childAt2 : null;
                                    IconView iconView = iconViewContainer != null ? iconViewContainer.getIconView() : null;
                                    if (iconView != null) {
                                        iconView.setVisibility(0);
                                    }
                                }
                                t tVar15 = c0Var2.f13704n;
                                if (tVar15 != null) {
                                    z zVar5 = tVar15.f13807a;
                                    if (!zVar5.f13826j) {
                                        m0 m0Var4 = zVar5.f13837u;
                                        if (m0Var4 == null) {
                                            gi.k.Z("favoriteAdapter");
                                            throw null;
                                        }
                                        if (m0Var4.getItemCount() > 0) {
                                            if (((AppsEdgeItem) m0Var4.f3493e.f3232f.get(m0Var4.getItemCount() - 1)).isEmpty()) {
                                                m0Var4.f13772p = false;
                                                m0Var4.notifyItemChanged(m0Var4.getItemCount() - 1);
                                            }
                                        }
                                        z.e(zVar5, false);
                                    }
                                }
                                if (!KeyguardManagerHelper.INSTANCE.isDeviceLocked(c0Var2.f13697e)) {
                                    appsEdgeViewModel6.R.setValue(Boolean.TRUE);
                                }
                                appsEdgeViewModel6.S.setValue(Boolean.TRUE);
                                x1 layoutManager2 = appsEdgeRecyclerView3.getLayoutManager();
                                AppsEdgeGridLayoutManager appsEdgeGridLayoutManager2 = layoutManager2 instanceof AppsEdgeGridLayoutManager ? (AppsEdgeGridLayoutManager) layoutManager2 : null;
                                if (appsEdgeGridLayoutManager2 != null) {
                                    appsEdgeGridLayoutManager2.V = null;
                                }
                                c0Var2.b(false);
                                return true;
                            case 5:
                                LogTagBuildersKt.info(c0Var2, "onDragEntered");
                                c0Var2.f13706p = 3;
                                return true;
                            case 6:
                                LogTagBuildersKt.info(c0Var2, "onDragExited");
                                c0Var2.f13706p = 4;
                                c0Var2.a();
                                c0Var2.b(false);
                                if (c0Var2.f13708r || (i16 = c0Var2.f13701k) == -1) {
                                    return true;
                                }
                                t tVar16 = c0Var2.f13704n;
                                if (tVar16 != null) {
                                    tVar16.d(i16, false);
                                }
                                c0Var2.f13701k = -1;
                                c0Var2.f13703m = -1;
                                c0Var2.f13702l = -1;
                                return true;
                            default:
                                return true;
                        }
                    case 2:
                        gi.k.m(zVar, "this$0");
                        f.o oVar2 = zVar.f13834r;
                        if (oVar2 == null) {
                            gi.k.Z("scrollDragOperator");
                            throw null;
                        }
                        gi.k.l(view, "view");
                        gi.k.l(dragEvent, "event");
                        oVar2.d(view, dragEvent);
                        return true;
                    default:
                        gi.k.m(zVar, "this$0");
                        f.o oVar3 = zVar.f13834r;
                        if (oVar3 == null) {
                            gi.k.Z("scrollDragOperator");
                            throw null;
                        }
                        gi.k.l(view, "view");
                        gi.k.l(dragEvent, "event");
                        oVar3.d(view, dragEvent);
                        return true;
                }
            }
        });
        c0 c0Var = new c0(this.f13823e, appsEdgeRecyclerView2, this.f13824h);
        c0Var.setLongLongClickListener(new d(this, 4));
        c0Var.f13704n = new t(this, c0Var, aVar);
        this.f13832p = c0Var;
        f.o oVar = new f.o((com.honeyspace.ui.common.parser.a) null);
        this.f13834r = oVar;
        oVar.f10082h = new g(this, i13);
        aVar.f9853l.setOnDragListener(new View.OnDragListener(this) { // from class: hj.c

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ z f13696h;

            {
                this.f13696h = this;
            }

            /* JADX WARN: Code duplicated, block: B:216:0x03ba  */
            /* JADX WARN: Code duplicated, block: B:279:0x04ba  */
            /* JADX WARN: Code duplicated, block: B:281:0x04be  */
            /* JADX WARN: Code duplicated, block: B:283:0x04c7  */
            @Override // android.view.View.OnDragListener
            public final boolean onDrag(View view, DragEvent dragEvent) {
                t tVar;
                AppsEdgeItem appsEdgeItem;
                t tVar2;
                t tVar3;
                int i14;
                boolean z3;
                t tVar4;
                AppsEdgeItem appsEdgeItem2;
                t tVar5;
                t tVar6;
                int i15;
                int i16;
                int i17 = i12;
                z zVar = this.f13696h;
                switch (i17) {
                    case 0:
                        gi.k.m(zVar, "this$0");
                        o0 o0Var2 = zVar.f13833q;
                        if (o0Var2 != null) {
                            o0Var2.checkLongLongClick(dragEvent);
                            return true;
                        }
                        gi.k.Z("panelContainerDragOperator");
                        throw null;
                    case 1:
                        gi.k.m(zVar, "this$0");
                        int i18 = 0;
                        if (5 == dragEvent.getAction()) {
                            f.o oVar2 = zVar.f13834r;
                            if (oVar2 == null) {
                                gi.k.Z("scrollDragOperator");
                                throw null;
                            }
                            oVar2.f10081e = 0;
                            zVar.i(0);
                        }
                        c0 c0Var2 = zVar.f13832p;
                        if (c0Var2 == null) {
                            gi.k.Z("dragOperator");
                            throw null;
                        }
                        c0Var2.checkLongLongClick(dragEvent);
                        c0 c0Var3 = zVar.f13832p;
                        if (c0Var3 == null) {
                            gi.k.Z("dragOperator");
                            throw null;
                        }
                        if (c0Var3.f13711u == null && c0Var3.f13713x == null) {
                            return true;
                        }
                        if (c0Var3.f13709s) {
                            if (dragEvent.getAction() == 4) {
                                LogTagBuildersKt.info(c0Var3, "onDrag: " + dragEvent.getAction());
                                c0Var3.l(false);
                                return true;
                            }
                            if (dragEvent.getAction() != 1) {
                                return true;
                            }
                            LogTagBuildersKt.info(c0Var3, "onDrag: " + dragEvent.getAction());
                            c0Var3.l(true);
                            c0Var3.f13715z = false;
                            return true;
                        }
                        int action = dragEvent.getAction();
                        AppsEdgeRecyclerView appsEdgeRecyclerView3 = c0Var3.f13698h;
                        AppsEdgeViewModel appsEdgeViewModel6 = c0Var3.f13699i;
                        switch (action) {
                            case 1:
                                LogTagBuildersKt.info(c0Var3, "onDragStarted");
                                c0Var3.f13706p = 1;
                                c0Var3.e();
                                c0Var3.f();
                                c0Var3.l(true);
                                t tVar7 = c0Var3.f13704n;
                                if (tVar7 != null) {
                                    z zVar2 = tVar7.f13807a;
                                    if (!zVar2.f13826j) {
                                        m0 m0Var3 = zVar2.f13837u;
                                        if (m0Var3 == null) {
                                            gi.k.Z("favoriteAdapter");
                                            throw null;
                                        }
                                        if (m0Var3.getItemCount() > 0) {
                                            if (((AppsEdgeItem) m0Var3.f3493e.f3232f.get(m0Var3.getItemCount() - 1)).isEmpty()) {
                                                m0Var3.f13772p = true;
                                                m0Var3.notifyItemChanged(m0Var3.getItemCount() - 1);
                                            }
                                        }
                                        z.e(zVar2, true);
                                    }
                                }
                                AppsEdgeItem appsEdgeItem3 = c0Var3.f13713x;
                                c0Var3.f13708r = appsEdgeItem3 != null ? appsEdgeItem3.isFavorite() : true;
                                AppsEdgeItem appsEdgeItem4 = c0Var3.f13713x;
                                c0Var3.f13707q = gi.k.d(appsEdgeItem4 != null ? appsEdgeItem4.getType() : null, ItemType.FOLDER.getValue());
                                c0Var3.f13710t = false;
                                int position = (c0Var3.f13708r && (appsEdgeItem = c0Var3.f13713x) != null) ? appsEdgeItem.getPosition() : -1;
                                c0Var3.f13701k = position;
                                c0Var3.f13703m = position;
                                c0Var3.f13702l = position;
                                MutableStateFlow mutableStateFlow = appsEdgeViewModel6.R;
                                Boolean bool = Boolean.FALSE;
                                mutableStateFlow.setValue(bool);
                                appsEdgeViewModel6.S.setValue(bool);
                                x1 layoutManager = appsEdgeRecyclerView3.getLayoutManager();
                                AppsEdgeGridLayoutManager appsEdgeGridLayoutManager = layoutManager instanceof AppsEdgeGridLayoutManager ? (AppsEdgeGridLayoutManager) layoutManager : null;
                                if (appsEdgeGridLayoutManager != null) {
                                    appsEdgeGridLayoutManager.V = new a0(c0Var3, 0);
                                }
                                if (!(22 <= appsEdgeViewModel6.e()) && !appsEdgeViewModel6.q() && ((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() && !c0Var3.f13708r && c0Var3.f13703m == -1 && (tVar = c0Var3.f13704n) != null) {
                                    z zVar3 = tVar.f13807a;
                                    LogTagBuildersKt.info(zVar3, "onAddDummyItem");
                                    AppsEdgeRecyclerView appsEdgeRecyclerView4 = tVar.f13809c.f9854m;
                                    gi.k.l(appsEdgeRecyclerView4, "favoriteLayout");
                                    BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(appsEdgeRecyclerView4), null, null, new r(zVar3, null), 3, null);
                                }
                                c0Var3.f13715z = false;
                                return true;
                            case 2:
                                Iterator it = c0Var3.f13714y.iterator();
                                while (true) {
                                    if (it.hasNext()) {
                                        Object next = it.next();
                                        int i19 = i18 + 1;
                                        if (i18 < 0) {
                                            uh.a.k0();
                                            throw null;
                                        }
                                        if (!((Rect) next).contains((int) dragEvent.getX(), (int) dragEvent.getY())) {
                                            i18 = i19;
                                        }
                                    } else {
                                        i18 = -1;
                                    }
                                }
                                if (i18 != -1) {
                                    if (c0Var3.f13702l != i18) {
                                        if (((!((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() && !c0Var3.f13708r) || i18 != 0 || !c0Var3.g(i18)) && (((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() || !c0Var3.f13708r || !c0Var3.g(i18))) {
                                            LogTagBuildersKt.debug(c0Var3, c0Var3.f13701k + " -> " + i18);
                                            c0Var3.f13702l = i18;
                                            if (c0Var3.f13706p != 7) {
                                                c0Var3.a();
                                                c0Var3.k(c0Var3.f13701k, c0Var3.f13702l);
                                                c0Var3.f13706p = 6;
                                            }
                                        }
                                    } else if (c0Var3.f13701k != i18 && !c0Var3.g(i18) && !c0Var3.f13707q) {
                                        View childAt = appsEdgeRecyclerView3.getChildAt(i18);
                                        int i110 = c0Var3.f13706p;
                                        if (i110 == 6 || i110 == 3) {
                                            gi.k.l(childAt, "view");
                                            if (c0Var3.h(childAt, dragEvent)) {
                                                LogTagBuildersKt.info(c0Var3, "drawFolderRing");
                                                c0Var3.a();
                                                c0Var3.f13712v = i18;
                                                c0Var3.b(true);
                                                c0Var3.f13706p = 7;
                                            } else if (c0Var3.f13706p == 7) {
                                                gi.k.l(childAt, "view");
                                                if (!c0Var3.h(childAt, dragEvent)) {
                                                    LogTagBuildersKt.info(c0Var3, "hideFolderRing");
                                                    c0Var3.b(false);
                                                    c0Var3.k(c0Var3.f13701k, c0Var3.f13702l);
                                                    c0Var3.f13706p = 6;
                                                }
                                            }
                                        } else if (c0Var3.f13706p == 7) {
                                            gi.k.l(childAt, "view");
                                            if (!c0Var3.h(childAt, dragEvent)) {
                                                LogTagBuildersKt.info(c0Var3, "hideFolderRing");
                                                c0Var3.b(false);
                                                c0Var3.k(c0Var3.f13701k, c0Var3.f13702l);
                                                c0Var3.f13706p = 6;
                                            }
                                        }
                                    }
                                }
                                return true;
                            case 3:
                                boolean zA = c0Var3.a();
                                if (c0Var3.f13706p == 7) {
                                    LogTagBuildersKt.info(c0Var3, "onDropFolder: " + c0Var3.f13701k + " -> " + c0Var3.f13712v);
                                    View viewE = appsEdgeRecyclerView3.e(c0Var3.f13712v);
                                    Object tag = viewE != null ? viewE.getTag() : null;
                                    AppsEdgeItem appsEdgeItem5 = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
                                    if (appsEdgeItem5 != null) {
                                        if (!c0Var3.f13708r && (appsEdgeItem2 = c0Var3.f13713x) != null) {
                                            appsEdgeItem2.setFavorite(true);
                                        }
                                        int i20 = c0Var3.f13708r ? c0Var3.f13703m : -1;
                                        String type = appsEdgeItem5.getType();
                                        if (gi.k.d(type, ItemType.APP.getValue()) ? true : gi.k.d(type, ItemType.PAIR_APPS.getValue())) {
                                            int startPos = appsEdgeItem5.getStartPos();
                                            t tVar8 = c0Var3.f13704n;
                                            if (tVar8 != null) {
                                                AppsEdgeItem appsEdgeItem6 = c0Var3.f13708r ? null : c0Var3.f13713x;
                                                StringBuilder sbS = android.support.v4.media.e.s("onCreateFolder : ", i20, " -> ", startPos, " item=");
                                                sbS.append(appsEdgeItem6);
                                                String string = sbS.toString();
                                                z zVar4 = tVar8.f13807a;
                                                LogTagBuildersKt.info(zVar4, string);
                                                if (i20 != startPos) {
                                                    tVar8.f13808b.f13710t = true;
                                                    AppsEdgeViewModel appsEdgeViewModel7 = zVar4.f13824h;
                                                    appsEdgeViewModel7.getClass();
                                                    LogTagBuildersKt.debug(appsEdgeViewModel7, "createFolder : " + i20 + " -> " + startPos + " item=" + appsEdgeItem6);
                                                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel7), appsEdgeViewModel7.f7779s, null, new jj.d(appsEdgeViewModel7, i20, startPos, appsEdgeItem6, null), 2, null);
                                                    if (appsEdgeItem6 != null) {
                                                        z.b(zVar4, appsEdgeItem6);
                                                    }
                                                }
                                            }
                                            c0Var3.f13701k = c0Var3.f13712v;
                                            c0Var3.b(false);
                                            c0Var3.f13715z = true;
                                        } else if (gi.k.d(type, ItemType.FOLDER.getValue())) {
                                            int startPos2 = appsEdgeItem5.getStartPos();
                                            if (c0Var3.f13708r) {
                                                t tVar9 = c0Var3.f13704n;
                                                if (tVar9 != null) {
                                                    tVar9.e(c0Var3.f13701k, c0Var3.f13712v, null);
                                                }
                                                appsEdgeViewModel6.a(i20, startPos2, null);
                                            } else {
                                                t tVar10 = c0Var3.f13704n;
                                                if (tVar10 != null) {
                                                    tVar10.e(c0Var3.f13701k, c0Var3.f13712v, c0Var3.f13713x);
                                                }
                                                appsEdgeViewModel6.a(i20, startPos2, c0Var3.f13713x);
                                            }
                                            c0Var3.f13701k = c0Var3.f13712v;
                                            c0Var3.b(false);
                                        }
                                    }
                                } else {
                                    int i21 = c0Var3.f13703m;
                                    int i22 = c0Var3.f13702l;
                                    boolean z9 = c0Var3.f13708r;
                                    StringBuilder sbS2 = android.support.v4.media.e.s("onDropItem : ", i21, " -> ", i22, ", isFavorite = ");
                                    sbS2.append(z9);
                                    LogTagBuildersKt.info(c0Var3, sbS2.toString());
                                    int i23 = c0Var3.f13703m;
                                    if (i23 == -1 || (i14 = c0Var3.f13702l) == -1 || ((z3 = c0Var3.f13708r) && i23 == i14)) {
                                        if (i23 == -1 && !c0Var3.f13708r) {
                                            if (((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue()) {
                                                int i24 = c0Var3.f13702l;
                                                if (i24 != -1) {
                                                    int childCount = appsEdgeRecyclerView3.getChildCount();
                                                    int i25 = 0;
                                                    while (true) {
                                                        if (i25 >= childCount) {
                                                            i25 = -1;
                                                        } else {
                                                            View viewE2 = appsEdgeRecyclerView3.e(i25);
                                                            Object tag2 = viewE2 != null ? viewE2.getTag() : null;
                                                            AppsEdgeItem appsEdgeItem7 = tag2 instanceof AppsEdgeItem ? (AppsEdgeItem) tag2 : null;
                                                            if (!(appsEdgeItem7 != null && appsEdgeItem7.isDummy())) {
                                                                i25++;
                                                            }
                                                        }
                                                    }
                                                    if (i24 == i25) {
                                                        t tVar11 = c0Var3.f13704n;
                                                        if (tVar11 != null) {
                                                            tVar11.a(c0Var3.f13703m, c0Var3.f13702l, c0Var3.f13713x);
                                                        }
                                                    } else if (c0Var3.f13702l == -1 && c0Var3.c() == 0 && (tVar3 = c0Var3.f13704n) != null) {
                                                        tVar3.a(c0Var3.f13703m, 0, c0Var3.f13713x);
                                                    }
                                                } else if (c0Var3.f13702l == -1) {
                                                    tVar3.a(c0Var3.f13703m, 0, c0Var3.f13713x);
                                                }
                                            } else {
                                                int i26 = c0Var3.f13702l;
                                                if (i26 != -1 && i26 == c0Var3.c() && (tVar2 = c0Var3.f13704n) != null) {
                                                    tVar2.a(c0Var3.f13703m, c0Var3.f13702l, c0Var3.f13713x);
                                                }
                                            }
                                            c0Var3.f13715z = true;
                                        }
                                    } else if (z3) {
                                        if (zA && (tVar4 = c0Var3.f13704n) != null) {
                                            tVar4.b(i23, i14);
                                        }
                                        t tVar12 = c0Var3.f13704n;
                                        if (tVar12 != null) {
                                            tVar12.a(c0Var3.f13703m, c0Var3.f13702l, null);
                                        }
                                    } else {
                                        AppsEdgeItem appsEdgeItem8 = c0Var3.f13713x;
                                        if (appsEdgeItem8 != null) {
                                            appsEdgeItem8.setFavorite(true);
                                        }
                                        t tVar13 = c0Var3.f13704n;
                                        if (tVar13 != null) {
                                            tVar13.a(c0Var3.f13703m, c0Var3.f13702l, c0Var3.f13713x);
                                        }
                                        c0Var3.f13715z = true;
                                    }
                                }
                                c0Var3.f13706p = 5;
                                return true;
                            case 4:
                                LogTagBuildersKt.info(c0Var3, "onDragEnded");
                                c0Var3.l(false);
                                if (c0Var3.f13706p == 4) {
                                    c0Var3.a();
                                    if (!c0Var3.f13708r && (i15 = c0Var3.f13701k) != -1) {
                                        t tVar14 = c0Var3.f13704n;
                                        if (tVar14 != null) {
                                            tVar14.d(i15, ((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue());
                                        }
                                    } else if (((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() && !appsEdgeViewModel6.q() && !c0Var3.f13710t && (tVar6 = c0Var3.f13704n) != null) {
                                        tVar6.c();
                                    }
                                } else if (((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() && !appsEdgeViewModel6.q() && !c0Var3.f13710t && (tVar5 = c0Var3.f13704n) != null) {
                                    tVar5.c();
                                }
                                c0Var3.f13706p = 2;
                                int childCount2 = appsEdgeRecyclerView3.getChildCount();
                                for (int i27 = 0; i27 < childCount2; i27++) {
                                    View childAt2 = appsEdgeRecyclerView3.getChildAt(i27);
                                    childAt2.setVisibility(0);
                                    IconViewContainer iconViewContainer = childAt2 instanceof IconViewContainer ? (IconViewContainer) childAt2 : null;
                                    IconView iconView = iconViewContainer != null ? iconViewContainer.getIconView() : null;
                                    if (iconView != null) {
                                        iconView.setVisibility(0);
                                    }
                                }
                                t tVar15 = c0Var3.f13704n;
                                if (tVar15 != null) {
                                    z zVar5 = tVar15.f13807a;
                                    if (!zVar5.f13826j) {
                                        m0 m0Var4 = zVar5.f13837u;
                                        if (m0Var4 == null) {
                                            gi.k.Z("favoriteAdapter");
                                            throw null;
                                        }
                                        if (m0Var4.getItemCount() > 0) {
                                            if (((AppsEdgeItem) m0Var4.f3493e.f3232f.get(m0Var4.getItemCount() - 1)).isEmpty()) {
                                                m0Var4.f13772p = false;
                                                m0Var4.notifyItemChanged(m0Var4.getItemCount() - 1);
                                            }
                                        }
                                        z.e(zVar5, false);
                                    }
                                }
                                if (!KeyguardManagerHelper.INSTANCE.isDeviceLocked(c0Var3.f13697e)) {
                                    appsEdgeViewModel6.R.setValue(Boolean.TRUE);
                                }
                                appsEdgeViewModel6.S.setValue(Boolean.TRUE);
                                x1 layoutManager2 = appsEdgeRecyclerView3.getLayoutManager();
                                AppsEdgeGridLayoutManager appsEdgeGridLayoutManager2 = layoutManager2 instanceof AppsEdgeGridLayoutManager ? (AppsEdgeGridLayoutManager) layoutManager2 : null;
                                if (appsEdgeGridLayoutManager2 != null) {
                                    appsEdgeGridLayoutManager2.V = null;
                                }
                                c0Var3.b(false);
                                return true;
                            case 5:
                                LogTagBuildersKt.info(c0Var3, "onDragEntered");
                                c0Var3.f13706p = 3;
                                return true;
                            case 6:
                                LogTagBuildersKt.info(c0Var3, "onDragExited");
                                c0Var3.f13706p = 4;
                                c0Var3.a();
                                c0Var3.b(false);
                                if (c0Var3.f13708r || (i16 = c0Var3.f13701k) == -1) {
                                    return true;
                                }
                                t tVar16 = c0Var3.f13704n;
                                if (tVar16 != null) {
                                    tVar16.d(i16, false);
                                }
                                c0Var3.f13701k = -1;
                                c0Var3.f13703m = -1;
                                c0Var3.f13702l = -1;
                                return true;
                            default:
                                return true;
                        }
                    case 2:
                        gi.k.m(zVar, "this$0");
                        f.o oVar3 = zVar.f13834r;
                        if (oVar3 == null) {
                            gi.k.Z("scrollDragOperator");
                            throw null;
                        }
                        gi.k.l(view, "view");
                        gi.k.l(dragEvent, "event");
                        oVar3.d(view, dragEvent);
                        return true;
                    default:
                        gi.k.m(zVar, "this$0");
                        f.o oVar4 = zVar.f13834r;
                        if (oVar4 == null) {
                            gi.k.Z("scrollDragOperator");
                            throw null;
                        }
                        gi.k.l(view, "view");
                        gi.k.l(dragEvent, "event");
                        oVar4.d(view, dragEvent);
                        return true;
                }
            }
        });
        View.OnDragListener onDragListener = new View.OnDragListener(this) { // from class: hj.c

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ z f13696h;

            {
                this.f13696h = this;
            }

            /* JADX WARN: Code duplicated, block: B:216:0x03ba  */
            /* JADX WARN: Code duplicated, block: B:279:0x04ba  */
            /* JADX WARN: Code duplicated, block: B:281:0x04be  */
            /* JADX WARN: Code duplicated, block: B:283:0x04c7  */
            @Override // android.view.View.OnDragListener
            public final boolean onDrag(View view, DragEvent dragEvent) {
                t tVar;
                AppsEdgeItem appsEdgeItem;
                t tVar2;
                t tVar3;
                int i14;
                boolean z3;
                t tVar4;
                AppsEdgeItem appsEdgeItem2;
                t tVar5;
                t tVar6;
                int i15;
                int i16;
                int i17 = i13;
                z zVar = this.f13696h;
                switch (i17) {
                    case 0:
                        gi.k.m(zVar, "this$0");
                        o0 o0Var2 = zVar.f13833q;
                        if (o0Var2 != null) {
                            o0Var2.checkLongLongClick(dragEvent);
                            return true;
                        }
                        gi.k.Z("panelContainerDragOperator");
                        throw null;
                    case 1:
                        gi.k.m(zVar, "this$0");
                        int i18 = 0;
                        if (5 == dragEvent.getAction()) {
                            f.o oVar2 = zVar.f13834r;
                            if (oVar2 == null) {
                                gi.k.Z("scrollDragOperator");
                                throw null;
                            }
                            oVar2.f10081e = 0;
                            zVar.i(0);
                        }
                        c0 c0Var2 = zVar.f13832p;
                        if (c0Var2 == null) {
                            gi.k.Z("dragOperator");
                            throw null;
                        }
                        c0Var2.checkLongLongClick(dragEvent);
                        c0 c0Var3 = zVar.f13832p;
                        if (c0Var3 == null) {
                            gi.k.Z("dragOperator");
                            throw null;
                        }
                        if (c0Var3.f13711u == null && c0Var3.f13713x == null) {
                            return true;
                        }
                        if (c0Var3.f13709s) {
                            if (dragEvent.getAction() == 4) {
                                LogTagBuildersKt.info(c0Var3, "onDrag: " + dragEvent.getAction());
                                c0Var3.l(false);
                                return true;
                            }
                            if (dragEvent.getAction() != 1) {
                                return true;
                            }
                            LogTagBuildersKt.info(c0Var3, "onDrag: " + dragEvent.getAction());
                            c0Var3.l(true);
                            c0Var3.f13715z = false;
                            return true;
                        }
                        int action = dragEvent.getAction();
                        AppsEdgeRecyclerView appsEdgeRecyclerView3 = c0Var3.f13698h;
                        AppsEdgeViewModel appsEdgeViewModel6 = c0Var3.f13699i;
                        switch (action) {
                            case 1:
                                LogTagBuildersKt.info(c0Var3, "onDragStarted");
                                c0Var3.f13706p = 1;
                                c0Var3.e();
                                c0Var3.f();
                                c0Var3.l(true);
                                t tVar7 = c0Var3.f13704n;
                                if (tVar7 != null) {
                                    z zVar2 = tVar7.f13807a;
                                    if (!zVar2.f13826j) {
                                        m0 m0Var3 = zVar2.f13837u;
                                        if (m0Var3 == null) {
                                            gi.k.Z("favoriteAdapter");
                                            throw null;
                                        }
                                        if (m0Var3.getItemCount() > 0) {
                                            if (((AppsEdgeItem) m0Var3.f3493e.f3232f.get(m0Var3.getItemCount() - 1)).isEmpty()) {
                                                m0Var3.f13772p = true;
                                                m0Var3.notifyItemChanged(m0Var3.getItemCount() - 1);
                                            }
                                        }
                                        z.e(zVar2, true);
                                    }
                                }
                                AppsEdgeItem appsEdgeItem3 = c0Var3.f13713x;
                                c0Var3.f13708r = appsEdgeItem3 != null ? appsEdgeItem3.isFavorite() : true;
                                AppsEdgeItem appsEdgeItem4 = c0Var3.f13713x;
                                c0Var3.f13707q = gi.k.d(appsEdgeItem4 != null ? appsEdgeItem4.getType() : null, ItemType.FOLDER.getValue());
                                c0Var3.f13710t = false;
                                int position = (c0Var3.f13708r && (appsEdgeItem = c0Var3.f13713x) != null) ? appsEdgeItem.getPosition() : -1;
                                c0Var3.f13701k = position;
                                c0Var3.f13703m = position;
                                c0Var3.f13702l = position;
                                MutableStateFlow mutableStateFlow = appsEdgeViewModel6.R;
                                Boolean bool = Boolean.FALSE;
                                mutableStateFlow.setValue(bool);
                                appsEdgeViewModel6.S.setValue(bool);
                                x1 layoutManager = appsEdgeRecyclerView3.getLayoutManager();
                                AppsEdgeGridLayoutManager appsEdgeGridLayoutManager = layoutManager instanceof AppsEdgeGridLayoutManager ? (AppsEdgeGridLayoutManager) layoutManager : null;
                                if (appsEdgeGridLayoutManager != null) {
                                    appsEdgeGridLayoutManager.V = new a0(c0Var3, 0);
                                }
                                if (!(22 <= appsEdgeViewModel6.e()) && !appsEdgeViewModel6.q() && ((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() && !c0Var3.f13708r && c0Var3.f13703m == -1 && (tVar = c0Var3.f13704n) != null) {
                                    z zVar3 = tVar.f13807a;
                                    LogTagBuildersKt.info(zVar3, "onAddDummyItem");
                                    AppsEdgeRecyclerView appsEdgeRecyclerView4 = tVar.f13809c.f9854m;
                                    gi.k.l(appsEdgeRecyclerView4, "favoriteLayout");
                                    BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(appsEdgeRecyclerView4), null, null, new r(zVar3, null), 3, null);
                                }
                                c0Var3.f13715z = false;
                                return true;
                            case 2:
                                Iterator it = c0Var3.f13714y.iterator();
                                while (true) {
                                    if (it.hasNext()) {
                                        Object next = it.next();
                                        int i19 = i18 + 1;
                                        if (i18 < 0) {
                                            uh.a.k0();
                                            throw null;
                                        }
                                        if (!((Rect) next).contains((int) dragEvent.getX(), (int) dragEvent.getY())) {
                                            i18 = i19;
                                        }
                                    } else {
                                        i18 = -1;
                                    }
                                }
                                if (i18 != -1) {
                                    if (c0Var3.f13702l != i18) {
                                        if (((!((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() && !c0Var3.f13708r) || i18 != 0 || !c0Var3.g(i18)) && (((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() || !c0Var3.f13708r || !c0Var3.g(i18))) {
                                            LogTagBuildersKt.debug(c0Var3, c0Var3.f13701k + " -> " + i18);
                                            c0Var3.f13702l = i18;
                                            if (c0Var3.f13706p != 7) {
                                                c0Var3.a();
                                                c0Var3.k(c0Var3.f13701k, c0Var3.f13702l);
                                                c0Var3.f13706p = 6;
                                            }
                                        }
                                    } else if (c0Var3.f13701k != i18 && !c0Var3.g(i18) && !c0Var3.f13707q) {
                                        View childAt = appsEdgeRecyclerView3.getChildAt(i18);
                                        int i110 = c0Var3.f13706p;
                                        if (i110 == 6 || i110 == 3) {
                                            gi.k.l(childAt, "view");
                                            if (c0Var3.h(childAt, dragEvent)) {
                                                LogTagBuildersKt.info(c0Var3, "drawFolderRing");
                                                c0Var3.a();
                                                c0Var3.f13712v = i18;
                                                c0Var3.b(true);
                                                c0Var3.f13706p = 7;
                                            } else if (c0Var3.f13706p == 7) {
                                                gi.k.l(childAt, "view");
                                                if (!c0Var3.h(childAt, dragEvent)) {
                                                    LogTagBuildersKt.info(c0Var3, "hideFolderRing");
                                                    c0Var3.b(false);
                                                    c0Var3.k(c0Var3.f13701k, c0Var3.f13702l);
                                                    c0Var3.f13706p = 6;
                                                }
                                            }
                                        } else if (c0Var3.f13706p == 7) {
                                            gi.k.l(childAt, "view");
                                            if (!c0Var3.h(childAt, dragEvent)) {
                                                LogTagBuildersKt.info(c0Var3, "hideFolderRing");
                                                c0Var3.b(false);
                                                c0Var3.k(c0Var3.f13701k, c0Var3.f13702l);
                                                c0Var3.f13706p = 6;
                                            }
                                        }
                                    }
                                }
                                return true;
                            case 3:
                                boolean zA = c0Var3.a();
                                if (c0Var3.f13706p == 7) {
                                    LogTagBuildersKt.info(c0Var3, "onDropFolder: " + c0Var3.f13701k + " -> " + c0Var3.f13712v);
                                    View viewE = appsEdgeRecyclerView3.e(c0Var3.f13712v);
                                    Object tag = viewE != null ? viewE.getTag() : null;
                                    AppsEdgeItem appsEdgeItem5 = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
                                    if (appsEdgeItem5 != null) {
                                        if (!c0Var3.f13708r && (appsEdgeItem2 = c0Var3.f13713x) != null) {
                                            appsEdgeItem2.setFavorite(true);
                                        }
                                        int i20 = c0Var3.f13708r ? c0Var3.f13703m : -1;
                                        String type = appsEdgeItem5.getType();
                                        if (gi.k.d(type, ItemType.APP.getValue()) ? true : gi.k.d(type, ItemType.PAIR_APPS.getValue())) {
                                            int startPos = appsEdgeItem5.getStartPos();
                                            t tVar8 = c0Var3.f13704n;
                                            if (tVar8 != null) {
                                                AppsEdgeItem appsEdgeItem6 = c0Var3.f13708r ? null : c0Var3.f13713x;
                                                StringBuilder sbS = android.support.v4.media.e.s("onCreateFolder : ", i20, " -> ", startPos, " item=");
                                                sbS.append(appsEdgeItem6);
                                                String string = sbS.toString();
                                                z zVar4 = tVar8.f13807a;
                                                LogTagBuildersKt.info(zVar4, string);
                                                if (i20 != startPos) {
                                                    tVar8.f13808b.f13710t = true;
                                                    AppsEdgeViewModel appsEdgeViewModel7 = zVar4.f13824h;
                                                    appsEdgeViewModel7.getClass();
                                                    LogTagBuildersKt.debug(appsEdgeViewModel7, "createFolder : " + i20 + " -> " + startPos + " item=" + appsEdgeItem6);
                                                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel7), appsEdgeViewModel7.f7779s, null, new jj.d(appsEdgeViewModel7, i20, startPos, appsEdgeItem6, null), 2, null);
                                                    if (appsEdgeItem6 != null) {
                                                        z.b(zVar4, appsEdgeItem6);
                                                    }
                                                }
                                            }
                                            c0Var3.f13701k = c0Var3.f13712v;
                                            c0Var3.b(false);
                                            c0Var3.f13715z = true;
                                        } else if (gi.k.d(type, ItemType.FOLDER.getValue())) {
                                            int startPos2 = appsEdgeItem5.getStartPos();
                                            if (c0Var3.f13708r) {
                                                t tVar9 = c0Var3.f13704n;
                                                if (tVar9 != null) {
                                                    tVar9.e(c0Var3.f13701k, c0Var3.f13712v, null);
                                                }
                                                appsEdgeViewModel6.a(i20, startPos2, null);
                                            } else {
                                                t tVar10 = c0Var3.f13704n;
                                                if (tVar10 != null) {
                                                    tVar10.e(c0Var3.f13701k, c0Var3.f13712v, c0Var3.f13713x);
                                                }
                                                appsEdgeViewModel6.a(i20, startPos2, c0Var3.f13713x);
                                            }
                                            c0Var3.f13701k = c0Var3.f13712v;
                                            c0Var3.b(false);
                                        }
                                    }
                                } else {
                                    int i21 = c0Var3.f13703m;
                                    int i22 = c0Var3.f13702l;
                                    boolean z9 = c0Var3.f13708r;
                                    StringBuilder sbS2 = android.support.v4.media.e.s("onDropItem : ", i21, " -> ", i22, ", isFavorite = ");
                                    sbS2.append(z9);
                                    LogTagBuildersKt.info(c0Var3, sbS2.toString());
                                    int i23 = c0Var3.f13703m;
                                    if (i23 == -1 || (i14 = c0Var3.f13702l) == -1 || ((z3 = c0Var3.f13708r) && i23 == i14)) {
                                        if (i23 == -1 && !c0Var3.f13708r) {
                                            if (((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue()) {
                                                int i24 = c0Var3.f13702l;
                                                if (i24 != -1) {
                                                    int childCount = appsEdgeRecyclerView3.getChildCount();
                                                    int i25 = 0;
                                                    while (true) {
                                                        if (i25 >= childCount) {
                                                            i25 = -1;
                                                        } else {
                                                            View viewE2 = appsEdgeRecyclerView3.e(i25);
                                                            Object tag2 = viewE2 != null ? viewE2.getTag() : null;
                                                            AppsEdgeItem appsEdgeItem7 = tag2 instanceof AppsEdgeItem ? (AppsEdgeItem) tag2 : null;
                                                            if (!(appsEdgeItem7 != null && appsEdgeItem7.isDummy())) {
                                                                i25++;
                                                            }
                                                        }
                                                    }
                                                    if (i24 == i25) {
                                                        t tVar11 = c0Var3.f13704n;
                                                        if (tVar11 != null) {
                                                            tVar11.a(c0Var3.f13703m, c0Var3.f13702l, c0Var3.f13713x);
                                                        }
                                                    } else if (c0Var3.f13702l == -1 && c0Var3.c() == 0 && (tVar3 = c0Var3.f13704n) != null) {
                                                        tVar3.a(c0Var3.f13703m, 0, c0Var3.f13713x);
                                                    }
                                                } else if (c0Var3.f13702l == -1) {
                                                    tVar3.a(c0Var3.f13703m, 0, c0Var3.f13713x);
                                                }
                                            } else {
                                                int i26 = c0Var3.f13702l;
                                                if (i26 != -1 && i26 == c0Var3.c() && (tVar2 = c0Var3.f13704n) != null) {
                                                    tVar2.a(c0Var3.f13703m, c0Var3.f13702l, c0Var3.f13713x);
                                                }
                                            }
                                            c0Var3.f13715z = true;
                                        }
                                    } else if (z3) {
                                        if (zA && (tVar4 = c0Var3.f13704n) != null) {
                                            tVar4.b(i23, i14);
                                        }
                                        t tVar12 = c0Var3.f13704n;
                                        if (tVar12 != null) {
                                            tVar12.a(c0Var3.f13703m, c0Var3.f13702l, null);
                                        }
                                    } else {
                                        AppsEdgeItem appsEdgeItem8 = c0Var3.f13713x;
                                        if (appsEdgeItem8 != null) {
                                            appsEdgeItem8.setFavorite(true);
                                        }
                                        t tVar13 = c0Var3.f13704n;
                                        if (tVar13 != null) {
                                            tVar13.a(c0Var3.f13703m, c0Var3.f13702l, c0Var3.f13713x);
                                        }
                                        c0Var3.f13715z = true;
                                    }
                                }
                                c0Var3.f13706p = 5;
                                return true;
                            case 4:
                                LogTagBuildersKt.info(c0Var3, "onDragEnded");
                                c0Var3.l(false);
                                if (c0Var3.f13706p == 4) {
                                    c0Var3.a();
                                    if (!c0Var3.f13708r && (i15 = c0Var3.f13701k) != -1) {
                                        t tVar14 = c0Var3.f13704n;
                                        if (tVar14 != null) {
                                            tVar14.d(i15, ((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue());
                                        }
                                    } else if (((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() && !appsEdgeViewModel6.q() && !c0Var3.f13710t && (tVar6 = c0Var3.f13704n) != null) {
                                        tVar6.c();
                                    }
                                } else if (((Boolean) appsEdgeViewModel6.f7781u.getValue()).booleanValue() && !appsEdgeViewModel6.q() && !c0Var3.f13710t && (tVar5 = c0Var3.f13704n) != null) {
                                    tVar5.c();
                                }
                                c0Var3.f13706p = 2;
                                int childCount2 = appsEdgeRecyclerView3.getChildCount();
                                for (int i27 = 0; i27 < childCount2; i27++) {
                                    View childAt2 = appsEdgeRecyclerView3.getChildAt(i27);
                                    childAt2.setVisibility(0);
                                    IconViewContainer iconViewContainer = childAt2 instanceof IconViewContainer ? (IconViewContainer) childAt2 : null;
                                    IconView iconView = iconViewContainer != null ? iconViewContainer.getIconView() : null;
                                    if (iconView != null) {
                                        iconView.setVisibility(0);
                                    }
                                }
                                t tVar15 = c0Var3.f13704n;
                                if (tVar15 != null) {
                                    z zVar5 = tVar15.f13807a;
                                    if (!zVar5.f13826j) {
                                        m0 m0Var4 = zVar5.f13837u;
                                        if (m0Var4 == null) {
                                            gi.k.Z("favoriteAdapter");
                                            throw null;
                                        }
                                        if (m0Var4.getItemCount() > 0) {
                                            if (((AppsEdgeItem) m0Var4.f3493e.f3232f.get(m0Var4.getItemCount() - 1)).isEmpty()) {
                                                m0Var4.f13772p = false;
                                                m0Var4.notifyItemChanged(m0Var4.getItemCount() - 1);
                                            }
                                        }
                                        z.e(zVar5, false);
                                    }
                                }
                                if (!KeyguardManagerHelper.INSTANCE.isDeviceLocked(c0Var3.f13697e)) {
                                    appsEdgeViewModel6.R.setValue(Boolean.TRUE);
                                }
                                appsEdgeViewModel6.S.setValue(Boolean.TRUE);
                                x1 layoutManager2 = appsEdgeRecyclerView3.getLayoutManager();
                                AppsEdgeGridLayoutManager appsEdgeGridLayoutManager2 = layoutManager2 instanceof AppsEdgeGridLayoutManager ? (AppsEdgeGridLayoutManager) layoutManager2 : null;
                                if (appsEdgeGridLayoutManager2 != null) {
                                    appsEdgeGridLayoutManager2.V = null;
                                }
                                c0Var3.b(false);
                                return true;
                            case 5:
                                LogTagBuildersKt.info(c0Var3, "onDragEntered");
                                c0Var3.f13706p = 3;
                                return true;
                            case 6:
                                LogTagBuildersKt.info(c0Var3, "onDragExited");
                                c0Var3.f13706p = 4;
                                c0Var3.a();
                                c0Var3.b(false);
                                if (c0Var3.f13708r || (i16 = c0Var3.f13701k) == -1) {
                                    return true;
                                }
                                t tVar16 = c0Var3.f13704n;
                                if (tVar16 != null) {
                                    tVar16.d(i16, false);
                                }
                                c0Var3.f13701k = -1;
                                c0Var3.f13703m = -1;
                                c0Var3.f13702l = -1;
                                return true;
                            default:
                                return true;
                        }
                    case 2:
                        gi.k.m(zVar, "this$0");
                        f.o oVar3 = zVar.f13834r;
                        if (oVar3 == null) {
                            gi.k.Z("scrollDragOperator");
                            throw null;
                        }
                        gi.k.l(view, "view");
                        gi.k.l(dragEvent, "event");
                        oVar3.d(view, dragEvent);
                        return true;
                    default:
                        gi.k.m(zVar, "this$0");
                        f.o oVar4 = zVar.f13834r;
                        if (oVar4 == null) {
                            gi.k.Z("scrollDragOperator");
                            throw null;
                        }
                        gi.k.l(view, "view");
                        gi.k.l(dragEvent, "event");
                        oVar4.d(view, dragEvent);
                        return true;
                }
            }
        };
        View view = aVar.f9852k;
        view.setOnDragListener(onDragListener);
        ViewGroup.LayoutParams layoutParams3 = view.getLayoutParams();
        RelativeLayout.LayoutParams layoutParams4 = layoutParams3 instanceof RelativeLayout.LayoutParams ? (RelativeLayout.LayoutParams) layoutParams3 : null;
        if (layoutParams4 != null && !this.f13826j) {
            layoutParams4.removeRule(3);
            layoutParams4.addRule(12);
        }
        if (!this.f13826j) {
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f13828l, "DragAvailableAppStart");
            if (event != null && (flowOnEach2 = FlowKt.onEach(event, new l(this, null))) != null) {
                FlowKt.launchIn(flowOnEach2, this.f13825i.getHoneyPotScope());
            }
            MutableSharedFlow event2 = HoneySharedDataKt.getEvent(this.f13828l, "AddFavorite");
            if (event2 != null && (flowOnEach = FlowKt.onEach(event2, new m(this, null))) != null) {
                FlowKt.launchIn(flowOnEach, this.f13825i.getHoneyPotScope());
            }
            AppsEdgeViewModel appsEdgeViewModel6 = this.f13824h;
            boolean zR = appsEdgeViewModel6.r(gi.k.f12239i);
            MutableStateFlow mutableStateFlow = appsEdgeViewModel6.f7783x;
            if (zR) {
                mutableStateFlow.setValue(1);
            } else {
                mutableStateFlow.setValue(2);
            }
        }
        FlowKt.launchIn(FlowKt.onEach(this.f13824h.P, new n(this, null)), this.f13825i.getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(this.f13824h.Q, new o(this, null)), this.f13825i.getHoneyPotScope());
        this.f13830n = aVar;
        FlowKt.launchIn(FlowKt.onEach(this.f13827k.getIconSource().getIconCacheReset(), new u(this, null)), this.f13825i.getHoneyPotScope());
        i10 = (this.f13823e.getResources().getConfiguration().uiMode & 48) == 32 ? 1 : 0;
        ej.a aVar2 = this.f13830n;
        if (aVar2 == null || (roundedCornerLayout = aVar2.f9851j) == null) {
            return;
        }
        if (((Number) this.f13824h.f7784y.getValue()).intValue() == 1) {
            if (this.f13826j) {
                i6 = i10 != 0 ? R.drawable.apps_edge_single_column_bg_dark : R.drawable.apps_edge_single_column_bg;
            } else {
                i6 = R.drawable.apps_edge_single_column_setting_bg;
            }
        } else if (this.f13826j) {
            i6 = i10 != 0 ? R.drawable.apps_edge_bg_dark : R.drawable.apps_edge_bg;
        } else {
            i6 = R.drawable.apps_edge_setting_bg;
        }
        roundedCornerLayout.setBackgroundResource(i6);
    }

    public final void onDestroy() {
        LogTagBuildersKt.info(this, "onDestroy");
        this.f13825i.onDestroy();
    }

    public final void onPause() {
        LogTagBuildersKt.info(this, "onPause");
        super.onPause();
        this.f13824h.d().setValue(Boolean.TRUE);
        this.f13824h.h().mo181invoke();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void onPostResume() {
        LogTagBuildersKt.info(this, "onPostResume");
        super.onPostResume();
        if (this.f13839x) {
            this.f13839x = false;
            h().update(this.f13823e);
        }
        c0 c0Var = this.f13832p;
        if (c0Var == null) {
            gi.k.Z("dragOperator");
            throw null;
        }
        c0Var.d();
        T value = this.f13824h.n().getValue();
        gi.k.j(value);
        if (((Boolean) value).booleanValue() && this.f13826j) {
            this.f13824h.s();
        }
        this.f13824h.c().setValue(Boolean.valueOf(!KeyguardManagerHelper.INSTANCE.isDeviceLocked(this.f13823e)));
        if (this.f13840y) {
            this.f13824h.y(g());
        }
        BuildersKt__Builders_commonKt.launch$default(this.f13825i.getHoneyPotScope(), null, null, new v(this, null), 3, null);
    }

    public final void onReceiveContentInfo(Bundle bundle) {
        gi.k.m(bundle, "bundle");
        super.onReceiveContentInfo(bundle);
        String string = bundle.getString("action_apps_key");
        LogTagBuildersKt.info(this, "onReceiveContentInfo action=" + string);
        if (gi.k.d(string, "com.samsung.android.app.appsedge.action.panel.start_multi_window_guide_view")) {
            this.f13824h.v();
        }
    }

    public final void onResume() {
        LogTagBuildersKt.info(this, "onResume");
        super.onResume();
    }

    public final void requestCocktailBarOpen() {
        LogTagBuildersKt.info(this, "requestCocktailBarOpen");
        super.requestCocktailBarOpen();
    }
}
