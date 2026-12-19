package r9;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ContentResolver;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Log;
import android.util.MathUtils;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.fragment.app.n0;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.ViewModelLazy;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.x1;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.FinderScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.HoneyWindowController;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.transition.ContentsAnimation;
import com.honeyspace.search.ui.honeypot.presentation.content.ContentsViewModel;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.EnterAnimateRecyclerView;
import com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.entity.UiLifecycleObserver;
import com.honeyspace.ui.common.entity.ViewModelRetainPolicy;
import com.honeyspace.ui.common.util.InterpolatorUtil;
import com.honeyspace.ui.common.wrapper.RoleManagerWrapper;
import com.samsung.android.gtscell.data.FieldName;
import com.sec.android.app.launcher.R;
import d9.i0;
import d9.x0;
import d9.z0;
import f9.d0;
import f9.f0;
import f9.j2;
import f9.k2;
import f9.p1;
import f9.s;
import f9.t0;
import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import kotlin.jvm.internal.a0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import o9.k0;
import r9.f;
import r9.n;
import s9.p0;

/* JADX INFO: loaded from: classes.dex */
public final class n extends HoneyPot implements HoneyScreen, View.OnUnhandledKeyEventListener {
    public boolean A;
    public final String B;
    public CoroutineScope C;
    public aa.a D;
    public final j E;
    public final h F;
    public Runnable G;
    public View H;
    public final h I;
    public int J;
    public int K;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySystemController f21410e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final o9.h f21411h;

    @Inject
    public HoneyWindowController honeyWindowController;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final y9.b f21412i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final o9.k f21413j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final k2 f21414k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final t0 f21415l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final p1 f21416m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final WhiteBgColorUpdater f21417n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final h9.b f21418o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final DeviceStatusSource f21419p;

    @Inject
    public PreferenceDataSource preferenceDataSource;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final q f21420q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ba.e f21421r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final s f21422s;

    @Inject
    public e9.d searchHoneyPotManager;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final HoneySharedData f21423t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final ViewModelLazy f21424u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final ViewModelLazy f21425v;
    public HoneyState w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final FinderScreen.Normal f21426x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f21427y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public HoneyScreen.Name f21428z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public n(Context context, HoneySystemController honeySystemController, o9.h hVar, y9.b bVar, o9.k kVar, k2 k2Var, t0 t0Var, p1 p1Var, WhiteBgColorUpdater whiteBgColorUpdater, h9.b bVar2, DeviceStatusSource deviceStatusSource, q qVar, ba.e eVar, s sVar, HoneySharedData honeySharedData) {
        super(context, ViewModelRetainPolicy.HONEY_POT);
        gi.k.m(context, "context");
        gi.k.m(honeySystemController, "honeySystemController");
        gi.k.m(hVar, "honeyPotManager");
        gi.k.m(bVar, "sipController");
        gi.k.m(kVar, "initializableProvider");
        gi.k.m(k2Var, "tipCardDataManager");
        gi.k.m(t0Var, "preferenceManager");
        gi.k.m(p1Var, "searchableManager");
        gi.k.m(whiteBgColorUpdater, "whiteBgColorUpdater");
        gi.k.m(bVar2, "configurationSource");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(qVar, "searchUI");
        gi.k.m(eVar, "privacyUI");
        gi.k.m(sVar, "foldStateManager");
        gi.k.m(honeySharedData, "honeySharedData");
        this.f21410e = honeySystemController;
        this.f21411h = hVar;
        this.f21412i = bVar;
        this.f21413j = kVar;
        this.f21414k = k2Var;
        this.f21415l = t0Var;
        this.f21416m = p1Var;
        this.f21417n = whiteBgColorUpdater;
        this.f21418o = bVar2;
        this.f21419p = deviceStatusSource;
        this.f21420q = qVar;
        this.f21421r = eVar;
        this.f21422s = sVar;
        this.f21423t = honeySharedData;
        int i6 = 0;
        this.f21424u = new ViewModelLazy(a0.a(InputViewModel.class), new l(this, i6), new k(this), null, 8, null);
        this.f21425v = new ViewModelLazy(a0.a(ContentsViewModel.class), new l(this, 1), new m(this), null, 8, null);
        FinderScreen.Normal normal = FinderScreen.Normal.INSTANCE;
        this.w = normal;
        this.f21426x = normal;
        this.f21427y = context.hashCode();
        this.f21428z = HoneyScreen.Name.FINDER;
        this.A = true;
        this.B = "key_keyword";
        this.J = 1;
        this.D = new n0(i6, this);
        MutableStateFlow state = HoneySharedDataKt.getState(honeySharedData, "IsNewDex");
        int i10 = state != null && ((Boolean) state.getValue()).booleanValue() ? 4 : 1;
        this.J = i10;
        LogTagBuildersKt.info(this, "init currentDeviceMode : ".concat(i4.e.C(i10)));
        this.E = new j(this);
        this.F = new h(this);
        this.K = e();
        this.G = new f(this, i6);
        hVar.f18655a = new h(this);
        this.I = new h(this);
    }

    public final void a() {
        Flow flowOnEach;
        this.C = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getDefault()));
        MutableStateFlow state = HoneySharedDataKt.getState(this.f21423t, "IsNewDex");
        if (state != null && (flowOnEach = FlowKt.onEach(state, new i(this, null))) != null) {
            CoroutineScope coroutineScope = this.C;
            if (coroutineScope == null) {
                gi.k.Z("searchHoneyPotScope");
                throw null;
            }
            if (FlowKt.launchIn(flowOnEach, coroutineScope) != null) {
                return;
            }
        }
        LogTagBuildersKt.info(this, "getState is null");
    }

    public final View b() {
        p9.d dVar = new p9.d(getContext(), this.K, this.f21419p);
        q qVar = this.f21420q;
        qVar.e(dVar);
        qVar.c(this.F);
        qVar.d(this.I);
        boolean z2 = getContext().getResources().getConfiguration().semDesktopModeEnabled == 1;
        ViewModelLazy viewModelLazy = this.f21424u;
        ((InputViewModel) viewModelLazy.getValue()).d(k(), z2);
        d().b(this.J);
        d().c(this.E);
        Configuration configuration = getContext().getResources().getConfiguration();
        gi.k.l(configuration, "context.resources.configuration");
        this.f21418o.a(configuration);
        View viewA = qVar.a(getContext(), this, (InputViewModel) viewModelLazy.getValue(), d());
        viewA.setVisibility(8);
        viewA.addOnUnhandledKeyEventListener(this);
        return viewA;
    }

    public final View c() {
        LogTagBuildersKt.info(this, "getAlphaAnimView : " + n());
        if (n()) {
            return getView();
        }
        View viewFindViewById = getView().findViewById(R.id.content_area);
        gi.k.l(viewFindViewById, "getView().findViewById(R.id.content_area)");
        return viewFindViewById;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void cancelState() {
        HoneyScreen.DefaultImpls.cancelState(this);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void changeState(HoneyState honeyState, boolean z2, float f10, boolean z3, um.f fVar) {
        gi.k.m(honeyState, "honeyState");
        LogTagBuildersKt.info(this, "changeState: " + honeyState.getScreenName() + "_" + z2 + "_" + f10);
        if (n()) {
            return;
        }
        boolean zIsDefaultHome = (!getHoneySpaceInfo().isHomeOnlySpace()) & RoleManagerWrapper.INSTANCE.isDefaultHome(getContext());
        q qVar = this.f21420q;
        EnterAnimateRecyclerView enterAnimateRecyclerView = qVar.f21438h.f22248g;
        if (enterAnimateRecyclerView != null) {
            enterAnimateRecyclerView.setAnimationEnabled(zIsDefaultHome);
        }
        qVar.f21437e.b();
        BackgroundManager.DefaultImpls.updateProperties$default(getBackgroundManager(), this.f21427y, honeyState, false, false, 12, null);
        if (o()) {
            this.f21412i.c(150L);
        }
    }

    @Override // com.honeyspace.sdk.BackgroundEffectOperator
    public final void checkAndUpdateBackgroundEffect(boolean z2) {
        HoneyScreen.DefaultImpls.checkAndUpdateBackgroundEffect(this, z2);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void clearHoneys() {
        super.clearHoneys();
        Log.i("SearchHoneyPot", "clearHoneys");
    }

    @Override // com.honeyspace.sdk.ConfigurationHandler
    public final void configurationChanged(Configuration configuration, int i6, boolean z2) {
        x1 layoutManager;
        gi.k.m(configuration, FieldName.CONFIG);
        LogTagBuildersKt.info(this, "configurationChanged: " + configuration);
        if (n()) {
            ba.e eVar = this.f21421r;
            eVar.getClass();
            x0 x0Var = eVar.f3659f;
            if (x0Var == null) {
                gi.k.Z("viewBinding");
                throw null;
            }
            View root = x0Var.getRoot();
            root.setBackgroundColor(root.getContext().getColor(R.color.privacy_background_color));
            eVar.f3664k = false;
            if (eVar.f3663j) {
                eVar.a();
                eVar.c(true);
            }
        }
        this.K = e();
        p9.d dVar = new p9.d(getContext(), this.K, this.f21419p);
        q qVar = this.f21420q;
        qVar.getClass();
        qVar.f21442l = dVar;
        if (configuration.isNightModeActive() != aa.p.f300k) {
            aa.p.f300k = configuration.isNightModeActive();
            if (aa.p.f296e != null) {
                Context context = aa.p.f297h;
                if (context == null) {
                    gi.k.Z("context");
                    throw null;
                }
                um.c cVar = aa.p.f298i;
                if (cVar == null) {
                    gi.k.Z("onConfirmedCallback");
                    throw null;
                }
                um.a aVar = aa.p.f299j;
                if (aVar == null) {
                    gi.k.Z("onCanceledCallback");
                    throw null;
                }
                aa.p.c(context, cVar, aVar);
            }
        }
        p0 p0Var = qVar.f21438h;
        p0Var.getClass();
        EnterAnimateRecyclerView enterAnimateRecyclerView = p0Var.f22248g;
        if (enterAnimateRecyclerView != null) {
            x1 layoutManager2 = enterAnimateRecyclerView.getLayoutManager();
            Parcelable parcelableM0 = layoutManager2 != null ? layoutManager2.m0() : null;
            k1 adapter = enterAnimateRecyclerView.getAdapter();
            gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.search.ui.honeypot.presentation.content.card.CardAdapter");
            t9.b bVar = (t9.b) adapter;
            Resources resources = enterAnimateRecyclerView.getContext().getResources();
            gi.k.l(resources, "recyclerView.context.resources");
            for (t9.a aVar2 : bVar.f22904i) {
                aVar2.getClass();
                try {
                    int i10 = aVar2.f22883g;
                    if (i10 != -1) {
                        aVar2.f22882f = resources.getInteger(i10);
                    } else {
                        um.a aVar3 = aVar2.f22898v;
                        if (aVar3 != null) {
                            int iIntValue = ((Number) aVar3.mo181invoke()).intValue();
                            aVar2.f22882f = iIntValue;
                            aVar2.f22891o = iIntValue;
                            aVar2.f22900y = aVar2.B ? aVar2.f22901z : aVar2.f22899x;
                        }
                    }
                    int i11 = aVar2.f22892p;
                    if (i11 != -1) {
                        aVar2.f22891o = resources.getInteger(i11);
                    }
                    int iB = aVar2.b(aVar2.f22891o);
                    aVar2.f22899x = iB;
                    if (!aVar2.B) {
                        int size = aVar2.f22880d.size();
                        if (iB > size) {
                            iB = size;
                        }
                        aVar2.f22900y = iB;
                    }
                } catch (Resources.NotFoundException unused) {
                    Log.i(aVar2.f22897u, "resource not found.");
                }
            }
            bVar.notifyDataSetChanged();
            enterAnimateRecyclerView.setAdapter(adapter);
            if (parcelableM0 != null && (layoutManager = enterAnimateRecyclerView.getLayoutManager()) != null) {
                layoutManager.l0(parcelableM0);
            }
            p0.b(enterAnimateRecyclerView);
        }
        aa.g gVar = qVar.f21437e;
        gVar.getClass();
        i0 i0Var = gVar.f278n;
        if (i0Var != null) {
            Context context2 = i0Var.getRoot().getContext();
            i0Var.getRoot().setBackground(context2.getDrawable(R.drawable.search_input_background));
            int color = context2.getColor(R.color.searchview_text_color);
            EditText editText = i0Var.f8466h;
            editText.setTextColor(color);
            editText.setHintTextColor(context2.getColor(R.color.search_bar_title_text_color));
            i0Var.f8469k.setBackgroundResource(R.drawable.search_ripple_background_oval);
            i0Var.f8468j.setBackgroundResource(R.drawable.search_ripple_background_oval);
            i0Var.f8465e.setBackgroundResource(R.drawable.search_ripple_background_oval);
        }
        z0 z0Var = qVar.f21443m;
        if (z0Var != null) {
            p9.d dVar2 = qVar.f21442l;
            if (dVar2 == null) {
                gi.k.Z("layoutStyle");
                throw null;
            }
            z0Var.d(dVar2);
        }
        this.f21418o.a(configuration);
        ContentsViewModel contentsViewModelD = d();
        Context context3 = getContext();
        contentsViewModelD.getClass();
        gi.k.m(context3, "context");
        o9.f fVar = contentsViewModelD.f6325j;
        fVar.getClass();
        for (Map.Entry entry : fVar.f18642i.entrySet()) {
            ((MutableStateFlow) entry.getValue()).setValue(fVar.b(context3, (String) entry.getKey(), (MutableStateFlow) entry.getValue()));
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        LogTagBuildersKt.info(this, "createView " + this);
        if (this.H == null) {
            this.H = b();
        }
        if (!n()) {
            View view = this.H;
            return view == null ? b() : view;
        }
        int i6 = 1;
        if (!k()) {
            g().f9256c = new f(this, i6);
        }
        ba.e eVar = this.f21421r;
        eVar.getClass();
        h hVar = this.I;
        gi.k.m(hVar, "gestureListener");
        y9.a aVar = eVar.f3657d;
        aVar.f25989p = hVar;
        eVar.f3660g = new h(this);
        Context context = eVar.f3654a;
        gi.k.m(context, "context");
        eVar.f3658e = !f9.o.a() ? false : context.getSharedPreferences("pref_data_confirm", 0).getBoolean("key_data_confirm_not_show_again", true) ? 1 : 3;
        eVar.b(context);
        ViewDataBinding viewDataBindingInflate = DataBindingUtil.inflate(LayoutInflater.from(context), R.layout.privacy_layout, new FrameLayout(context), false);
        ((x0) viewDataBindingInflate).f8603e.setGestureController(aVar);
        gi.k.l(viewDataBindingInflate, "inflate<PrivacyLayoutBin…stureController\n        }");
        x0 x0Var = (x0) viewDataBindingInflate;
        eVar.f3659f = x0Var;
        x0Var.c(eVar.f3661h);
        x0Var.f8605i.setOnApplyWindowInsetsListener(new o(i6, eVar, x0Var));
        x0Var.setLifecycleOwner(this);
        x0 x0Var2 = eVar.f3659f;
        if (x0Var2 == null) {
            gi.k.Z("viewBinding");
            throw null;
        }
        View root = x0Var2.getRoot();
        gi.k.l(root, "viewBinding.root");
        root.setVisibility(8);
        root.addOnUnhandledKeyEventListener(this);
        return root;
    }

    public final ContentsViewModel d() {
        return (ContentsViewModel) this.f21425v.getValue();
    }

    public final int e() {
        if (this.J == 3) {
            return 5;
        }
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel()) {
            return 2;
        }
        if (companion.isFoldModel()) {
            return 3;
        }
        return companion.isFlipModel() ? 4 : 1;
    }

    public final View f() {
        if (!n()) {
            return getView();
        }
        View viewFindViewById = getView().findViewById(R.id.privacy_area);
        gi.k.l(viewFindViewById, "getView().findViewById(R.id.privacy_area)");
        return viewFindViewById;
    }

    public final e9.d g() {
        e9.d dVar = this.searchHoneyPotManager;
        if (dVar != null) {
            return dVar;
        }
        gi.k.Z("searchHoneyPotManager");
        throw null;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final int getContextHash() {
        return this.f21427y;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final HoneyState getCurrentChangeState() {
        return this.f21426x;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final HoneyState getCurrentHoneyState() {
        return this.w;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final HoneyScreen.Name getName() {
        return HoneyScreen.Name.FINDER;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final Honey getParent() {
        Log.i("SearchHoneyPot", "getParent");
        return super.getParent();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "SearchHoneyPot";
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final String getType() {
        Log.i("SearchHoneyPot", "getType");
        return super.getType();
    }

    public final int h() {
        return getContext().getResources().getDimensionPixelSize(R.dimen.swipe_vertical_transition_y);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void hide() {
        Window window;
        LogTagBuildersKt.info(this, "hide " + this);
        getView().setVisibility(8);
        e9.d dVarG = g();
        if (k()) {
            dVarG.f9254a = null;
        } else {
            dVarG.f9255b = null;
        }
        if (n()) {
            ba.e eVar = this.f21421r;
            if (eVar != null) {
                eVar.f3663j = false;
                x0 x0Var = eVar.f3659f;
                if (x0Var == null) {
                    gi.k.Z("viewBinding");
                    throw null;
                }
                ((CheckBox) x0Var.getRoot().findViewById(R.id.age_check)).setChecked(false);
                eVar.d(false);
                eVar.c(false);
                return;
            }
            return;
        }
        q qVar = this.f21420q;
        qVar.f21437e.b();
        p0 p0Var = qVar.f21438h;
        EnterAnimateRecyclerView enterAnimateRecyclerView = p0Var.f22248g;
        if (enterAnimateRecyclerView != null) {
            enterAnimateRecyclerView.removeAllViews();
        }
        ContentsViewModel contentsViewModel = p0Var.f22254m;
        if (contentsViewModel != null) {
            o9.f fVar = contentsViewModel.f6325j;
            y1.a aVar = fVar.f18641h;
            Log.i("CommandLiveHost", "releaseAll: owner=" + ((LifecycleOwner) aVar.f25912c));
            synchronized (((Map) aVar.f25911b)) {
                ((Map) aVar.f25911b).values().forEach(new com.android.systemui.shared.condition.d(6, aVar));
                ((Map) aVar.f25911b).clear();
            }
            fVar.f18642i.clear();
            fVar.f18640e.handleLifecycleEvent(Lifecycle.Event.ON_STOP);
            w9.d dVar = contentsViewModel.f6323h.f22184k;
            HashMap map = dVar.f24943b;
            Collection<Job> collectionValues = map.values();
            gi.k.l(collectionValues, "it.values");
            for (Job job : collectionValues) {
                gi.k.l(job, "it");
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            map.clear();
            dVar.f24944c.clear();
            w9.f fVar2 = dVar.f24942a;
            synchronized (fVar2.f24947b) {
                fVar2.f24947b.f(-1);
            }
            f0 f0Var = contentsViewModel.f6326k;
            if (!f0Var.f10524a.isEmpty()) {
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new d0(f0Var, null), 3, null);
            }
        }
        this.f21412i.a(true);
        aa.p.a();
        AlertDialog alertDialog = k9.c.f16217r;
        if (alertDialog != null) {
            try {
                if (alertDialog.isShowing()) {
                    alertDialog.dismiss();
                }
            } catch (Exception e3) {
                android.support.v4.media.e.y("hideDialog: error ", e3.getMessage(), "TipCardTermsAndConditionsDialog");
            }
        }
        k9.c.f16217r = null;
        this.f21411h.f18655a = new oc.a();
        this.f21422s.f10697a = null;
        if (l() && !gi.k.d(getHoneyScreenManager().getPreviousState(), AppScreen.Normal.INSTANCE)) {
            LogTagBuildersKt.info(this, "showFreeFormButton() isNewDex: " + l());
            Context context = getContext();
            Activity activity = context instanceof Activity ? (Activity) context : null;
            if (activity != null && (window = activity.getWindow()) != null) {
                WindowManager.LayoutParams attributes = window.getAttributes();
                LogTagBuildersKt.info(this, "semClearExtensionFlags(SEM_EXTENSION_FLAG_FORCE_HIDE_FLOATING_MULTIWINDOW)");
                attributes.semClearExtensionFlags(67108864);
                window.setAttributes(attributes);
            }
        }
        CoroutineScope coroutineScope = this.C;
        if (coroutineScope == null) {
            gi.k.Z("searchHoneyPotScope");
            throw null;
        }
        CoroutineScopeKt.cancel$default(coroutineScope, null, 1, null);
    }

    public final void i() {
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyScreenManager(), this.f21428z == HoneyScreen.Name.HOME ? HomeScreen.Normal.INSTANCE : AppScreen.Normal.INSTANCE, 0.0f, true, false, false, false, !this.A, 0L, 0.0f, 442, null);
    }

    public final void j(float f10) {
        if (n()) {
            getView().setAlpha(MathUtils.constrain(1.0f - (f10 * 3.0f), 0.0f, 1.0f));
        } else {
            getView().setAlpha(0.0f);
            getView().setTranslationY(0.0f);
        }
    }

    public final boolean k() {
        return this.J == 3;
    }

    public final boolean l() {
        return this.J == 4;
    }

    public final boolean m() {
        boolean z2;
        boolean zA = false;
        if (getHoneyScreenManager().getCurrentHoneyScreen() != HoneyScreen.Name.FINDER) {
            return false;
        }
        if (n()) {
            ba.e eVar = this.f21421r;
            if (eVar != null && eVar.d(false)) {
                zA = true;
            }
            if (zA) {
                return true;
            }
        } else {
            q qVar = this.f21420q;
            y9.a aVar = qVar.f21439i;
            aVar.getClass();
            if (QuickOptionUtil.Companion.isShowQuickOption()) {
                aVar.f25974a.close();
                z2 = true;
            } else {
                z2 = false;
            }
            if (z2) {
                zA = true;
            } else {
                InputViewModel inputViewModel = qVar.f21437e.f276l;
                if (inputViewModel != null) {
                    zA = inputViewModel.a();
                }
            }
            if (zA) {
                return true;
            }
        }
        i();
        return true;
    }

    public final boolean n() {
        Context context = getContext();
        gi.k.m(context, "context");
        if (f9.o.a()) {
            return context.getSharedPreferences("pref_data_confirm", 0).getBoolean("key_data_confirm_not_show_again", true);
        }
        return false;
    }

    public final boolean o() {
        boolean zIsHomeOnlySpace = getHoneySpaceInfo().isHomeOnlySpace();
        if (f9.o.c() && zIsHomeOnlySpace && !k()) {
            return false;
        }
        Context context = getContext();
        gi.k.m(context, "context");
        return !(!e9.c.f9253d ? false : context.getSharedPreferences("pref_third_party_access_permission_confirm", 0).getBoolean("key_third_party_access_permission_confirm_allow_need_notice", true));
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onActivityResult(ActivityResultInfo activityResultInfo) {
        HoneyScreen.DefaultImpls.onActivityResult(this, activityResultInfo);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onCancelScreenAnimation() {
        HoneyScreen.DefaultImpls.onCancelScreenAnimation(this);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onCreate() {
        super.onCreate();
        Log.i("SearchHoneyPot", "onCreate");
        InputViewModel inputViewModel = (InputViewModel) this.f21424u.getValue();
        o9.p pVar = d().f6322e;
        inputViewModel.getClass();
        gi.k.m(pVar, "resultEmitter");
        k0 k0Var = inputViewModel.f6345e;
        k0Var.getClass();
        k0Var.f18688m = pVar;
        inputViewModel.f6354p.b("");
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        CoroutineScope coroutineScope;
        Log.i("SearchHoneyPot", "onDestroy");
        InputViewModel inputViewModel = this.f21420q.f21437e.f276l;
        if (inputViewModel != null && (coroutineScope = inputViewModel.f6345e.f18687l) != null) {
            CoroutineScopeKt.cancel$default(coroutineScope, null, 1, null);
        }
        super.onDestroy();
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onPlayStarted(HoneyState honeyState, long j10) {
        HoneyScreen.DefaultImpls.onPlayStarted(this, honeyState, j10);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onSaveInstanceState(Bundle bundle) {
        gi.k.m(bundle, "outState");
        ViewModelLazy viewModelLazy = this.f21424u;
        if (((CharSequence) ((InputViewModel) viewModelLazy.getValue()).f6353o.getValue()).length() > 0) {
            bundle.putString(this.B, (String) ((InputViewModel) viewModelLazy.getValue()).f6353o.getValue());
        }
        HoneyScreen.DefaultImpls.onSaveInstanceState(this, bundle);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void onShown() {
        String str;
        String string;
        LogTagBuildersKt.info(this, "onShown isClassicDex = " + k());
        getView().setVisibility(0);
        getView().setAlpha(1.0f);
        c().setAlpha(1.0f);
        if (n()) {
            f().setScaleX(1.0f);
            f().setScaleY(1.0f);
            f().setTranslationY(0.0f);
            return;
        }
        o9.k kVar = this.f21413j;
        Log.d(kVar.f18679b, "initialize: index & init");
        Uri uri = kVar.f18681d;
        gi.k.l(uri, "SAMSUNG_CORE_SEARCH_URI");
        ArrayList arrayListQ = uh.a.Q(new o9.i("Bixby search", uri, "init", null));
        ContentResolver contentResolver = kVar.f18678a.getContentResolver();
        gi.k.l(contentResolver, "context.contentResolver");
        kVar.a(contentResolver, arrayListQ);
        getBackgroundManager().checkAndUpdateBackgroundEffect(getContext().getResources(), this.f21427y, FinderScreen.Normal.INSTANCE, true);
        i9.c.f14208e.i(SALogging.Constants.Event.LAUNCH_SECOND_APP, "INPUT_INIT");
        WhiteBgColorUpdater whiteBgColorUpdater = this.f21417n;
        HoneyWindowController honeyWindowController = this.honeyWindowController;
        if (honeyWindowController == null) {
            gi.k.Z("honeyWindowController");
            throw null;
        }
        Window windowInfo = honeyWindowController.getWindowInfo(getContext());
        View decorView = windowInfo != null ? windowInfo.getDecorView() : null;
        HoneyType honeyType = HoneyType.FINDER;
        WhiteBgColorUpdater.changeWhiteBgSystemUIColor$default(whiteBgColorUpdater, decorView, 2, false, false, honeyType.getType(), 8, null);
        WhiteBgColorUpdater whiteBgColorUpdater2 = this.f21417n;
        HoneyWindowController honeyWindowController2 = this.honeyWindowController;
        if (honeyWindowController2 == null) {
            gi.k.Z("honeyWindowController");
            throw null;
        }
        Window windowInfo2 = honeyWindowController2.getWindowInfo(getContext());
        WhiteBgColorUpdater.changeWhiteBgSystemUIColor$default(whiteBgColorUpdater2, windowInfo2 != null ? windowInfo2.getDecorView() : null, 3, false, false, honeyType.getType(), 8, null);
        this.f21411h.f18655a = new h(this);
        Bundle savedState = getHoneyData().getSavedState();
        if (savedState != null && (string = savedState.getString((str = this.B))) != null) {
            Log.i("SearchHoneyPot", "query : ".concat(string));
            if (string.length() > 0) {
                InputViewModel inputViewModel = this.f21420q.f21437e.f276l;
                if (inputViewModel != null) {
                    inputViewModel.f6347i.a(string);
                }
                this.f21412i.a(true);
                savedState.remove(str);
            }
        }
        this.f21422s.f10697a = this.G;
    }

    @Override // android.view.View.OnUnhandledKeyEventListener
    public final boolean onUnhandledKeyEvent(View view, KeyEvent keyEvent) {
        if (keyEvent != null && keyEvent.getKeyCode() == 4 && keyEvent.getAction() == 1) {
            return m();
        }
        return false;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        super.onViewCreated();
        Log.i("SearchHoneyPot", "onViewCreated");
        observeUiLifecycle(new UiLifecycleObserver() { // from class: com.honeyspace.search.ui.honeypot.presentation.SearchHoneyPot$onViewCreated$1
            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onResume(LifecycleOwner lifecycleOwner) {
                k.m(lifecycleOwner, "owner");
                n nVar = this.f6316e;
                nVar.getClass();
                Log.i("SearchHoneyPot", "onViewCreated: onResume");
                nVar.getView().postDelayed(new f(nVar, 2), 50L);
            }
        });
    }

    public final void p() {
        Context context = getContext();
        gi.k.m(context, "context");
        int i6 = 1;
        if (e9.c.f9253d ? context.getSharedPreferences("pref_third_party_access_permission_confirm", 0).getBoolean("key_third_party_access_permission_confirm_allow_need_notice", true) : false) {
            aa.p.c(getContext(), new androidx.compose.ui.platform.e(24, this), new b(i6, this));
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void play(HoneyState honeyState, float f10, boolean z2, boolean z3, um.g gVar) {
        int iH;
        int iH2;
        gi.k.m(honeyState, "honeyState");
        HoneyScreen.DefaultImpls.play(this, honeyState, f10, z2, false, gVar);
        HoneyScreen.Name currentHoneyScreen = getHoneyScreenManager().getCurrentHoneyScreen();
        int[] iArr = g.f21401b;
        if (iArr[currentHoneyScreen.ordinal()] != 1 && z3) {
            float interpolation = new InterpolatorUtil.EnterTransitionInterpolator().getInterpolation(f10);
            int i6 = iArr[getHoneyScreenManager().getCurrentHoneyScreen().ordinal()];
            if (i6 == 2) {
                float f11 = (0.060000002f * interpolation) + 0.94f;
                f().setScaleX(f11);
                f().setScaleY(f11);
                View viewF = f();
                if (z2) {
                    iH = h();
                    iH2 = (int) (h() * f10);
                } else {
                    iH = (int) (h() * f10);
                    iH2 = h();
                }
                viewF.setTranslationY(iH - iH2);
                getView().setAlpha(interpolation);
            } else if (i6 != 3) {
                getView().setAlpha(1.0f);
            } else {
                PreferenceDataSource preferenceDataSource = this.preferenceDataSource;
                if (preferenceDataSource == null) {
                    gi.k.Z("preferenceDataSource");
                    throw null;
                }
                if (!preferenceDataSource.getHomeUp().getFinderAccess().getValue().getInApps() || z2) {
                    getView().setAlpha(1.0f);
                } else {
                    float f12 = (0.060000002f * interpolation) + 0.94f;
                    f().setScaleX(f12);
                    f().setScaleY(f12);
                    f().setTranslationY(((int) (h() * f10)) - h());
                    getView().setAlpha(interpolation);
                }
            }
            c().setAlpha(interpolation);
        } else {
            j(f10);
        }
        if (gVar != null) {
            Resources resources = ContextExtensionKt.getHomeContext(getContext()).getResources();
            gi.k.l(resources, "context.getHomeContext().resources");
            gVar.invoke(resources, honeyState, Float.valueOf(f10), Boolean.valueOf(z3));
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void playContentAnimator(ContentsAnimation.Type type, float f10, boolean z2, boolean z3) {
        View root;
        z0 z0Var;
        View root2;
        View root3;
        gi.k.m(type, SALogging.Constants.Detail.KEY_TYPE);
        Log.i("SearchHoneyPot", "playContentAnimator: " + type + " " + f10 + " " + z2);
        q qVar = this.f21420q;
        if (z2) {
            z0 z0Var2 = qVar.f21443m;
            if (z0Var2 == null || (root3 = z0Var2.getRoot()) == null) {
                return;
            }
            root3.setScaleX(1.0f);
            root3.setScaleY(1.0f);
            root3.setAlpha(1.0f);
            return;
        }
        int i6 = g.f21400a[type.ordinal()];
        if (i6 == 1) {
            z0 z0Var3 = qVar.f21443m;
            if (z0Var3 == null || (root = z0Var3.getRoot()) == null) {
                return;
            }
            float fMin = 1.0f - ((1.0f - qVar.f21446p) * Math.min(1.0f, f10 * qVar.f21449s));
            root.setScaleX(fMin);
            root.setScaleY(fMin);
            return;
        }
        if (i6 != 2 || (z0Var = qVar.f21443m) == null || (root2 = z0Var.getRoot()) == null) {
            return;
        }
        if (qVar.f21444n != root2.getContext().getResources().getConfiguration().orientation) {
            Context context = root2.getContext();
            gi.k.l(context, "it.context");
            qVar.f(context);
            z0 z0Var4 = qVar.f21443m;
            gi.k.j(z0Var4);
            z0Var4.c(qVar.f21441k);
            qVar.f21444n = root2.getContext().getResources().getConfiguration().orientation;
        }
        float fMin2 = Math.min(1.0f, Math.max(0.0f, (f10 - qVar.f21447q) * qVar.f21448r));
        float f11 = qVar.f21446p;
        float f12 = ((1.0f - f11) * fMin2) + f11;
        root2.setScaleX(f12);
        root2.setScaleY(f12);
        if (f10 == 1.0f) {
            qVar.f21444n = -1;
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void preHide() {
        LogTagBuildersKt.info(this, "preHide");
        this.f21412i.a(true);
        k2 k2Var = this.f21414k;
        k2Var.getClass();
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new j2(k2Var, null), 3, null);
        if (k2Var.f10611d) {
            Context context = k2Var.f10608a;
            int i6 = context.getSharedPreferences("pref_default", 0).getInt("key_oem_pregrant_visible_count", 0);
            if (i6 < k2Var.f10610c) {
                context.getSharedPreferences("pref_default", 0).edit().putInt("key_oem_pregrant_visible_count", i6 + 1).commit();
            }
            k2Var.f10611d = false;
        }
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void preShown(boolean z2) {
        LogTagBuildersKt.info(this, "preShown ".concat(i4.e.C(this.J)));
        this.f21428z = getHoneyScreenManager().getCurrentHoneyScreen();
        this.A = z2;
        if (o()) {
            this.f21412i.c(150L);
        } else if (!n()) {
            p();
        }
        if (this.J == 1) {
            MutableStateFlow state = HoneySharedDataKt.getState(this.f21423t, "IsNewDex");
            q(state != null && ((Boolean) state.getValue()).booleanValue());
            a();
        }
    }

    public final void q(boolean z2) {
        if (this.J != 3) {
            this.J = z2 ? 4 : 2;
        }
        int i6 = this.J;
        q qVar = this.f21420q;
        qVar.getClass();
        com.honeyspace.ui.common.parser.a.u(i6, "deviceMode");
        qVar.f21445o = i6;
        qVar.f21438h.a(i6);
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void setCurrentHoneyState(HoneyState honeyState) {
        gi.k.m(honeyState, "<set-?>");
        this.w = honeyState;
    }

    @Override // com.honeyspace.sdk.HoneyScreen
    public final void show(HoneyState honeyState, boolean z2, um.f fVar) {
        Window window;
        gi.k.m(honeyState, "honeyState");
        LogTagBuildersKt.info(this, "show " + this + ", " + k() + ", " + z2);
        getView().setVisibility(0);
        if (z2) {
            MutableStateFlow state = HoneySharedDataKt.getState(this.f21423t, "IsNewDex");
            q(state != null && ((Boolean) state.getValue()).booleanValue());
            a();
            LogTagBuildersKt.info(this, "show ".concat(i4.e.C(this.J)));
            e9.d dVarG = g();
            boolean zK = k();
            Runnable runnable = this.G;
            gi.k.m(runnable, "closeable");
            if (zK) {
                dVarG.f9254a = runnable;
                Runnable runnable2 = dVarG.f9255b;
                if (runnable2 != null) {
                    runnable2.run();
                }
                dVarG.f9255b = null;
            } else {
                dVarG.f9255b = runnable;
                Runnable runnable3 = dVarG.f9254a;
                if (runnable3 != null) {
                    runnable3.run();
                }
                dVarG.f9254a = null;
            }
            if (n()) {
                ba.e eVar = this.f21421r;
                if (eVar != null) {
                    eVar.f3663j = true;
                    eVar.a();
                    eVar.d(false);
                    eVar.c(true);
                    return;
                }
                return;
            }
            this.f21420q.b((!getHoneySpaceInfo().isHomeOnlySpace()) & RoleManagerWrapper.INSTANCE.isDefaultHome(getContext()));
            if (l()) {
                LogTagBuildersKt.info(this, "hideFreeFormButton()");
                Context context = getContext();
                Activity activity = context instanceof Activity ? (Activity) context : null;
                if (activity != null && (window = activity.getWindow()) != null) {
                    WindowManager.LayoutParams attributes = window.getAttributes();
                    LogTagBuildersKt.info(this, "semAddExtensionFlags(SEM_EXTENSION_FLAG_FORCE_HIDE_FLOATING_MULTIWINDOW)");
                    attributes.semAddExtensionFlags(67108864);
                    window.setAttributes(attributes);
                }
            }
            i9.c cVar = i9.c.f14208e;
            Context context2 = getContext();
            cVar.getClass();
            gi.k.m(context2, "context");
            t0 t0Var = this.f21415l;
            gi.k.m(t0Var, "preferenceManager");
            p1 p1Var = this.f21416m;
            gi.k.m(p1Var, "searchableManager");
            cVar.launchLogging(new androidx.emoji2.text.l(context2, t0Var, 3, p1Var));
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void updateData(HoneyData honeyData) {
        gi.k.m(honeyData, "honeyData");
        super.updateData(honeyData);
        Log.i("SearchHoneyPot", "updateData");
    }
}
