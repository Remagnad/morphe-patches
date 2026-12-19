package r9;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.os.Bundle;
import androidx.databinding.DataBindingUtil;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.search.ui.honeypot.presentation.DexSearchTipCardDialogLaunchActivity;
import com.honeyspace.search.ui.setting.CategoryPreferenceFragment;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderCellLayout;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderDragOutGuide;
import com.honeyspace.ui.honeypots.folder.presentation.OpenPopupFolderContainer;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderSharedViewModel;
import com.honeyspace.ui.honeypots.homescreen.pageedit.HomeSettingButton;
import com.honeyspace.ui.honeypots.homescreen.pageedit.PageEditPanel;
import com.honeyspace.ui.honeypots.homescreen.presentation.HomeView;
import com.honeyspace.ui.honeypots.homescreen.screengrid.ScreenGridPanel;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import eb.h1;
import eb.o0;
import f9.k2;
import f9.p1;
import ha.s;
import hb.i0;
import j8.m0;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.Job;
import ra.p0;

/* JADX INFO: loaded from: classes.dex */
public final class b extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21390e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f21391h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(int i6, Object obj) {
        super(0);
        this.f21390e = i6;
        this.f21391h = obj;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f21390e;
        Object obj = this.f21391h;
        switch (i6) {
            case 4:
                ha.g gVar = (ha.g) obj;
                return Integer.valueOf((int) ((gVar.f() + gVar.C()) - (gVar.f() * gVar.f12968m)));
            case 18:
                sb.b bVar = (sb.b) obj;
                return Integer.valueOf(bVar.m(R.fraction.page_edit_button_icon_size_fold_front, bVar.f22377d));
            case 20:
                sb.h hVar = (sb.h) obj;
                return Integer.valueOf(hVar.H.getTaskbarHeight(hVar.f22374a));
            default:
                yb.k kVar = (yb.k) obj;
                return Integer.valueOf(kVar.p(R.fraction.screen_grid_cancel_save_button_end_padding_ratio_tablet, kVar.f26048g));
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SALogging mo181invoke() {
        int i6 = this.f21390e;
        Object obj = this.f21391h;
        switch (i6) {
            case 6:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(((la.c) obj).f16789i.getContext()), SingletonEntryPoint.class)).getSALoggingHelper();
            case 7:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(((m0) obj).f15036e), SingletonEntryPoint.class)).getSALoggingHelper();
            case 17:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(((nb.f) obj).f18137h.getContext()), SingletonEntryPoint.class)).getSALoggingHelper();
            default:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(((vb.c) obj).f24412e), SingletonEntryPoint.class)).getSALoggingHelper();
        }
    }

    public final void invoke() {
        i0 i0Var;
        i0 i0Var2;
        int i6 = this.f21390e;
        Object obj = this.f21391h;
        switch (i6) {
            case 0:
                DexSearchTipCardDialogLaunchActivity dexSearchTipCardDialogLaunchActivity = (DexSearchTipCardDialogLaunchActivity) obj;
                k2 k2Var = dexSearchTipCardDialogLaunchActivity.tipCardDataManager;
                if (k2Var != null) {
                    k2Var.c();
                    p1 p1Var = dexSearchTipCardDialogLaunchActivity.searchableManager;
                    if (p1Var != null) {
                        p1Var.setSearchableEnable("BRANCH", true);
                        return;
                    } else {
                        gi.k.Z("searchableManager");
                        throw null;
                    }
                }
                gi.k.Z("tipCardDataManager");
                throw null;
            case 1:
                ((n) obj).m();
                return;
            case 2:
                ((CategoryPreferenceFragment) obj).v().c();
                return;
            case 12:
                m0 m0Var = (m0) obj;
                ((FolderSharedViewModel) m0Var.f15041l).f6838u = ((i0) m0Var.f15040k).f13069i;
                return;
            case 13:
                o0.x((h1) obj, 0, null, false, 15);
                return;
            case 14:
                OpenFolderCellLayout openFolderCellLayout = (OpenFolderCellLayout) obj;
                bb.i iVar = openFolderCellLayout.f6790k;
                if (iVar != null && (i0Var2 = iVar.f3693h) != null) {
                    i0Var2.f1();
                }
                bb.i iVar2 = openFolderCellLayout.f6790k;
                if (iVar2 == null || (i0Var = iVar2.f3693h) == null) {
                    return;
                }
                i0Var.g1(openFolderCellLayout.getRootView());
                return;
            case 15:
                i0 i0Var3 = ((OpenFolderDragOutGuide) obj).f6797i;
                if (i0Var3 != null) {
                    i0Var3.x0();
                    return;
                }
                return;
            case 16:
                OpenPopupFolderContainer openPopupFolderContainer = (OpenPopupFolderContainer) obj;
                Job job = openPopupFolderContainer.f6822t;
                if (job != null) {
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                }
                openPopupFolderContainer.f6822t = null;
                return;
            default:
                HomeView homeView = (HomeView) obj;
                SALogging saLogging = homeView.getSaLogging();
                Context context = homeView.getContext();
                gi.k.l(context, "context");
                SALogging.insertEventLog$default(saLogging, context, SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.ENTER_EDIT, 0L, "1", null, 40, null);
                return;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f21390e;
        Object obj = this.f21391h;
        switch (i6) {
            case 0:
                invoke();
                return nVar;
            case 1:
                invoke();
                return nVar;
            case 2:
                invoke();
                return nVar;
            case 3:
                ca.m mVar = (ca.m) obj;
                Context context = mVar.f4327e;
                try {
                    ApplicationInfo applicationInfo = context.getPackageManager().getApplicationInfo(context.getPackageName(), PackageManager.ApplicationInfoFlags.of(128L));
                    gi.k.l(applicationInfo, "context.packageManager\n …Long())\n                )");
                    Bundle bundle = applicationInfo.metaData;
                    if (bundle != null) {
                        return bundle.getString("io.branch.sdk.BranchKey");
                    }
                    return null;
                } catch (Exception e3) {
                    LogTagBuildersKt.info(mVar, "Exception for reading branch key " + e3.getMessage());
                    return null;
                }
            case 4:
                return mo181invoke();
            case 5:
                s sVar = (s) obj;
                return Float.valueOf((sVar.I / 2) - ((sVar.Z + (sVar.s() / 2)) + sVar.G()));
            case 6:
                return mo181invoke();
            case 7:
                return mo181invoke();
            case 8:
                return mo181invoke();
            case 9:
                Context context2 = ((p0) obj).f21543a.getContext();
                gi.k.l(context2, "parent.context");
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context2), SingletonEntryPoint.class)).getOpenThemeDataSource();
            case 10:
                return mo181invoke();
            case 11:
                return mo181invoke();
            case 12:
                invoke();
                return nVar;
            case 13:
                invoke();
                return nVar;
            case 14:
                invoke();
                return nVar;
            case 15:
                invoke();
                return nVar;
            case 16:
                invoke();
                return nVar;
            case 17:
                return mo181invoke();
            case 18:
                return mo181invoke();
            case 19:
                return mo181invoke();
            case 20:
                return mo181invoke();
            case 21:
                return mo181invoke();
            case 22:
                return ((gl.q) ((HomeSettingButton) obj).getHomeSettingButtonEntrypoint()).getHoneyScreenManager();
            case 23:
                rb.e eVar = (rb.e) DataBindingUtil.findBinding((PageEditPanel) obj);
                wb.d dVar = eVar != null ? eVar.f21579i : null;
                gi.k.k(dVar, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.homescreen.pageedit.PageEditPanelManager");
                return dVar;
            case 24:
                invoke();
                return nVar;
            case 25:
                rb.i iVar = (rb.i) DataBindingUtil.findBinding((ScreenGridPanel) obj);
                if (iVar == null) {
                    return null;
                }
                HomeGridViewModel homeGridViewModel = iVar.f21599n;
                gi.k.k(homeGridViewModel, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel");
                return homeGridViewModel;
            case 26:
                return mo181invoke();
            case 27:
                return mo181invoke();
            case 28:
                return mo181invoke();
            default:
                return mo181invoke();
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowBounds mo181invoke() {
        int i6 = this.f21390e;
        Object obj = this.f21391h;
        switch (i6) {
            case 8:
                pa.d dVar = (pa.d) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(dVar.f19928a), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(ContextExtensionKt.getHomeContext(dVar.f19928a));
            case 10:
                ta.l lVar = (ta.l) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(lVar.f22983a), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(lVar.f22983a);
            case 11:
                wa.d dVar2 = (wa.d) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(dVar2.f24970a), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(dVar2.f24970a);
            case 19:
                sb.g gVar = (sb.g) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(gVar.f22396a), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(gVar.f22396a);
            case 26:
                yb.g gVar2 = (yb.g) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(gVar2.f26029a), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(gVar2.f26029a);
            case 28:
                cc.f fVar = (cc.f) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(fVar.f4509e), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(fVar.f4509e);
            default:
                fc.m mVar = (fc.m) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(mVar.f11003a), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(mVar.f11003a);
        }
    }
}
