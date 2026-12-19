package com.honeyspace.ui.common.entity;

import android.app.Activity;
import android.content.Context;
import android.graphics.PointF;
import android.graphics.drawable.Drawable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.lifecycle.Lifecycle;
import com.honeyspace.common.di.HoneyComponent;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.di.qualifier.UiLifeCycle;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.CoroutineUtilKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.transition.CloseTarget;
import com.honeyspace.ui.common.ViewDrawingMonitor;
import com.honeyspace.ui.common.iconview.IconSupplier;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.trace.TraceUtils;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable;
import gi.k;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import javax.inject.Provider;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import u4.o0;
import um.a;
import um.c;
import x0.h;

/* JADX INFO: loaded from: classes2.dex */
public abstract class HoneyPot extends HoneyUIComponent implements Honey, LogTag {
    private final List<Honey> _honeys;
    private final MutableStateFlow<Boolean> _isChildrenDrawn;

    @Inject
    public AccessibilityUtils accessibilityUtils;

    @Inject
    public BackgroundManager backgroundManager;
    private final Context context;
    private Object daggerComponent;
    private boolean enableIconCache;
    private boolean hasChangedToNormalWhileHomeIsNotShown;
    private HoneyComponent hiltComponent;

    @Inject
    public HoneyData honeyData;
    private HoneyDrawingMonitor honeyDrawingMonitor;

    @Inject
    public HoneyFactory honeyFactory;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager;

    @Inject
    public HoneyInfo honeyInfo;

    @Inject
    public CoroutineScope honeyPotScope;

    @Inject
    public HoneyScreenManager honeyScreenManager;

    @Inject
    public HoneySpaceInfo honeySpaceInfo;
    private final List<Honey> honeys;
    private final StateFlow<Boolean> isChildrenDrawn;
    private boolean isHoneyDrawingMonitor;
    private View rootView;
    private boolean standAlone;
    private final String tag;
    private Job uiLifecycleJob;

    @UiLifeCycle
    @Inject
    public Provider<Lifecycle> uiLifecycleProvider;

    public final class HoneyDrawingMonitor {
        private Job drawMonitorJob;
        private boolean selfDrawn;
        private ViewDrawingMonitor viewDrawingMonitor = new ViewDrawingMonitor();

        public HoneyDrawingMonitor() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void finishSelfDrawing() {
            if (this.selfDrawn) {
                List<StateFlow<Boolean>> drawingFinishedStateList = getDrawingFinishedStateList();
                if (!drawingFinishedStateList.isEmpty()) {
                    if (!drawingFinishedStateList.stream().allMatch(new o0(27, HoneyPot$HoneyDrawingMonitor$finishSelfDrawing$1.INSTANCE))) {
                        HoneyPot honeyPot = HoneyPot.this;
                        Iterator<T> it = drawingFinishedStateList.iterator();
                        while (it.hasNext()) {
                            LogTagBuildersKt.info(honeyPot, "HoneyDrawingMonitor.finishSelfDrawing() not yet. v=" + ((StateFlow) it.next()).getValue());
                        }
                        return;
                    }
                }
                LogTagBuildersKt.info(HoneyPot.this, "HoneyDrawingMonitor.finishSelfDrawing ");
                HoneyPot.this._isChildrenDrawn.tryEmit(Boolean.TRUE);
                Job job = this.drawMonitorJob;
                if (job != null) {
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                }
                this.drawMonitorJob = null;
                HoneyPot.this.honeyDrawingMonitor = null;
                HoneyPot.this.isHoneyDrawingMonitor = false;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean finishSelfDrawing$lambda$1(c cVar, Object obj) {
            k.m(cVar, "$tmp0");
            return ((Boolean) cVar.invoke(obj)).booleanValue();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final List<StateFlow<Boolean>> getDrawingFinishedStateList() {
            List<Honey> honeys = HoneyPot.this.getHoneys();
            ArrayList arrayList = new ArrayList();
            Iterator<T> it = honeys.iterator();
            while (it.hasNext()) {
                StateFlow<Boolean> drawingFinishingState = ((Honey) it.next()).getDrawingFinishingState();
                if (drawingFinishingState != null) {
                    arrayList.add(drawingFinishingState);
                }
            }
            return arrayList;
        }

        public final void destroy() {
            LogTagBuildersKt.info(HoneyPot.this, "HoneyDrawingMonitor.destroy()");
            HoneyPot.this._isChildrenDrawn.setValue(Boolean.FALSE);
            Job job = this.drawMonitorJob;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            this.drawMonitorJob = null;
            this.viewDrawingMonitor.unRegister();
        }

        public final void ready() {
            LogTagBuildersKt.info(HoneyPot.this, "HoneyDrawingMonitor.ready() drawMonitorJob =  " + this.drawMonitorJob + ", ");
            if (this.drawMonitorJob != null) {
                return;
            }
            HoneyPot.this._isChildrenDrawn.setValue(Boolean.FALSE);
            this.selfDrawn = false;
            this.drawMonitorJob = BuildersKt__Builders_commonKt.launch$default(HoneyPot.this.getHoneyPotScope(), null, null, new HoneyPot$HoneyDrawingMonitor$ready$1(this, HoneyPot.this, null), 3, null);
            View monitoringView = HoneyPot.this.getMonitoringView();
            if (monitoringView != null) {
                this.viewDrawingMonitor.register(monitoringView, new HoneyPot$HoneyDrawingMonitor$ready$2$1(HoneyPot.this, this));
            }
        }
    }

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[HoneyScreen.Name.values().length];
            try {
                iArr[HoneyScreen.Name.APPS.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[HoneyScreen.Name.HOME.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.entity.HoneyPot$clearHoneys$1, reason: invalid class name */
    public static final class AnonymousClass1 extends kotlin.jvm.internal.k implements a {
        public AnonymousClass1() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m156invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m156invoke() {
            List<Honey> list = HoneyPot.this._honeys;
            HoneyPot honeyPot = HoneyPot.this;
            for (Honey honey : list) {
                honeyPot.recycleHoney(honey);
                honey.onDestroy();
            }
            HoneyPot.this._honeys.clear();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.entity.HoneyPot$onDestroy$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02591 extends kotlin.jvm.internal.k implements a {
        public C02591() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m158invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m158invoke() {
            HoneyPot.super.onDestroy();
        }
    }

    public /* synthetic */ HoneyPot(Context context, ViewModelRetainPolicy viewModelRetainPolicy, int i6, f fVar) {
        this(context, (i6 & 2) != 0 ? ViewModelRetainPolicy.HONEY_POT : viewModelRetainPolicy);
    }

    private final boolean addHoney(Honey honey) {
        return this._honeys.add(honey);
    }

    private final void checkAccessibilityFocus() {
        for (Honey honey : this._honeys) {
            if (honey.getView().isAccessibilityFocused()) {
                getHoneyFactory().setA11yFocusedHoney(honey);
                LogTagBuildersKt.info(this, "accessibility focused honey = " + honey);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final void clearHoneyView(Honey honey) {
        View view = honey.getView();
        view.setTag(null);
        view.setAlpha(1.0f);
        view.setScaleX(1.0f);
        view.setScaleY(1.0f);
        view.setClickable(true);
        view.setLongClickable(true);
        view.setEnabled(true);
        view.setOnClickListener(null);
        view.setOnLongClickListener(null);
        view.setOnTouchListener(null);
        view.setOnKeyListener(null);
        view.setLayoutParams(new ViewGroup.LayoutParams(-2, -2));
        view.setVisibility(0);
        view.setImportantForAccessibility(0);
        if (view instanceof IconView) {
            IconView iconView = (IconView) view;
            iconView.stopBounceAnimation();
            iconView.setFolderBackground((Drawable) null, false);
            iconView.setMinusButtonCallback(null);
            iconView.setMultiSelectMode(new MultiSelectMode(false, true));
            iconView.setContrastWord("");
            if (iconView.getIconSupplier() instanceof IconSupplier) {
                h iconSupplier = iconView.getIconSupplier();
                k.k(iconSupplier, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconSupplier");
                ((IconSupplier) iconSupplier).clear();
            }
            iconView.setIconSupplier(null);
        }
        UniversalSwitchOperable universalSwitchOperable = view instanceof UniversalSwitchOperable ? (UniversalSwitchOperable) view : null;
        if (universalSwitchOperable == null) {
            return;
        }
        universalSwitchOperable.setUniversalSwitchInfo(null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Honey createHoney$default(HoneyPot honeyPot, String str, String str2, int i6, List list, int i10, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: createHoney");
        }
        if ((i10 & 1) != 0) {
            str = null;
        }
        if ((i10 & 4) != 0) {
            i6 = -1;
        }
        if ((i10 & 8) != 0) {
            list = null;
        }
        return honeyPot.createHoney(str, str2, i6, list);
    }

    private final void disableDrawingMonitor() {
        this.isHoneyDrawingMonitor = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void recycleHoney(Honey honey) {
        if (getEnableIconCache() && k.d(honey.getType(), HoneyType.APPICON.getType()) && !getStandAlone() && (getContext() instanceof Activity)) {
            clearHoneyView(honey);
            getHoneyFactory().recycle(honey);
        }
    }

    public static /* synthetic */ boolean removeHoney$default(HoneyPot honeyPot, Honey honey, boolean z2, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: removeHoney");
        }
        if ((i6 & 2) != 0) {
            z2 = false;
        }
        return honeyPot.removeHoney(honey, z2);
    }

    @Override // com.honeyspace.sdk.Honey
    public void announceForShow() {
        Honey.DefaultImpls.announceForShow(this);
    }

    @Override // com.honeyspace.sdk.Honey
    public void changeState(HoneyState honeyState, float f10) {
        Honey.DefaultImpls.changeState(this, honeyState, f10);
    }

    @Override // com.honeyspace.sdk.Honey
    public void clear() {
        Honey.DefaultImpls.clear(this);
    }

    public void clearHoneys() {
        TraceUtils.INSTANCE.setTag("clearHoneys honey=" + this, new AnonymousClass1());
    }

    public final boolean contains(Honey honey) {
        k.m(honey, "honey");
        return this._honeys.contains(honey);
    }

    public final Honey createHoney(String str, String str2, int i6, List<? extends Object> list) {
        k.m(str2, SALogging.Constants.Detail.KEY_TYPE);
        if (getEnableIconCache() && k.d(str2, HoneyType.APPICON.getType()) && !getStandAlone()) {
            Honey honeyObtain = getHoneyFactory().obtain(new HoneyInfo(this, str, str2), new HoneyData(i6, list, null, null, 12, null), getContext());
            if (honeyObtain == null) {
                return null;
            }
            addHoney(honeyObtain);
            return honeyObtain;
        }
        Honey honeyCreate = getHoneyFactory().create(new HoneyInfo(this, str, str2), new HoneyData(i6, list, null, null, 12, null), getContext());
        if (honeyCreate == null) {
            return null;
        }
        addHoney(honeyCreate);
        return honeyCreate;
    }

    public abstract View createView();

    @Override // com.honeyspace.sdk.Honey
    public void doOnStateChangeEnd(HoneyState honeyState) {
        k.m(honeyState, "honeyState");
        Iterator<T> it = this.honeys.iterator();
        while (it.hasNext()) {
            ((Honey) it.next()).doOnStateChangeEnd(honeyState);
        }
    }

    @Override // com.honeyspace.sdk.Honey
    public void doOnStateChangeStart(HoneyState honeyState, long j10, boolean z2) {
        k.m(honeyState, "honeyState");
        Iterator<T> it = this.honeys.iterator();
        while (it.hasNext()) {
            ((Honey) it.next()).doOnStateChangeStart(honeyState, j10, z2);
        }
    }

    public void dump(String str, PrintWriter printWriter, boolean z2) {
        k.m(str, "prefix");
        k.m(printWriter, "writer");
    }

    @Override // com.honeyspace.sdk.transition.CloseTarget
    public CloseTarget.Value findCloseTarget(CloseTarget.Key key, boolean z2) {
        return Honey.DefaultImpls.findCloseTarget(this, key, z2);
    }

    public final AccessibilityUtils getAccessibilityUtils() {
        AccessibilityUtils accessibilityUtils = this.accessibilityUtils;
        if (accessibilityUtils != null) {
            return accessibilityUtils;
        }
        k.Z("accessibilityUtils");
        throw null;
    }

    public final BackgroundManager getBackgroundManager() {
        BackgroundManager backgroundManager = this.backgroundManager;
        if (backgroundManager != null) {
            return backgroundManager;
        }
        k.Z("backgroundManager");
        throw null;
    }

    public final Honey getChild(String str) {
        k.m(str, SALogging.Constants.Detail.KEY_TYPE);
        List<Honey> list = this._honeys;
        ArrayList<HoneyPot> arrayList = new ArrayList();
        for (Object obj : list) {
            if (obj instanceof HoneyPot) {
                arrayList.add(obj);
            }
        }
        for (HoneyPot honeyPot : arrayList) {
            if (k.d(honeyPot.getHoneyInfo().getType(), str)) {
                return honeyPot;
            }
        }
        return null;
    }

    public Context getContext() {
        return this.context;
    }

    public final Object getDaggerComponent() {
        return this.daggerComponent;
    }

    @Override // com.honeyspace.sdk.Honey
    public HoneyData getData() {
        return Honey.DefaultImpls.getData(this);
    }

    @Override // com.honeyspace.sdk.Honey
    public StateFlow<Boolean> getDrawingFinishingState() {
        return this.isChildrenDrawn;
    }

    public boolean getEnableIconCache() {
        return this.enableIconCache;
    }

    public final boolean getHasChangedToNormalWhileHomeIsNotShown() {
        return this.hasChangedToNormalWhileHomeIsNotShown;
    }

    public final HoneyComponent getHiltComponent() {
        return this.hiltComponent;
    }

    public final HoneyData getHoneyData() {
        HoneyData honeyData = this.honeyData;
        if (honeyData != null) {
            return honeyData;
        }
        k.Z("honeyData");
        throw null;
    }

    public final HoneyFactory getHoneyFactory() {
        HoneyFactory honeyFactory = this.honeyFactory;
        if (honeyFactory != null) {
            return honeyFactory;
        }
        k.Z("honeyFactory");
        throw null;
    }

    public final HoneyGeneratedComponentManager<HoneySpaceComponent> getHoneyGeneratedComponentManager() {
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.honeyGeneratedComponentManager;
        if (honeyGeneratedComponentManager != null) {
            return honeyGeneratedComponentManager;
        }
        k.Z("honeyGeneratedComponentManager");
        throw null;
    }

    public final HoneyInfo getHoneyInfo() {
        HoneyInfo honeyInfo = this.honeyInfo;
        if (honeyInfo != null) {
            return honeyInfo;
        }
        k.Z("honeyInfo");
        throw null;
    }

    public final CoroutineScope getHoneyPotScope() {
        CoroutineScope coroutineScope = this.honeyPotScope;
        if (coroutineScope != null) {
            return coroutineScope;
        }
        k.Z("honeyPotScope");
        throw null;
    }

    public final HoneyScreenManager getHoneyScreenManager() {
        HoneyScreenManager honeyScreenManager = this.honeyScreenManager;
        if (honeyScreenManager != null) {
            return honeyScreenManager;
        }
        k.Z("honeyScreenManager");
        throw null;
    }

    public final HoneySpaceInfo getHoneySpaceInfo() {
        HoneySpaceInfo honeySpaceInfo = this.honeySpaceInfo;
        if (honeySpaceInfo != null) {
            return honeySpaceInfo;
        }
        k.Z("honeySpaceInfo");
        throw null;
    }

    public final List<Honey> getHoneys() {
        return this.honeys;
    }

    public LayoutInflater getLayoutInflater() {
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(getContext());
        k.l(layoutInflaterFrom, "from(context)");
        return layoutInflaterFrom;
    }

    public View getMonitoringView() {
        return null;
    }

    @Override // com.honeyspace.sdk.Honey
    public Honey getParent() {
        return getHoneyInfo().getParentHoney();
    }

    @Override // com.honeyspace.sdk.Honey
    public Honey getRoot() {
        return Honey.DefaultImpls.getRoot(this);
    }

    public final View getRootView() {
        return this.rootView;
    }

    public int getScrollableStatus(PointF pointF) {
        k.m(pointF, "pointF");
        return 0;
    }

    public boolean getStandAlone() {
        return this.standAlone;
    }

    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.sdk.transition.CloseTarget
    public ModelItemSupplier getTargetItemSupplier(List<? extends ModelItemSupplier> list, CloseTarget.Key key, List<ComponentKey> list2) {
        return Honey.DefaultImpls.getTargetItemSupplier(this, list, key, list2);
    }

    @Override // com.honeyspace.sdk.Honey
    public String getType() {
        return getHoneyInfo().getType();
    }

    public final Provider<Lifecycle> getUiLifecycleProvider() {
        Provider<Lifecycle> provider = this.uiLifecycleProvider;
        if (provider != null) {
            return provider;
        }
        k.Z("uiLifecycleProvider");
        throw null;
    }

    @Override // com.honeyspace.sdk.Honey
    public View getView() {
        if (this.rootView == null) {
            this.rootView = createView();
            if (getRoot().isRunningDrawingMonitor() && getMonitoringView() != null) {
                this.honeyDrawingMonitor = new HoneyDrawingMonitor();
            }
            onViewCreated();
            HoneyDrawingMonitor honeyDrawingMonitor = this.honeyDrawingMonitor;
            if (honeyDrawingMonitor != null) {
                honeyDrawingMonitor.ready();
            }
        }
        View view = this.rootView;
        if (view != null) {
            return view;
        }
        throw new IllegalStateException(com.honeyspace.ui.common.parser.a.j(getTag(), " RootView is not created").toString());
    }

    public void handleActivityResult(ActivityResultInfo activityResultInfo) {
        k.m(activityResultInfo, "activityResultInfo");
    }

    public final boolean hasChild(String str) {
        k.m(str, SALogging.Constants.Detail.KEY_TYPE);
        List<Honey> list = this._honeys;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (obj instanceof HoneyPot) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            if (k.d(((HoneyPot) it.next()).getHoneyInfo().getType(), str)) {
                return true;
            }
        }
        return false;
    }

    public void invokeSkipScroll() {
    }

    public boolean isChildPotScrolling() {
        return false;
    }

    @Override // com.honeyspace.sdk.Honey
    public boolean isRunningDrawingMonitor() {
        return this.isHoneyDrawingMonitor;
    }

    public boolean isStandAlone() {
        return getStandAlone();
    }

    public boolean isTapVacantCellEvent(PointF pointF) {
        k.m(pointF, "pointF");
        return true;
    }

    public void layoutHoney(String str, String str2, int i6, HoneyPositionData honeyPositionData) {
        k.m(str2, SALogging.Constants.Detail.KEY_TYPE);
        k.m(honeyPositionData, "positionData");
    }

    @Override // com.honeyspace.sdk.Honey
    public void notifyOnShown() {
        Honey.DefaultImpls.notifyOnShown(this);
    }

    public final void observeUiLifecycle(UiLifecycleObserver uiLifecycleObserver) {
        k.m(uiLifecycleObserver, "observer");
        Job job = this.uiLifecycleJob;
        Job jobCallOnCancellation = null;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        Lifecycle lifecycle = getUiLifecycleProvider().get();
        if (lifecycle != null) {
            lifecycle.addObserver(uiLifecycleObserver);
            jobCallOnCancellation = CoroutineUtilKt.callOnCancellation(getHoneyPotScope(), new HoneyPot$observeUiLifecycle$1$1(lifecycle, uiLifecycleObserver));
        }
        this.uiLifecycleJob = jobCallOnCancellation;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.sdk.Honey
    public void onCreate() {
        LogTagBuildersKt.info(this, "onCreate - honey=" + this + " (" + getHoneySpaceInfo() + ")  honeyScope=" + getHoneyPotScope());
        if ((this instanceof HoneyScreen) && !getStandAlone()) {
            getHoneyScreenManager().registerScreen((HoneyScreen) this);
        }
        Honey root = getRoot();
        if (root instanceof HoneyScreen) {
            int i6 = WhenMappings.$EnumSwitchMapping$0[((HoneyScreen) root).getName().ordinal()];
            boolean z2 = true;
            if (i6 != 1 && i6 != 2) {
                z2 = false;
            }
            setEnableIconCache(z2);
        }
    }

    @Override // com.honeyspace.sdk.Honey
    public void onDataChanged(a aVar) {
        Honey.DefaultImpls.onDataChanged(this, aVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public void onDestroy() {
        LogTagBuildersKt.info(this, "onDestroy honey=" + this + " (" + getHoneySpaceInfo() + ")");
        TraceUtils.INSTANCE.setTag("HoneyUIComponent onDestroy", new C02591());
        if ((this instanceof HoneyScreen) && !getStandAlone()) {
            getHoneyScreenManager().unRegisterScreen((HoneyScreen) this);
        }
        HoneyDrawingMonitor honeyDrawingMonitor = this.honeyDrawingMonitor;
        if (honeyDrawingMonitor != null) {
            honeyDrawingMonitor.destroy();
        }
        this.honeyDrawingMonitor = null;
        if (getAccessibilityUtils().isAccessibilityEnabled()) {
            checkAccessibilityFocus();
        }
        clearHoneys();
        View view = this.rootView;
        if (view != null) {
            ViewExtensionKt.removeFromParent(view);
        }
        this.rootView = null;
        CoroutineScopeKt.cancel$default(getHoneyPotScope(), null, 1, null);
    }

    @Override // com.honeyspace.sdk.Honey
    public void onUiModeUpdated() {
        Honey.DefaultImpls.onUiModeUpdated(this);
    }

    @Override // com.honeyspace.sdk.Honey
    public void onUpdateWindowBounds() {
        List<Honey> list = this.honeys;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (obj instanceof HoneyPot) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((HoneyPot) it.next()).onUpdateWindowBounds();
        }
    }

    public void onViewCreated() {
    }

    @Override // com.honeyspace.sdk.Honey
    public void reapplyIconUI(IconStyle iconStyle) {
        Honey.DefaultImpls.reapplyIconUI(this, iconStyle);
    }

    @Override // com.honeyspace.sdk.Honey
    public void reapplyUI() {
        Honey.DefaultImpls.reapplyUI(this);
    }

    public void refresh(int i6) {
    }

    public final boolean removeHoney(Honey honey, boolean z2) {
        k.m(honey, "honey");
        View view = this.rootView;
        if (view != null) {
            ViewExtensionKt.removeView(view, honey.getView());
        }
        if (z2) {
            recycleHoney(honey);
        }
        honey.onDestroy();
        return this._honeys.remove(honey);
    }

    public final void setAccessibilityUtils(AccessibilityUtils accessibilityUtils) {
        k.m(accessibilityUtils, "<set-?>");
        this.accessibilityUtils = accessibilityUtils;
    }

    public final void setBackgroundManager(BackgroundManager backgroundManager) {
        k.m(backgroundManager, "<set-?>");
        this.backgroundManager = backgroundManager;
    }

    public final void setDaggerComponent(Object obj) {
        this.daggerComponent = obj;
    }

    @Override // com.honeyspace.sdk.Honey
    public void setEnableDrawingMonitor() {
        this.isHoneyDrawingMonitor = true;
    }

    public void setEnableIconCache(boolean z2) {
        this.enableIconCache = z2;
    }

    public final void setHasChangedToNormalWhileHomeIsNotShown(boolean z2) {
        this.hasChangedToNormalWhileHomeIsNotShown = z2;
    }

    public final void setHiltComponent(HoneyComponent honeyComponent) {
        this.hiltComponent = honeyComponent;
    }

    public final void setHoneyData(HoneyData honeyData) {
        k.m(honeyData, "<set-?>");
        this.honeyData = honeyData;
    }

    public final void setHoneyFactory(HoneyFactory honeyFactory) {
        k.m(honeyFactory, "<set-?>");
        this.honeyFactory = honeyFactory;
    }

    public final void setHoneyGeneratedComponentManager(HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager) {
        k.m(honeyGeneratedComponentManager, "<set-?>");
        this.honeyGeneratedComponentManager = honeyGeneratedComponentManager;
    }

    public final void setHoneyInfo(HoneyInfo honeyInfo) {
        k.m(honeyInfo, "<set-?>");
        this.honeyInfo = honeyInfo;
    }

    public final void setHoneyPotScope(CoroutineScope coroutineScope) {
        k.m(coroutineScope, "<set-?>");
        this.honeyPotScope = coroutineScope;
    }

    public final void setHoneyScreenManager(HoneyScreenManager honeyScreenManager) {
        k.m(honeyScreenManager, "<set-?>");
        this.honeyScreenManager = honeyScreenManager;
    }

    public final void setHoneySpaceInfo(HoneySpaceInfo honeySpaceInfo) {
        k.m(honeySpaceInfo, "<set-?>");
        this.honeySpaceInfo = honeySpaceInfo;
    }

    public final void setRootView(View view) {
        this.rootView = view;
    }

    public void setStandAlone(boolean z2) {
        this.standAlone = z2;
    }

    public final void setUiLifecycleProvider(Provider<Lifecycle> provider) {
        k.m(provider, "<set-?>");
        this.uiLifecycleProvider = provider;
    }

    @Override // com.honeyspace.sdk.Honey
    public void updateData(HoneyData honeyData) {
        k.m(honeyData, "honeyData");
        setHoneyData(honeyData);
    }

    @Override // com.honeyspace.sdk.Honey
    public void updateHoneyInfo(HoneyInfo honeyInfo) {
        k.m(honeyInfo, "honeyInfo");
        setHoneyInfo(honeyInfo);
    }

    @Override // com.honeyspace.sdk.Honey
    public void setStandAlone() {
        setStandAlone(true);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HoneyPot(Context context, ViewModelRetainPolicy viewModelRetainPolicy) {
        super(viewModelRetainPolicy);
        k.m(context, "context");
        k.m(viewModelRetainPolicy, "retainViewModel");
        this.context = context;
        this.tag = "HoneyPot";
        ArrayList arrayList = new ArrayList();
        this._honeys = arrayList;
        this.honeys = arrayList;
        MutableStateFlow<Boolean> MutableStateFlow = StateFlowKt.MutableStateFlow(Boolean.TRUE);
        this._isChildrenDrawn = MutableStateFlow;
        this.isChildrenDrawn = FlowKt.asStateFlow(MutableStateFlow);
    }
}
