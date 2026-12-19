package yi;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Point;
import android.os.Handler;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.appcompat.widget.b3;
import androidx.fragment.app.y;
import androidx.lifecycle.ViewModelLazy;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.KeyguardManagerHelper;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FlipIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldFrontIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldMainIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.PhoneIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.TabletIconStyleFactory;
import com.honeyspace.ui.common.model.FolderType;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRView;
import com.samsung.android.view.SemWindowManager;
import com.samsung.app.honeyspace.edge.appsedge.ui.folder.viewmodel.AppsEdgeFolderViewModel;
import com.sec.android.app.launcher.R;
import eb.h3;
import eb.i1;
import eb.o0;
import eb.o2;
import eb.u1;
import eb.w2;
import java.util.LinkedHashMap;
import javax.inject.Inject;
import kotlin.jvm.internal.a0;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends o0 {
    public static final AppScreen.Normal D = AppScreen.Normal.INSTANCE;
    public static final AppScreen.OpenFolder E = AppScreen.OpenFolder.INSTANCE;
    public um.a A;
    public final mm.j B;
    public final g C;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final HoneySharedData f26134u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final GlobalSettingsDataSource f26135v;
    public final PreferenceDataSource w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final gi.m f26136x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f26137y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final ViewModelLazy f26138z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public i(Context context, HoneySpaceInfo honeySpaceInfo, HoneySharedData honeySharedData, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, GlobalSettingsDataSource globalSettingsDataSource, PreferenceDataSource preferenceDataSource, gi.m mVar) {
        super(context, honeySpaceInfo, honeySharedData, coroutineDispatcher, coroutineDispatcher2);
        gi.k.m(context, "context");
        gi.k.m(honeySpaceInfo, "spaceInfo");
        gi.k.m(honeySharedData, "sharedData");
        gi.k.m(coroutineDispatcher, "defaultDispatcher");
        gi.k.m(coroutineDispatcher2, "transitionDispatcher");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(mVar, "client");
        this.f26134u = honeySharedData;
        this.f26135v = globalSettingsDataSource;
        this.w = preferenceDataSource;
        this.f26136x = mVar;
        ModelFeature.Companion companion = ModelFeature.Companion;
        this.f26137y = companion.isTabletModel() ? 2 : companion.isFoldModel() ? 3 : companion.isFlipModel() ? 4 : 1;
        this.f26138z = new ViewModelLazy(a0.a(AppsEdgeFolderViewModel.class), new r9.l(this, 26), new h(this), null, 8, null);
        this.B = gi.k.G(new f(this, context));
        this.C = new g(this, 0);
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0063  */
    /* JADX WARN: Code duplicated, block: B:19:0x0079  */
    public static final void F(i iVar, AppScreen appScreen) {
        String str;
        cb.h hVar = iVar.n().H;
        FolderType folderType = hVar != null ? hVar.f4415i : null;
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(300L);
        valueAnimatorOfFloat.addUpdateListener(new com.honeyspace.common.ui.window.a(iVar, appScreen, folderType, valueAnimatorOfFloat, 3));
        valueAnimatorOfFloat.addListener(new r8.h(folderType, iVar, 5, appScreen));
        valueAnimatorOfFloat.addListener(new r8.j(9, iVar, appScreen));
        valueAnimatorOfFloat.start();
        SALoggingUtils sALoggingUtils = SALoggingUtils.INSTANCE;
        if (iVar.n().f7757f1) {
            if (ModelFeature.Companion.isFoldModel()) {
                boolean z2 = ki.c.f16551a;
                if (ki.b.a()) {
                    str = "EG_201_S1";
                } else {
                    str = "EG_201";
                }
            } else {
                str = "EG_201";
            }
        } else if (ModelFeature.Companion.isFoldModel()) {
            boolean z3 = ki.c.f16551a;
            if (ki.b.a()) {
                str = "EG_202_S1";
            } else {
                str = "EG_202";
            }
        } else {
            str = "EG_202";
        }
        sALoggingUtils.sendEvent(str, (12 & 2) != 0 ? "" : iVar.n().f7757f1 ? "EG_2002" : "EG_2076", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
    }

    public final zi.a G() {
        return (zi.a) this.B.getValue();
    }

    @Override // eb.o0
    /* JADX INFO: renamed from: H, reason: merged with bridge method [inline-methods] */
    public final AppsEdgeFolderViewModel n() {
        return (AppsEdgeFolderViewModel) this.f26138z.getValue();
    }

    public final Point I() {
        boolean zIsFoldModel = ModelFeature.Companion.isFoldModel();
        PreferenceDataSource preferenceDataSource = this.w;
        if (zIsFoldModel) {
            boolean z2 = ki.c.f16551a;
            if (ki.b.a()) {
                StateFlow<Integer> workspaceCellXForCover = preferenceDataSource.getWorkspaceCellXForCover();
                int iIntValue = workspaceCellXForCover != null ? workspaceCellXForCover.getValue().intValue() : 4;
                StateFlow<Integer> workspaceCellYForCover = preferenceDataSource.getWorkspaceCellYForCover();
                return new Point(iIntValue, workspaceCellYForCover != null ? workspaceCellYForCover.getValue().intValue() : 5);
            }
        }
        return new Point(preferenceDataSource.getWorkspaceCellX().getValue().intValue(), preferenceDataSource.getWorkspaceCellY().getValue().intValue());
    }

    public final AbsIconStyleFactory J(Context context) {
        int iG = b3.g(this.f26137y);
        if (iG == 0) {
            return new PhoneIconStyleFactory(context);
        }
        if (iG == 1) {
            return new TabletIconStyleFactory(context);
        }
        if (iG == 2) {
            boolean z2 = ki.c.f16551a;
            return ki.b.a() ? new FoldFrontIconStyleFactory(context) : new FoldMainIconStyleFactory(context);
        }
        if (iG == 3) {
            return new FlipIconStyleFactory(context);
        }
        throw new y();
    }

    @Override // eb.o0, com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        Flow flowOnEach;
        View viewCreateView = super.createView();
        FlowKt.launchIn(FlowKt.onEach(n().z1(), new a(this, null)), getHoneyPotScope());
        MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f26134u, "PausePanel");
        if (event != null && (flowOnEach = FlowKt.onEach(event, new b(this, null))) != null) {
            FlowKt.launchIn(flowOnEach, getHoneyPotScope());
        }
        SemWindowManager.getInstance().registerFoldStateListener(this.C, (Handler) null);
        return viewCreateView;
    }

    @Override // eb.o0, com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return android.support.v4.media.e.r("AppsEdge", n().f7757f1 ? "Panel" : "Setting", ".FolderPot");
    }

    @Override // eb.o0
    public final IconStyle o(bb.g gVar) {
        IconStyle iconStyleO = super.o(gVar);
        iconStyleO.setIconSize(J(getContext()).getIconStyle(I(), 0).getIconSize());
        Integer num = (Integer) this.f26135v.get(ki.a.f16545f).getValue();
        iconStyleO.setHideLabel(num == null || num.intValue() != 1);
        iconStyleO.setHideBadge(!n().f7757f1);
        iconStyleO.setMaxLine(1);
        iconStyleO.setTextSize(AbsIconStyleFactory.getTextSize$default(J(getContext()), I(), null, 2, null));
        cb.h hVar = n().H;
        if (gi.k.d(hVar != null ? hVar.f4415i : null, FolderType.FullType.INSTANCE)) {
            iconStyleO.setTextColor(-1);
        }
        return iconStyleO;
    }

    @Override // eb.o0, com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        super.onDestroy();
        SemWindowManager.getInstance().unregisterFoldStateListener(this.C);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // eb.o0
    public final void w(int i6, HoneyState honeyState, boolean z2, boolean z3) {
        OpenFolderFRView openFolderFRViewH;
        i1 jVar;
        FastRecyclerView frView;
        FastRecyclerViewModel frViewModel;
        cb.i iVar;
        cb.i iVar2;
        if (p().i() || ((Boolean) n().f13077m.getValue()).booleanValue()) {
            LogTagBuildersKt.info(this, "openFolder skip itemId=" + getHoneyData().getId());
            return;
        }
        LogTagBuildersKt.info(this, "openFolder itemId=" + getHoneyData().getId() + " pageRank=" + i6);
        w2 w2VarP = p();
        AppsEdgeFolderViewModel appsEdgeFolderViewModelN = n();
        o2 o2Var = this.openFolderFactory;
        if (o2Var == null) {
            gi.k.Z("openFolderFactory");
            throw null;
        }
        gi.k.m(appsEdgeFolderViewModelN, "folderViewModel");
        HoneySharedData honeySharedData = this.f26134u;
        gi.k.m(honeySharedData, "honeySharedData");
        w2VarP.f9615j = appsEdgeFolderViewModelN;
        w2VarP.f9616k = o2Var;
        w2VarP.f9617l = honeySharedData;
        AppsEdgeFolderViewModel appsEdgeFolderViewModelN2 = n();
        appsEdgeFolderViewModelN2.x1(getContext(), appsEdgeFolderViewModelN2.y1(), appsEdgeFolderViewModelN2.f7758g1);
        Context context = getContext();
        LayoutInflater layoutInflater = getLayoutInflater();
        AccessibilityUtils accessibilityUtils = getAccessibilityUtils();
        bb.g gVar = this.f9503n;
        w2VarP.j(context, layoutInflater, this, accessibilityUtils, i6, gVar != null ? gVar.f3689h : null, gVar != null ? gVar.f3688e : null, null);
        u1 u1Var = w2VarP.f9613h;
        View container = u1Var != null ? u1Var.getContainer() : null;
        if (container != null) {
            zi.a aVarG = G();
            cb.h hVar = n().H;
            aVarG.f26397k = (hVar == null || (iVar2 = hVar.f4426t) == null) ? 0 : iVar2.d();
            zi.a aVarG2 = G();
            cb.h hVar2 = n().H;
            aVarG2.f26398l = (hVar2 == null || (iVar = hVar2.f4426t) == null) ? 0 : iVar.c();
            G().a(container);
            ((ImageView) container.findViewById(R.id.add_apps)).setVisibility(8);
            cb.h hVar3 = n().H;
            if (gi.k.d(hVar3 != null ? hVar3.f4415i : null, FolderType.FullType.INSTANCE) && (frView = ((u1) container).getFrView()) != null && (frViewModel = frView.getFrViewModel()) != null) {
                frViewModel.setState(9);
            }
        }
        bb.g gVar2 = this.f9503n;
        if (gVar2 != null && (openFolderFRViewH = w2VarP.h()) != null) {
            n().I = o(gVar2);
            z(openFolderFRViewH, i6, false);
            FolderIconView folderIconView = gVar2.f3688e;
            gi.k.l(folderIconView, "icon.folderIconView");
            u1 u1Var2 = w2VarP.f9613h;
            View container2 = u1Var2 != null ? u1Var2.getContainer() : null;
            w2 w2VarP2 = p();
            cb.h hVar4 = n().H;
            if (gi.k.d(hVar4 != null ? hVar4.f4415i : null, FolderType.PopupType.INSTANCE)) {
                u1 u1Var3 = p().f9613h;
                gi.k.j(u1Var3);
                jVar = new h3(u1Var3.getContainer(), folderIconView, n(), new l(getContext(), container2, n().f7757f1));
            } else {
                Context context2 = getContext();
                Honey root = getRoot();
                gi.k.k(root, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot");
                View rootView = ((HoneyPot) root).getRootView();
                gi.k.k(rootView, "null cannot be cast to non-null type android.view.ViewGroup");
                jVar = new j(context2, (ViewGroup) rootView, n(), folderIconView, openFolderFRViewH);
            }
            w2VarP2.f9614i = jVar;
        }
        n().f7755d1 = KeyguardManagerHelper.INSTANCE.isKeyguardState(getContext());
        n().v0(null, true);
    }
}
