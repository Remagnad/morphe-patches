package vc;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Bundle;
import android.view.ContextThemeWrapper;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.TextView;
import androidx.appcompat.widget.d2;
import androidx.appcompat.widget.f2;
import androidx.appcompat.widget.x1;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.lifecycle.ViewModelLazy;
import androidx.recyclerview.widget.RecyclerView;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.RecentScreen;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.honeyspace.sdk.transition.ContentsAnimation;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.ui.common.SPayHandler;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.entity.HoneySpaceUIComponent;
import com.honeyspace.ui.common.entity.UiLifecycleObserver;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.wrapper.RoleManagerWrapper;
import com.honeyspace.ui.honeypots.recentscreen.viewmodel.RecentscreenViewModel;
import com.samsung.android.gtscell.data.FieldName;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.LinkedHashMap;
import javax.inject.Inject;
import kotlin.jvm.internal.a0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import nm.u;
import r9.l;
import tc.a;
import vc.i;
import xc.m;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends HoneyPot implements HoneyScreen {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final sf.e f24454e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final SystemUiProxy f24455h;

    @Inject
    public HoneyDataSource honeyDataSource;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySystemController f24456i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneySharedData f24457j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final sf.d f24458k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final RecentStyler f24459l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f24460m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ViewModelLazy f24461n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public f2 f24462o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f24463p;

    @Inject
    public SPayHandler payHandler;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public HoneyState f24464q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f24465r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final boolean f24466s;

    static {
        new oc.a();
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public i(Context context, sf.e eVar, SystemUiProxy systemUiProxy, HoneySystemController honeySystemController, HoneySharedData honeySharedData, sf.d dVar, RecentStyler recentStyler) {
        super(context, null, 2, null);
        k.m(context, "context");
        k.m(eVar, "suggestedAppsEnabledState");
        k.m(systemUiProxy, "systemUiProxy");
        k.m(honeySystemController, "systemController");
        k.m(honeySharedData, "honeySharedData");
        k.m(dVar, "needLoadTask");
        k.m(recentStyler, "styler");
        this.f24454e = eVar;
        this.f24455h = systemUiProxy;
        this.f24456i = honeySystemController;
        this.f24457j = honeySharedData;
        this.f24458k = dVar;
        this.f24459l = recentStyler;
        this.f24460m = "RecentscreenPot";
        this.f24461n = new ViewModelLazy(a0.a(RecentscreenViewModel.class), new l(this, 15), new h(this), null, 8, null);
        this.f24463p = context.hashCode();
        this.f24464q = RecentScreen.Normal.INSTANCE;
        this.f24466s = android.support.v4.media.e.i(context) == 1;
    }

    public static final void a(i iVar) {
        iVar.getClass();
        if (ActivityManagerWrapper.getInstance().isLockToAppActive() || !((Boolean) iVar.f24454e.getValue()).booleanValue()) {
            Honey child = iVar.getChild(HoneyType.SUGGESTED_APPS.getType());
            if (child != null) {
                HoneyPot.removeHoney$default(iVar, child, false, 2, null);
                return;
            }
            return;
        }
        HoneyType honeyType = HoneyType.SUGGESTED_APPS;
        if (iVar.hasChild(honeyType.getType())) {
            return;
        }
        ItemGroupData itemGroupData = new ItemGroupData(iVar.getHoneyData().getId() + 2, honeyType.getType(), iVar.getHoneyData().getId(), new HoneyPositionData(0.0f, 0.0f, 0.928f, 0.108f, 0.036f, 0.834f, 0.036f, 0.057f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 65283, (kotlin.jvm.internal.f) null), 0, 0, 0, null, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32752, null);
        iVar.layoutHoney(itemGroupData.getRefPackageName(), itemGroupData.getType(), itemGroupData.getId(), itemGroupData.getPositionData());
    }

    public final void b(final ImageButton imageButton) {
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(getContext(), 2132018057);
        this.f24462o = new f2(contextThemeWrapper, imageButton, 8388613);
        j.k kVar = new j.k(contextThemeWrapper);
        f2 f2Var = this.f24462o;
        if (f2Var == null) {
            k.Z("popupMenu");
            throw null;
        }
        kVar.inflate(R.menu.recents_more_menu, f2Var.f1027a);
        int dimensionPixelSize = this.f24466s ? (-getContext().getResources().getDimensionPixelSize(R.dimen.search_icon_size)) / 2 : getContext().getResources().getDimensionPixelSize(R.dimen.search_icon_size) / 2;
        int i6 = (-getContext().getResources().getDimensionPixelSize(R.dimen.search_icon_size)) / 2;
        f2 f2Var2 = this.f24462o;
        if (f2Var2 == null) {
            k.Z("popupMenu");
            throw null;
        }
        f2Var2.c(dimensionPixelSize, i6);
        f2 f2Var3 = this.f24462o;
        if (f2Var3 == null) {
            k.Z("popupMenu");
            throw null;
        }
        f2Var3.f1030d = new n0.f(8, this);
        f2Var3.f1031e = new d2() { // from class: b1.a
            @Override // androidx.appcompat.widget.d2
            public final void a() {
                View view = imageButton;
                k.m(view, "$view");
                view.clearAnimation();
            }
        };
    }

    public final RecentscreenViewModel c() {
        return (RecentscreenViewModel) this.f24461n.getValue();
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void cancelState() {
        HoneyScreen.DefaultImpls.cancelState(this);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void changeState(HoneyState honeyState, boolean z2, float f10, boolean z3, um.f fVar) {
        k.m(honeyState, "honeyState");
        LogTagBuildersKt.info(this, "changeState : " + honeyState);
        boolean zD = k.d(honeyState, RecentScreen.Transition.INSTANCE);
        Float fValueOf = Float.valueOf(1.0f);
        if (zD) {
            LogTagBuildersKt.info(this, "recent screenAlphaWhileGesture, alpha 0");
            c().f7080t.setValue(Float.valueOf(0.0f));
        } else {
            if (k.d(honeyState, RecentScreen.Normal.INSTANCE) ? true : k.d(honeyState, RecentScreen.NormalLand.INSTANCE)) {
                LogTagBuildersKt.info(this, "recent screenAlphaWhileGesture, alpah 1");
                c().f7080t.setValue(fValueOf);
            }
        }
        BackgroundManager.DefaultImpls.updateProperties$default(getBackgroundManager(), this.f24463p, honeyState, false, !((Boolean) this.f24458k.getValue()).booleanValue() && k.d(this.f24464q, honeyState), 4, null);
        if (z2) {
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            valueAnimatorOfFloat.setDuration(350L);
            valueAnimatorOfFloat.addUpdateListener(new com.honeyspace.transition.anim.d(fVar, this, 3, honeyState));
            valueAnimatorOfFloat.addListener(new r8.j(6, this, honeyState));
            valueAnimatorOfFloat.start();
            return;
        }
        if (fVar != null) {
            Resources resources = ContextExtensionKt.getHomeContext(getContext()).getResources();
            k.l(resources, "context.getHomeContext().resources");
            fVar.invoke(resources, honeyState, fValueOf);
        }
        this.f24464q = honeyState;
    }

    @Override // com.honeyspace.sdk.BackgroundEffectOperator
    public final void checkAndUpdateBackgroundEffect(boolean z2) {
        HoneyScreen.DefaultImpls.checkAndUpdateBackgroundEffect(this, z2);
    }

    @Override // com.honeyspace.sdk.ConfigurationHandler
    public final void configurationChanged(Configuration configuration, int i6, boolean z2) {
        k.m(configuration, FieldName.CONFIG);
        LogTagBuildersKt.info(this, "configurationChanged()");
        c().d(getContext());
        c().e(getContext());
        this.f24458k.setValue(Boolean.FALSE);
        clearHoneys();
        c().A.removeObservers(this);
        c().M.removeObservers(this);
        View rootView = getRootView();
        ViewParent parent = rootView != null ? rootView.getParent() : null;
        k.k(parent, "null cannot be cast to non-null type android.view.ViewGroup");
        ViewGroup viewGroup = (ViewGroup) parent;
        viewGroup.removeViewInLayout(getRootView());
        setRootView(null);
        RecentStyler recentStyler = this.f24459l;
        recentStyler.setRecentStyleData(recentStyler.getRecent(), getHoneyPotScope(), getContext());
        viewGroup.addView(getView());
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        Flow flowOnEach;
        Flow flowOnEach2;
        LogTagBuildersKt.info(this, "createView itemId=" + getHoneyData().getId());
        final int i6 = 0;
        sc.j jVar = (sc.j) DataBindingUtil.inflate(getLayoutInflater(), R.layout.recentscreen_pot_view, null, false);
        setRootView(jVar.getRoot());
        jVar.c(c());
        jVar.setLifecycleOwner(this);
        FrameLayout frameLayout = jVar.f22452k;
        frameLayout.setClipChildren(false);
        RecentscreenViewModel recentscreenViewModelC = c();
        CoroutineScope viewScope = ViewExtensionKt.getViewScope(frameLayout);
        i1.a aVar = new i1.a(22, this, jVar);
        recentscreenViewModelC.getClass();
        k.m(viewScope, "scope");
        recentscreenViewModelC.f7076p.collectTaskChangerOption(viewScope, aVar);
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(frameLayout), null, null, new e(this, jVar, null), 3, null);
        final int i10 = 1;
        if (c().c()) {
            jVar.f22454m.f22467e.setOnClickListener(new View.OnClickListener(this) { // from class: vc.a

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ i f24441h;

                {
                    this.f24441h = this;
                }

                /* JADX WARN: Multi-variable type inference failed */
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    int i11 = i6;
                    i iVar = this.f24441h;
                    switch (i11) {
                        case 0:
                            k.m(iVar, "this$0");
                            iVar.f();
                            break;
                        case 1:
                            k.m(iVar, "this$0");
                            iVar.e();
                            break;
                        case 2:
                            k.m(iVar, "this$0");
                            iVar.f();
                            break;
                        case 3:
                            k.m(iVar, "this$0");
                            iVar.e();
                            break;
                        case 4:
                            k.m(iVar, "this$0");
                            RecentscreenViewModel recentscreenViewModelC2 = iVar.c();
                            tc.a aVar2 = (tc.a) recentscreenViewModelC2.B.getValue();
                            if (aVar2 != null) {
                                Context context = recentscreenViewModelC2.f7067e;
                                String str = aVar2.f23024e;
                                if (str != null) {
                                    k.m(context, "context");
                                    tf.d dVar = new tf.d(context);
                                    tf.a aVar3 = new tf.a();
                                    aVar3.f23049a = "Launch handoff app";
                                    aVar3.f23050b = new Object[]{str};
                                    tf.d.a(dVar, aVar3);
                                    Object[] objArr = {str};
                                    tf.d dVar2 = new tf.d(context);
                                    tf.a aVar4 = new tf.a();
                                    aVar4.f23049a = "Open continuous app";
                                    aVar4.f23050b = objArr;
                                    tf.d.a(dVar2, aVar4);
                                }
                                context.startActivity(aVar2.f23022c);
                            }
                            break;
                        case 5:
                            k.m(iVar, "this$0");
                            iVar.d();
                            break;
                        case 6:
                            k.m(iVar, "this$0");
                            RecentscreenViewModel recentscreenViewModelC3 = iVar.c();
                            recentscreenViewModelC3.getClass();
                            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(recentscreenViewModelC3), null, null, new m(recentscreenViewModelC3, null), 3, null);
                            break;
                        default:
                            k.m(iVar, "this$0");
                            iVar.d();
                            break;
                    }
                }
            });
            sc.h hVar = jVar.f22451j;
            ImageButton imageButton = hVar.f22441e;
            k.l(imageButton, "moreContainerTablet.moreIcon");
            b(imageButton);
            hVar.f22442h.setOnClickListener(new View.OnClickListener(this) { // from class: vc.a

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ i f24441h;

                {
                    this.f24441h = this;
                }

                /* JADX WARN: Multi-variable type inference failed */
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    int i11 = i10;
                    i iVar = this.f24441h;
                    switch (i11) {
                        case 0:
                            k.m(iVar, "this$0");
                            iVar.f();
                            break;
                        case 1:
                            k.m(iVar, "this$0");
                            iVar.e();
                            break;
                        case 2:
                            k.m(iVar, "this$0");
                            iVar.f();
                            break;
                        case 3:
                            k.m(iVar, "this$0");
                            iVar.e();
                            break;
                        case 4:
                            k.m(iVar, "this$0");
                            RecentscreenViewModel recentscreenViewModelC2 = iVar.c();
                            tc.a aVar2 = (tc.a) recentscreenViewModelC2.B.getValue();
                            if (aVar2 != null) {
                                Context context = recentscreenViewModelC2.f7067e;
                                String str = aVar2.f23024e;
                                if (str != null) {
                                    k.m(context, "context");
                                    tf.d dVar = new tf.d(context);
                                    tf.a aVar3 = new tf.a();
                                    aVar3.f23049a = "Launch handoff app";
                                    aVar3.f23050b = new Object[]{str};
                                    tf.d.a(dVar, aVar3);
                                    Object[] objArr = {str};
                                    tf.d dVar2 = new tf.d(context);
                                    tf.a aVar4 = new tf.a();
                                    aVar4.f23049a = "Open continuous app";
                                    aVar4.f23050b = objArr;
                                    tf.d.a(dVar2, aVar4);
                                }
                                context.startActivity(aVar2.f23022c);
                            }
                            break;
                        case 5:
                            k.m(iVar, "this$0");
                            iVar.d();
                            break;
                        case 6:
                            k.m(iVar, "this$0");
                            RecentscreenViewModel recentscreenViewModelC3 = iVar.c();
                            recentscreenViewModelC3.getClass();
                            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(recentscreenViewModelC3), null, null, new m(recentscreenViewModelC3, null), 3, null);
                            break;
                        default:
                            k.m(iVar, "this$0");
                            iVar.d();
                            break;
                    }
                }
            });
        } else {
            final int i11 = 2;
            jVar.f22453l.f22459e.setOnClickListener(new View.OnClickListener(this) { // from class: vc.a

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ i f24441h;

                {
                    this.f24441h = this;
                }

                /* JADX WARN: Multi-variable type inference failed */
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    int i12 = i11;
                    i iVar = this.f24441h;
                    switch (i12) {
                        case 0:
                            k.m(iVar, "this$0");
                            iVar.f();
                            break;
                        case 1:
                            k.m(iVar, "this$0");
                            iVar.e();
                            break;
                        case 2:
                            k.m(iVar, "this$0");
                            iVar.f();
                            break;
                        case 3:
                            k.m(iVar, "this$0");
                            iVar.e();
                            break;
                        case 4:
                            k.m(iVar, "this$0");
                            RecentscreenViewModel recentscreenViewModelC2 = iVar.c();
                            tc.a aVar2 = (tc.a) recentscreenViewModelC2.B.getValue();
                            if (aVar2 != null) {
                                Context context = recentscreenViewModelC2.f7067e;
                                String str = aVar2.f23024e;
                                if (str != null) {
                                    k.m(context, "context");
                                    tf.d dVar = new tf.d(context);
                                    tf.a aVar3 = new tf.a();
                                    aVar3.f23049a = "Launch handoff app";
                                    aVar3.f23050b = new Object[]{str};
                                    tf.d.a(dVar, aVar3);
                                    Object[] objArr = {str};
                                    tf.d dVar2 = new tf.d(context);
                                    tf.a aVar4 = new tf.a();
                                    aVar4.f23049a = "Open continuous app";
                                    aVar4.f23050b = objArr;
                                    tf.d.a(dVar2, aVar4);
                                }
                                context.startActivity(aVar2.f23022c);
                            }
                            break;
                        case 5:
                            k.m(iVar, "this$0");
                            iVar.d();
                            break;
                        case 6:
                            k.m(iVar, "this$0");
                            RecentscreenViewModel recentscreenViewModelC3 = iVar.c();
                            recentscreenViewModelC3.getClass();
                            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(recentscreenViewModelC3), null, null, new m(recentscreenViewModelC3, null), 3, null);
                            break;
                        default:
                            k.m(iVar, "this$0");
                            iVar.d();
                            break;
                    }
                }
            });
            sc.e eVar = jVar.f22450i;
            ImageButton imageButton2 = eVar.f22432e;
            k.l(imageButton2, "moreContainer.moreIcon");
            b(imageButton2);
            final int i12 = 3;
            eVar.f22433h.setOnClickListener(new View.OnClickListener(this) { // from class: vc.a

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ i f24441h;

                {
                    this.f24441h = this;
                }

                /* JADX WARN: Multi-variable type inference failed */
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    int i13 = i12;
                    i iVar = this.f24441h;
                    switch (i13) {
                        case 0:
                            k.m(iVar, "this$0");
                            iVar.f();
                            break;
                        case 1:
                            k.m(iVar, "this$0");
                            iVar.e();
                            break;
                        case 2:
                            k.m(iVar, "this$0");
                            iVar.f();
                            break;
                        case 3:
                            k.m(iVar, "this$0");
                            iVar.e();
                            break;
                        case 4:
                            k.m(iVar, "this$0");
                            RecentscreenViewModel recentscreenViewModelC2 = iVar.c();
                            tc.a aVar2 = (tc.a) recentscreenViewModelC2.B.getValue();
                            if (aVar2 != null) {
                                Context context = recentscreenViewModelC2.f7067e;
                                String str = aVar2.f23024e;
                                if (str != null) {
                                    k.m(context, "context");
                                    tf.d dVar = new tf.d(context);
                                    tf.a aVar3 = new tf.a();
                                    aVar3.f23049a = "Launch handoff app";
                                    aVar3.f23050b = new Object[]{str};
                                    tf.d.a(dVar, aVar3);
                                    Object[] objArr = {str};
                                    tf.d dVar2 = new tf.d(context);
                                    tf.a aVar4 = new tf.a();
                                    aVar4.f23049a = "Open continuous app";
                                    aVar4.f23050b = objArr;
                                    tf.d.a(dVar2, aVar4);
                                }
                                context.startActivity(aVar2.f23022c);
                            }
                            break;
                        case 5:
                            k.m(iVar, "this$0");
                            iVar.d();
                            break;
                        case 6:
                            k.m(iVar, "this$0");
                            RecentscreenViewModel recentscreenViewModelC3 = iVar.c();
                            recentscreenViewModelC3.getClass();
                            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(recentscreenViewModelC3), null, null, new m(recentscreenViewModelC3, null), 3, null);
                            break;
                        default:
                            k.m(iVar, "this$0");
                            iVar.d();
                            break;
                    }
                }
            });
        }
        sc.c cVar = jVar.f22449h;
        final int i13 = 4;
        cVar.f22422i.setOnClickListener(new View.OnClickListener(this) { // from class: vc.a

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ i f24441h;

            {
                this.f24441h = this;
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                int i14 = i13;
                i iVar = this.f24441h;
                switch (i14) {
                    case 0:
                        k.m(iVar, "this$0");
                        iVar.f();
                        break;
                    case 1:
                        k.m(iVar, "this$0");
                        iVar.e();
                        break;
                    case 2:
                        k.m(iVar, "this$0");
                        iVar.f();
                        break;
                    case 3:
                        k.m(iVar, "this$0");
                        iVar.e();
                        break;
                    case 4:
                        k.m(iVar, "this$0");
                        RecentscreenViewModel recentscreenViewModelC2 = iVar.c();
                        tc.a aVar2 = (tc.a) recentscreenViewModelC2.B.getValue();
                        if (aVar2 != null) {
                            Context context = recentscreenViewModelC2.f7067e;
                            String str = aVar2.f23024e;
                            if (str != null) {
                                k.m(context, "context");
                                tf.d dVar = new tf.d(context);
                                tf.a aVar3 = new tf.a();
                                aVar3.f23049a = "Launch handoff app";
                                aVar3.f23050b = new Object[]{str};
                                tf.d.a(dVar, aVar3);
                                Object[] objArr = {str};
                                tf.d dVar2 = new tf.d(context);
                                tf.a aVar4 = new tf.a();
                                aVar4.f23049a = "Open continuous app";
                                aVar4.f23050b = objArr;
                                tf.d.a(dVar2, aVar4);
                            }
                            context.startActivity(aVar2.f23022c);
                        }
                        break;
                    case 5:
                        k.m(iVar, "this$0");
                        iVar.d();
                        break;
                    case 6:
                        k.m(iVar, "this$0");
                        RecentscreenViewModel recentscreenViewModelC3 = iVar.c();
                        recentscreenViewModelC3.getClass();
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(recentscreenViewModelC3), null, null, new m(recentscreenViewModelC3, null), 3, null);
                        break;
                    default:
                        k.m(iVar, "this$0");
                        iVar.d();
                        break;
                }
            }
        });
        cVar.f22422i.setOnTouchListener(new x1(getContext(), new d(this, i10)));
        TextView textView = cVar.f22420e;
        k.l(textView, "handOffContainer.appLabel");
        k9.c.O0(textView);
        TextView textView2 = cVar.f22426m;
        k.l(textView2, "handOffContainer.senderName");
        k9.c.O0(textView2);
        TextView textView3 = cVar.f22425l;
        k.l(textView3, "handOffContainer.openButton");
        k9.c.O0(textView3);
        final int i14 = 7;
        c().A.observe(this, new com.honeyspace.ui.common.d(i14, new a2.c(23, jVar, this)));
        sc.a aVar2 = jVar.f22448e;
        final int i15 = 5;
        aVar2.f22406i.setOnClickListener(new View.OnClickListener(this) { // from class: vc.a

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ i f24441h;

            {
                this.f24441h = this;
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                int i16 = i15;
                i iVar = this.f24441h;
                switch (i16) {
                    case 0:
                        k.m(iVar, "this$0");
                        iVar.f();
                        break;
                    case 1:
                        k.m(iVar, "this$0");
                        iVar.e();
                        break;
                    case 2:
                        k.m(iVar, "this$0");
                        iVar.f();
                        break;
                    case 3:
                        k.m(iVar, "this$0");
                        iVar.e();
                        break;
                    case 4:
                        k.m(iVar, "this$0");
                        RecentscreenViewModel recentscreenViewModelC2 = iVar.c();
                        tc.a aVar3 = (tc.a) recentscreenViewModelC2.B.getValue();
                        if (aVar3 != null) {
                            Context context = recentscreenViewModelC2.f7067e;
                            String str = aVar3.f23024e;
                            if (str != null) {
                                k.m(context, "context");
                                tf.d dVar = new tf.d(context);
                                tf.a aVar4 = new tf.a();
                                aVar4.f23049a = "Launch handoff app";
                                aVar4.f23050b = new Object[]{str};
                                tf.d.a(dVar, aVar4);
                                Object[] objArr = {str};
                                tf.d dVar2 = new tf.d(context);
                                tf.a aVar5 = new tf.a();
                                aVar5.f23049a = "Open continuous app";
                                aVar5.f23050b = objArr;
                                tf.d.a(dVar2, aVar5);
                            }
                            context.startActivity(aVar3.f23022c);
                        }
                        break;
                    case 5:
                        k.m(iVar, "this$0");
                        iVar.d();
                        break;
                    case 6:
                        k.m(iVar, "this$0");
                        RecentscreenViewModel recentscreenViewModelC3 = iVar.c();
                        recentscreenViewModelC3.getClass();
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(recentscreenViewModelC3), null, null, new m(recentscreenViewModelC3, null), 3, null);
                        break;
                    default:
                        k.m(iVar, "this$0");
                        iVar.d();
                        break;
                }
            }
        });
        final int i16 = 6;
        aVar2.f22405h.setOnClickListener(new View.OnClickListener(this) { // from class: vc.a

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ i f24441h;

            {
                this.f24441h = this;
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                int i17 = i16;
                i iVar = this.f24441h;
                switch (i17) {
                    case 0:
                        k.m(iVar, "this$0");
                        iVar.f();
                        break;
                    case 1:
                        k.m(iVar, "this$0");
                        iVar.e();
                        break;
                    case 2:
                        k.m(iVar, "this$0");
                        iVar.f();
                        break;
                    case 3:
                        k.m(iVar, "this$0");
                        iVar.e();
                        break;
                    case 4:
                        k.m(iVar, "this$0");
                        RecentscreenViewModel recentscreenViewModelC2 = iVar.c();
                        tc.a aVar3 = (tc.a) recentscreenViewModelC2.B.getValue();
                        if (aVar3 != null) {
                            Context context = recentscreenViewModelC2.f7067e;
                            String str = aVar3.f23024e;
                            if (str != null) {
                                k.m(context, "context");
                                tf.d dVar = new tf.d(context);
                                tf.a aVar4 = new tf.a();
                                aVar4.f23049a = "Launch handoff app";
                                aVar4.f23050b = new Object[]{str};
                                tf.d.a(dVar, aVar4);
                                Object[] objArr = {str};
                                tf.d dVar2 = new tf.d(context);
                                tf.a aVar5 = new tf.a();
                                aVar5.f23049a = "Open continuous app";
                                aVar5.f23050b = objArr;
                                tf.d.a(dVar2, aVar5);
                            }
                            context.startActivity(aVar3.f23022c);
                        }
                        break;
                    case 5:
                        k.m(iVar, "this$0");
                        iVar.d();
                        break;
                    case 6:
                        k.m(iVar, "this$0");
                        RecentscreenViewModel recentscreenViewModelC3 = iVar.c();
                        recentscreenViewModelC3.getClass();
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(recentscreenViewModelC3), null, null, new m(recentscreenViewModelC3, null), 3, null);
                        break;
                    default:
                        k.m(iVar, "this$0");
                        iVar.d();
                        break;
                }
            }
        });
        aVar2.f22407j.setOnClickListener(new View.OnClickListener(this) { // from class: vc.a

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ i f24441h;

            {
                this.f24441h = this;
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                int i17 = i14;
                i iVar = this.f24441h;
                switch (i17) {
                    case 0:
                        k.m(iVar, "this$0");
                        iVar.f();
                        break;
                    case 1:
                        k.m(iVar, "this$0");
                        iVar.e();
                        break;
                    case 2:
                        k.m(iVar, "this$0");
                        iVar.f();
                        break;
                    case 3:
                        k.m(iVar, "this$0");
                        iVar.e();
                        break;
                    case 4:
                        k.m(iVar, "this$0");
                        RecentscreenViewModel recentscreenViewModelC2 = iVar.c();
                        tc.a aVar3 = (tc.a) recentscreenViewModelC2.B.getValue();
                        if (aVar3 != null) {
                            Context context = recentscreenViewModelC2.f7067e;
                            String str = aVar3.f23024e;
                            if (str != null) {
                                k.m(context, "context");
                                tf.d dVar = new tf.d(context);
                                tf.a aVar4 = new tf.a();
                                aVar4.f23049a = "Launch handoff app";
                                aVar4.f23050b = new Object[]{str};
                                tf.d.a(dVar, aVar4);
                                Object[] objArr = {str};
                                tf.d dVar2 = new tf.d(context);
                                tf.a aVar5 = new tf.a();
                                aVar5.f23049a = "Open continuous app";
                                aVar5.f23050b = objArr;
                                tf.d.a(dVar2, aVar5);
                            }
                            context.startActivity(aVar3.f23022c);
                        }
                        break;
                    case 5:
                        k.m(iVar, "this$0");
                        iVar.d();
                        break;
                    case 6:
                        k.m(iVar, "this$0");
                        RecentscreenViewModel recentscreenViewModelC3 = iVar.c();
                        recentscreenViewModelC3.getClass();
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(recentscreenViewModelC3), null, null, new m(recentscreenViewModelC3, null), 3, null);
                        break;
                    default:
                        k.m(iVar, "this$0");
                        iVar.d();
                        break;
                }
            }
        });
        HoneySharedData honeySharedData = this.f24457j;
        MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "OpenRecents");
        if (event != null && (flowOnEach2 = FlowKt.onEach(event, new b(this, null))) != null) {
            FlowKt.launchIn(flowOnEach2, ViewExtensionKt.getViewScope(frameLayout));
        }
        MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "CloseRecents");
        if (event2 != null && (flowOnEach = FlowKt.onEach(event2, new c(this, null))) != null) {
            FlowKt.launchIn(flowOnEach, ViewExtensionKt.getViewScope(frameLayout));
        }
        c().M.observe(this, new com.honeyspace.ui.common.d(8, new d(this, i6)));
        View root = jVar.getRoot();
        k.l(root, "root");
        return root;
    }

    public final void d() {
        LogTagBuildersKt.info(this, "showFgsManagerDialog(): fgsNum = " + c().f7084y.getValue());
        Context context = getContext();
        k.m(context, "context");
        tf.d dVar = new tf.d(context);
        tf.a aVar = new tf.a();
        aVar.f23049a = "Select FGS";
        tf.d.a(dVar, aVar);
        this.f24455h.showFgsManagerDialog();
    }

    public final void e() {
        f2 f2Var = this.f24462o;
        if (f2Var == null) {
            k.Z("popupMenu");
            throw null;
        }
        f2Var.d();
        Context context = getContext();
        k.m(context, "context");
        tf.d dVar = new tf.d(context);
        tf.a aVar = new tf.a();
        aVar.f23049a = "More options";
        tf.d.a(dVar, aVar);
    }

    public final void f() {
        int i6 = 0;
        int i10 = 1;
        if (RoleManagerWrapper.INSTANCE.isDefaultHome(getContext())) {
            View rootView = getRootView();
            if (rootView != null) {
                ShellTransition.Info targetView = new ShellTransition.Info(i6, i10, null).setTargetView(rootView);
                Intent flags = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.HOME").setFlags(268435456);
                k.l(flags, "Intent(Intent.ACTION_MAI…t.FLAG_ACTIVITY_NEW_TASK)");
                Intent intentPutExtra = flags.putExtra(HoneySpaceUIComponent.ENTER_SEARCH_SCREEN, true);
                k.l(intentPutExtra, "createHomeIntent().putEx…NTER_SEARCH_SCREEN, true)");
                this.f24456i.startCloseRecents(targetView.setIntent(intentPutExtra).setType(ShellTransition.Type.RECENTS_CLOSE));
            }
        } else {
            Intent intentAddFlags = new Intent().setClassName(getContext(), "com.sec.android.app.launcher.search.SearchActivity").addFlags(268468224);
            k.l(intentAddFlags, "Intent()\n               …t.FLAG_ACTIVITY_NEW_TASK)");
            getContext().startActivity(intentAddFlags);
            getHoneyScreenManager().gotoScreen(HomeScreen.Normal.INSTANCE);
        }
        Context context = getContext();
        k.m(context, "context");
        tf.d dVar = new tf.d(context);
        tf.a aVar = new tf.a();
        aVar.f23049a = "Select search";
        tf.d.a(dVar, aVar);
        SALoggingUtils.INSTANCE.sendEvent(SALogging.Constants.Screen.FINDER_PAGE, (12 & 2) != 0 ? "" : SALogging.Constants.Event.START_FINDER_FROM, (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : u.v0(new mm.f("det", "RECENTS")));
    }

    public final void g(boolean z2) {
        LogTagBuildersKt.info(this, "startHome");
        int i6 = 1;
        if (ActivityManagerWrapper.getInstance().isLockToAppActive()) {
            Context context = getContext();
            k.k(context, "null cannot be cast to non-null type android.app.Activity");
            ((Activity) context).moveTaskToBack(true);
            return;
        }
        View rootView = getRootView();
        if (rootView != null) {
            ShellTransition.Info targetView = new ShellTransition.Info(0, i6, null).setTargetView(rootView);
            Intent flags = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.HOME").setFlags(268435456);
            k.l(flags, "Intent(Intent.ACTION_MAI…t.FLAG_ACTIVITY_NEW_TASK)");
            Intent intentPutExtra = flags.putExtra("extra_close_all_open_views", false);
            k.l(intentPutExtra, "createHomeIntent()\n     …SE_ALL_OPEN_VIEWS, false)");
            this.f24456i.startCloseRecents(targetView.setIntent(intentPutExtra).setType(ShellTransition.Type.RECENTS_CLOSE).setNeedContentsAnimation(!z2));
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final int getContextHash() {
        return this.f24463p;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final HoneyState getCurrentChangeState() {
        return this.f24464q;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final HoneyState getCurrentHoneyState() {
        return this.f24464q;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final HoneyScreen.Name getName() {
        return RecentScreen.Normal.INSTANCE.getScreenName();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f24460m;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void hide() {
        c().T.setValue(Boolean.FALSE);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.HoneyScreen
    public final boolean isStandAlone() {
        return false;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void layoutHoney(String str, String str2, int i6, HoneyPositionData honeyPositionData) {
        k.m(str2, SALogging.Constants.Detail.KEY_TYPE);
        k.m(honeyPositionData, "positionData");
        LogTagBuildersKt.info(this, "layoutHoney() honeyGroup=" + str2 + ", " + i6);
        Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this, str, str2, i6, null, 8, null);
        if (honeyCreateHoney$default != null) {
            View view = honeyCreateHoney$default.getView();
            LogTagBuildersKt.info(this, "apply() honey=" + honeyCreateHoney$default + " view=" + view);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
            View rootView = getRootView();
            if (rootView != null) {
                if (k.d(honeyCreateHoney$default.getType(), HoneyType.TASKLIST.getType())) {
                    ((ViewGroup) rootView).addView(view, 0, layoutParams);
                } else {
                    ((ViewGroup) rootView).addView(view, layoutParams);
                }
            }
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onActivityResult(ActivityResultInfo activityResultInfo) {
        HoneyScreen.DefaultImpls.onActivityResult(this, activityResultInfo);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onCancelScreenAnimation() {
        HoneyScreen.DefaultImpls.onCancelScreenAnimation(this);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onPlayStarted(HoneyState honeyState, long j10) {
        HoneyScreen.DefaultImpls.onPlayStarted(this, honeyState, j10);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onSaveInstanceState(Bundle bundle) {
        HoneyScreen.DefaultImpls.onSaveInstanceState(this, bundle);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onShown() {
        HoneyScreen.DefaultImpls.onShown(this);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onUpdateWindowBounds() {
        LogTagBuildersKt.warn(this, "onUpdateWindowBounds");
        RecentStyler recentStyler = this.f24459l;
        recentStyler.setRecentStyleData(recentStyler.getRecent(), getHoneyPotScope(), getContext());
        c().d(getContext());
        super.onUpdateWindowBounds();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        super.onViewCreated();
        ContentsAnimation.DefaultImpls.updateBackground$default(getHoneyScreenManager(), this.f24464q, false, 2, null);
        Object systemService = getContext().getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        k.l(((WindowManager) systemService).getCurrentWindowMetrics().getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.systemBars()), "context.getSystemService…ystemBars()\n            )");
        BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new g(this, null), 3, null);
        View rootView = getRootView();
        if (rootView != null) {
            FlowKt.launchIn(FlowKt.onEach(this.f24454e, new f(this, null)), ViewExtensionKt.getViewScope(rootView));
        }
        observeUiLifecycle(new UiLifecycleObserver() { // from class: com.honeyspace.ui.honeypots.recentscreen.presentation.RecentscreenPot$onViewCreated$2
            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onPause(LifecycleOwner lifecycleOwner) {
                k.m(lifecycleOwner, "owner");
                i iVar = this.f7061e;
                LogTagBuildersKt.info(iVar, "onPause() called");
                f2 f2Var = iVar.f24462o;
                if (f2Var == null) {
                    k.Z("popupMenu");
                    throw null;
                }
                if (f2Var.b()) {
                    f2 f2Var2 = iVar.f24462o;
                    if (f2Var2 == null) {
                        k.Z("popupMenu");
                        throw null;
                    }
                    f2Var2.a();
                }
                MutableLiveData mutableLiveData = iVar.c().f7085z;
                Boolean bool = Boolean.FALSE;
                mutableLiveData.setValue(bool);
                MutableStateFlow state = HoneySharedDataKt.getState(iVar.f24457j, "RecentShowing");
                if (state == null) {
                    return;
                }
                state.setValue(bool);
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onResume(LifecycleOwner lifecycleOwner) {
                k.m(lifecycleOwner, "owner");
                i iVar = this.f7061e;
                LogTagBuildersKt.info(iVar, "onResume() called");
                RecentscreenViewModel recentscreenViewModelC = iVar.c();
                MutableLiveData mutableLiveData = recentscreenViewModelC.V;
                Integer num = (Integer) recentscreenViewModelC.f7072l.get(GlobalSettingKeys.INSTANCE.getMINIMAL_BATTERY_USE()).getValue();
                mutableLiveData.setValue(Boolean.valueOf(num != null && num.intValue() == 1));
                RecentscreenViewModel recentscreenViewModelC2 = iVar.c();
                MutableLiveData mutableLiveData2 = recentscreenViewModelC2.f7085z;
                a aVar = (a) recentscreenViewModelC2.B.getValue();
                mutableLiveData2.setValue(Boolean.valueOf((aVar != null ? aVar.f23022c : null) != null));
                SPayHandler sPayHandler = iVar.payHandler;
                if (sPayHandler == null) {
                    k.Z("payHandler");
                    throw null;
                }
                sPayHandler.updateSpayHandler(false, true);
                MutableStateFlow state = HoneySharedDataKt.getState(iVar.f24457j, "RecentShowing");
                if (state == null) {
                    return;
                }
                state.setValue(Boolean.TRUE);
            }
        });
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void play(HoneyState honeyState, float f10, boolean z2, boolean z3, um.g gVar) {
        HoneyScreen.DefaultImpls.play(this, honeyState, f10, z2, z3, gVar);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void playContentAnimator(ContentsAnimation.Type type, float f10, boolean z2, boolean z3) {
        View childAt;
        int width;
        k.m(type, SALogging.Constants.Detail.KEY_TYPE);
        View rootView = getRootView();
        ViewGroup viewGroup = rootView instanceof ViewGroup ? (ViewGroup) rootView : null;
        if (viewGroup != null) {
            boolean z9 = false;
            View childAt2 = viewGroup.getChildAt(0);
            if (childAt2 != null) {
                ViewGroup viewGroup2 = childAt2 instanceof ViewGroup ? (ViewGroup) childAt2 : null;
                if (viewGroup2 == null || (childAt = viewGroup2.getChildAt(0)) == null) {
                    return;
                }
                if (childAt instanceof RecyclerView) {
                    RecyclerView recyclerView = (RecyclerView) childAt;
                    androidx.recyclerview.widget.x1 layoutManager = recyclerView.getLayoutManager();
                    if (layoutManager != null && layoutManager.i()) {
                        z9 = true;
                    }
                    if (z9) {
                        View rootView2 = getRootView();
                        k.k(rootView2, "null cannot be cast to non-null type android.view.ViewGroup");
                        recyclerView.setTranslationY((-((ViewGroup) rootView2).getHeight()) * 2.0f * f10);
                        return;
                    }
                }
                if (this.f24466s) {
                    View rootView3 = getRootView();
                    k.k(rootView3, "null cannot be cast to non-null type android.view.ViewGroup");
                    width = ((ViewGroup) rootView3).getWidth();
                } else {
                    View rootView4 = getRootView();
                    k.k(rootView4, "null cannot be cast to non-null type android.view.ViewGroup");
                    width = -((ViewGroup) rootView4).getWidth();
                }
                childAt.setTranslationX(width * 2.0f * f10);
            }
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void preHide() {
        HoneyScreen.DefaultImpls.preHide(this);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void preShown(boolean z2) {
        HoneyScreen.DefaultImpls.preShown(this, z2);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void setCurrentHoneyState(HoneyState honeyState) {
        k.m(honeyState, "<set-?>");
        this.f24464q = honeyState;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void setStandAlone() {
        setStandAlone(false);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void show(HoneyState honeyState, boolean z2, um.f fVar) {
        k.m(honeyState, "honeyState");
        c().T.setValue(Boolean.TRUE);
    }
}
