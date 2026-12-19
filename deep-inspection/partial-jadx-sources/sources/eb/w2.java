package eb;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Rect;
import android.util.Size;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyWindowController;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.FolderType;
import com.honeyspace.ui.honeypots.folder.presentation.DialogFolderContainer;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderColorButton;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRView;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFullFolderContainer;
import com.honeyspace.ui.honeypots.folder.presentation.OpenPopupFolderContainer;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderViewModel;
import com.sec.android.app.launcher.R;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class w2 implements LogTag {

    @Inject
    public BroadcastDispatcher broadcastDispatcher;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public u1 f9613h;

    @Inject
    public HoneyScreenManager honeyScreenManager;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public i1 f9614i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public hb.i0 f9615j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public o2 f9616k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public HoneySharedData f9617l;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public w0 f9619n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public um.a f9620o;

    @Inject
    public QuickOptionUtil quickOptionUtil;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f9612e = "OpenFolderStore";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public FolderType f9618m = FolderType.FullType.INSTANCE;

    @Inject
    public w2() {
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0025  */
    public static void a(w2 w2Var, View view, ViewGroup viewGroup) {
        Size size;
        if (w2Var.f9618m instanceof FolderType.PopupType) {
            hb.i0 i0Var = w2Var.f9615j;
            if (i0Var == null) {
                gi.k.Z("folderViewModel");
                throw null;
            }
            cb.h hVar = i0Var.H;
            if (hVar != null) {
                cb.i iVar = hVar.f4426t;
                size = new Size(iVar.d(), iVar.c());
            } else {
                size = new Size(-1, -1);
            }
        } else {
            size = new Size(-1, -1);
        }
        w2Var.getClass();
        if (viewGroup != null) {
            viewGroup.addView(view, new FrameLayout.LayoutParams(size.getWidth(), size.getHeight()));
        }
    }

    public final void b(Context context, AccessibilityUtils accessibilityUtils, boolean z2) {
        u1 u1Var;
        String string;
        gi.k.m(accessibilityUtils, "accessibilityUtils");
        gi.k.m(context, "context");
        if (accessibilityUtils.isScreenReaderEnabled() && (u1Var = this.f9613h) != null) {
            if (z2) {
                String string2 = context.getResources().getString(R.string.folder_open);
                gi.k.l(string2, "context.resources.getString(R.string.folder_open)");
                OpenFolderFRView openFolderFRView = u1Var.getOpenFolderFRView();
                string = com.honeyspace.ui.common.parser.a.k(string2, ", ", openFolderFRView != null ? openFolderFRView.getPageDescription() : null);
            } else {
                string = context.getResources().getString(R.string.folder_close);
                gi.k.l(string, "{\n                contex…lder_close)\n            }");
            }
            u1Var.getContainer().announceForAccessibility(string);
        }
    }

    public final void c() {
        int i6;
        DialogFolderContainer dialogFolderContainer;
        cb.h hVar;
        bb.a aVar;
        hb.i0 i0Var = this.f9615j;
        if (i0Var == null) {
            gi.k.Z("folderViewModel");
            throw null;
        }
        if (i0Var.n0()) {
            hb.i0 i0Var2 = this.f9615j;
            if (i0Var2 == null) {
                gi.k.Z("folderViewModel");
                throw null;
            }
            if (i0Var2.S0()) {
                i6 = 2038;
            } else {
                hb.i0 i0Var3 = this.f9615j;
                if (i0Var3 == null) {
                    gi.k.Z("folderViewModel");
                    throw null;
                }
                i6 = i0Var3 instanceof FolderViewModel ? 1000 : 2226;
            }
            hb.i0 i0Var4 = this.f9615j;
            if (i0Var4 == null) {
                gi.k.Z("folderViewModel");
                throw null;
            }
            if (!i0Var4.e0() || !gi.k.d(this.f9618m, FolderType.FullType.INSTANCE)) {
                u1 u1Var = this.f9613h;
                if (u1Var != null) {
                    hb.i0 i0Var5 = this.f9615j;
                    if (i0Var5 != null) {
                        u1Var.a(i0Var5.C(), i6);
                        return;
                    } else {
                        gi.k.Z("folderViewModel");
                        throw null;
                    }
                }
                return;
            }
            w0 w0Var = this.f9619n;
            if (w0Var == null || (dialogFolderContainer = w0Var.f9608l) == null) {
                return;
            }
            hb.i0 i0Var6 = this.f9615j;
            if (i0Var6 == null) {
                gi.k.Z("folderViewModel");
                throw null;
            }
            BackgroundUtils backgroundUtilsC = i0Var6.C();
            gi.k.m(backgroundUtilsC, "backgroundUtil");
            if (!dialogFolderContainer.f6783i || (hVar = i0Var6.H) == null || (aVar = dialogFolderContainer.f6784j) == null) {
                return;
            }
            aVar.f3677e.a(backgroundUtilsC, i6, new Rect(0, 0, hVar.f4423q, hVar.f4422p), (int) ((i0Var6.C().useHomeUpBlurFactor(BackgroundUtils.CustomBlurSetting.FolderSetting) ? i0Var6.C().getHomeUpBlurFactor() : 1.0f) * 300));
        }
    }

    public final void d() {
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter;
        hb.i0 i0Var = this.f9615j;
        if (i0Var == null) {
            gi.k.Z("folderViewModel");
            throw null;
        }
        LogTagBuildersKt.info(this, "clearOpenFolder: " + i0Var.d0());
        u1 u1Var = this.f9613h;
        if (u1Var != null) {
            ViewExtensionKt.removeFromParent(u1Var.getContainer());
            OpenFolderFRView openFolderFRView = u1Var.getOpenFolderFRView();
            if (openFolderFRView != null && (adapter = openFolderFRView.getAdapter()) != null) {
                adapter.release();
            }
            OpenFolderFRView openFolderFRView2 = u1Var.getOpenFolderFRView();
            if (openFolderFRView2 != null) {
                openFolderFRView2.setAdapter(null);
            }
        }
        this.f9613h = null;
        i1 i1Var = this.f9614i;
        if (i1Var != null) {
            i1Var.destroy();
        }
        this.f9614i = null;
    }

    public final void e(Context context, AccessibilityUtils accessibilityUtils, boolean z2) {
        w0 w0Var = this.f9619n;
        if (w0Var != null) {
            LogTagBuildersKt.info(this, "closeDialog animate: " + z2 + " openFolderAnimator: " + this.f9614i);
            if (z2 && this.f9614i != null) {
                if (w0Var.f9609m) {
                    return;
                }
                k(context, accessibilityUtils, false);
                w0Var.f9609m = true;
                return;
            }
            b(context, accessibilityUtils, false);
            w0 w0Var2 = this.f9619n;
            if (w0Var2 != null) {
                w0Var2.dismiss();
            }
        }
    }

    public final void f(Context context, ViewGroup viewGroup, IconView iconView) {
        OpenFolderFRView openFolderFRView;
        i1 x2Var;
        gi.k.m(context, "context");
        gi.k.m(viewGroup, "root");
        u1 u1Var = this.f9613h;
        if (u1Var == null || (openFolderFRView = u1Var.getOpenFolderFRView()) == null) {
            return;
        }
        if (this.f9616k == null) {
            gi.k.Z("containerFactory");
            throw null;
        }
        FolderType folderType = this.f9618m;
        hb.i0 i0Var = this.f9615j;
        if (i0Var == null) {
            gi.k.Z("folderViewModel");
            throw null;
        }
        View container = u1Var.getContainer();
        gi.k.m(folderType, "folderType");
        gi.k.m(container, "container");
        if (folderType instanceof FolderType.PopupType) {
            x2Var = ModelFeature.Companion.isTabletModel() ? new h3(container, iconView, i0Var, new qh.a()) : new d3(context, viewGroup, i0Var, iconView, container);
        } else {
            x2Var = new x2(context, viewGroup, i0Var, iconView, openFolderFRView);
        }
        this.f9614i = x2Var;
    }

    public final void g() {
        if (QuickOptionUtil.Companion.isShowQuickOption()) {
            QuickOptionUtil quickOptionUtil = this.quickOptionUtil;
            if (quickOptionUtil == null) {
                gi.k.Z("quickOptionUtil");
                throw null;
            }
            quickOptionUtil.close();
        }
        u1 u1Var = this.f9613h;
        if (u1Var != null) {
            u1Var.destroy();
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f9612e;
    }

    public final OpenFolderFRView h() {
        u1 u1Var = this.f9613h;
        if (u1Var != null) {
            return u1Var.getOpenFolderFRView();
        }
        return null;
    }

    public final boolean i() {
        return this.f9613h != null;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void j(Context context, LayoutInflater layoutInflater, o0 o0Var, AccessibilityUtils accessibilityUtils, int i6, FolderItem folderItem, FolderIconView folderIconView, ViewGroup viewGroup) {
        u1 u1Var;
        gi.k.m(context, "context");
        gi.k.m(layoutInflater, "layoutInflater");
        gi.k.m(o0Var, "lifecycleOwner");
        gi.k.m(accessibilityUtils, "accessibilityUtils");
        hb.i0 i0Var = this.f9615j;
        if (i0Var == null) {
            gi.k.Z("folderViewModel");
            throw null;
        }
        cb.h hVar = i0Var.H;
        if (hVar != null) {
            this.f9618m = hVar.f4415i;
        }
        o2 o2Var = this.f9616k;
        if (o2Var == null) {
            gi.k.Z("containerFactory");
            throw null;
        }
        FolderType folderType = this.f9618m;
        gi.k.m(folderType, "folderType");
        boolean z2 = false;
        z2 = false;
        if (folderType instanceof FolderType.PopupType) {
            HoneyWindowController honeyWindowController = o2Var.honeyWindowController;
            if (honeyWindowController == null) {
                gi.k.Z("honeyWindowController");
                throw null;
            }
            bb.s sVar = (bb.s) DataBindingUtil.inflate(layoutInflater, R.layout.open_popup_folder_container, null, false);
            sVar.d(i0Var);
            sVar.c(sVar.f3735l.getFrViewModel());
            ((bb.t) sVar).f3741r = folderItem;
            FastRecyclerViewModel fastRecyclerViewModel = sVar.f3740q;
            if (fastRecyclerViewModel != null) {
                fastRecyclerViewModel.updateCurrentPage(i6);
            }
            sVar.setLifecycleOwner(o0Var);
            DisplayHelper displayHelper = o2Var.displayHelper;
            if (displayHelper == null) {
                gi.k.Z("displayHelper");
                throw null;
            }
            HoneySpaceInfo honeySpaceInfo = o2Var.spaceInfo;
            if (honeySpaceInfo == null) {
                gi.k.Z("spaceInfo");
                throw null;
            }
            boolean zIsDexSpace = honeySpaceInfo.isDexSpace();
            OpenPopupFolderContainer openPopupFolderContainer = sVar.f3734k;
            openPopupFolderContainer.getClass();
            bb.s sVar2 = (bb.s) DataBindingUtil.getBinding(openPopupFolderContainer);
            openPopupFolderContainer.f6821s = sVar2;
            u1Var = openPopupFolderContainer;
            if (sVar2 != null) {
                hb.i0 i0Var2 = sVar2.f3739p;
                if (i0Var2 != null) {
                    openPopupFolderContainer.setViewModel(i0Var2);
                }
                openPopupFolderContainer.setTitle(sVar2.f3737n.f3745e);
                hb.i0 viewModel = openPopupFolderContainer.getViewModel();
                if (viewModel.m0()) {
                    openPopupFolderContainer.setAddAppsButton(sVar2.f3730e);
                    if (viewModel.q0()) {
                        openPopupFolderContainer.A();
                    }
                }
                if (viewModel.o0()) {
                    OpenFolderColorButton openFolderColorButton = sVar2.f3733j;
                    openPopupFolderContainer.setColorButton(openFolderColorButton);
                    openFolderColorButton.setOnClickListener(new i3(openPopupFolderContainer, sVar2, z2 ? 1 : 0));
                    openFolderColorButton.a(openPopupFolderContainer.getViewModel());
                }
                if (viewModel.q0()) {
                    openPopupFolderContainer.D();
                }
                openPopupFolderContainer.setKeyAction(new fb.h(openPopupFolderContainer.getTitle(), openPopupFolderContainer.getAddAppsButton(), openPopupFolderContainer.getColorButton(), openPopupFolderContainer.getFrView(), 1));
                openPopupFolderContainer.s(displayHelper, zIsDexSpace, honeyWindowController, sVar2.f3741r);
                sVar2.f3735l.setCancelCloseFolderOperation(new r9.b(16, openPopupFolderContainer));
                u1Var = openPopupFolderContainer;
            }
        } else {
            HoneyWindowController honeyWindowController2 = o2Var.honeyWindowController;
            if (honeyWindowController2 == null) {
                gi.k.Z("honeyWindowController");
                throw null;
            }
            bb.q qVar = (bb.q) DataBindingUtil.inflate(layoutInflater, R.layout.open_full_folder_container, null, false);
            qVar.e(i0Var);
            qVar.c(qVar.f3719l.getFrViewModel());
            qVar.d(folderItem);
            FastRecyclerViewModel fastRecyclerViewModel2 = qVar.f3725r;
            if (fastRecyclerViewModel2 != null) {
                fastRecyclerViewModel2.updateCurrentPage(i6);
            }
            qVar.setLifecycleOwner(o0Var);
            DisplayHelper displayHelper2 = o2Var.displayHelper;
            if (displayHelper2 == null) {
                gi.k.Z("displayHelper");
                throw null;
            }
            HoneySpaceInfo honeySpaceInfo2 = o2Var.spaceInfo;
            if (honeySpaceInfo2 == null) {
                gi.k.Z("spaceInfo");
                throw null;
            }
            boolean zIsDexSpace2 = honeySpaceInfo2.isDexSpace();
            OpenFullFolderContainer openFullFolderContainer = qVar.f3718k;
            openFullFolderContainer.getClass();
            bb.q qVar2 = (bb.q) DataBindingUtil.getBinding(openFullFolderContainer);
            openFullFolderContainer.f6815s = qVar2;
            u1Var = openFullFolderContainer;
            if (qVar2 != null) {
                hb.i0 i0Var3 = qVar2.f3724q;
                if (i0Var3 != null) {
                    openFullFolderContainer.setViewModel(i0Var3);
                }
                openFullFolderContainer.setTitle(qVar2.f3721n.f3711e);
                hb.i0 viewModel2 = openFullFolderContainer.getViewModel();
                if (viewModel2.m0()) {
                    openFullFolderContainer.setAddAppsButton(qVar2.f3714e);
                }
                if (viewModel2.o0()) {
                    OpenFolderColorButton openFolderColorButton2 = qVar2.f3717j;
                    openFullFolderContainer.setColorButton(openFolderColorButton2);
                    openFolderColorButton2.setOnClickListener(new z2(openFullFolderContainer, qVar2, 1));
                    openFolderColorButton2.a(openFullFolderContainer.getViewModel());
                }
                openFullFolderContainer.setKeyAction(new fb.h(openFullFolderContainer.getTitle(), openFullFolderContainer.getAddAppsButton(), openFullFolderContainer.getColorButton(), openFullFolderContainer.getFrView(), 0));
                openFullFolderContainer.s(displayHelper2, zIsDexSpace2, honeyWindowController2, qVar2.f3726s);
                u1Var = openFullFolderContainer;
            }
        }
        this.f9613h = u1Var;
        OpenFolderFRView openFolderFRView = u1Var.getOpenFolderFRView();
        if (openFolderFRView != null) {
            openFolderFRView.getFrViewModel();
        }
        hb.i0 i0Var4 = this.f9615j;
        if (i0Var4 == null) {
            gi.k.Z("folderViewModel");
            throw null;
        }
        if (i0Var4.L0() || i0Var4.P == 5) {
            MutableStateFlow state = HoneySharedDataKt.getState(i0Var4.X(), "TaskbarState");
            if (state != null && ((Number) state.getValue()).intValue() == 1) {
                z2 = true;
            }
            LogTagBuildersKt.info(this, "taskBarStateOn: " + z2);
        }
        if (!i0Var4.e0()) {
            u1 u1Var2 = this.f9613h;
            if (u1Var2 != null) {
                a(this, u1Var2.getContainer(), viewGroup);
                u1Var2.setCloseAction(new u2(i0Var4, this));
                return;
            }
            return;
        }
        hb.i0 i0Var5 = this.f9615j;
        if (i0Var5 == null) {
            gi.k.Z("folderViewModel");
            throw null;
        }
        w0 w0Var = new w0(context, layoutInflater, i0Var5, gi.k.d(this.f9618m, FolderType.FullType.INSTANCE));
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(w0Var.f9608l), null, null, new v2(this, null), 3, null);
        w0Var.f9605i = new i1.a(12, w0Var, this);
        w0Var.f9606j = new k2(w0Var, this, folderIconView, context, accessibilityUtils, 1);
        w0Var.f9607k = new r9.p(w0Var, this, context, accessibilityUtils, 7);
        w0Var.show();
        this.f9619n = w0Var;
    }

    public final mm.n k(Context context, AccessibilityUtils accessibilityUtils, boolean z2) {
        i1 i1Var = this.f9614i;
        if (i1Var == null) {
            return null;
        }
        LogTagBuildersKt.info(this, "startDialogFolderAnim " + z2);
        i1Var.d(gi.k.d(this.f9618m, FolderType.PopupType.INSTANCE) ? 300L : 350L, z2);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        gi.k.l(valueAnimatorOfFloat, "startDialogFolderAnim$la…da$19$lambda$18$lambda$17");
        valueAnimatorOfFloat.addListener(new m6.s(6, i1Var));
        valueAnimatorOfFloat.addListener(new r8.k(i1Var, z2, this, accessibilityUtils, context));
        valueAnimatorOfFloat.addUpdateListener(new y0.g1(5, i1Var, valueAnimatorOfFloat));
        valueAnimatorOfFloat.start();
        return mm.n.f17980a;
    }
}
