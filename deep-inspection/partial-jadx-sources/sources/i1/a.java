package i1;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Process;
import android.text.TextUtils;
import android.view.Display;
import android.view.ViewPropertyAnimator;
import android.view.animation.AccelerateInterpolator;
import android.widget.FrameLayout;
import androidx.appcompat.widget.b3;
import androidx.databinding.ObservableArrayList;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.core.repository.b0;
import com.honeyspace.core.repository.b1;
import com.honeyspace.core.repository.d1;
import com.honeyspace.core.repository.g0;
import com.honeyspace.core.repository.u0;
import com.honeyspace.sdk.source.entity.AddToHomeSharedEventData;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskScene.SceneType;
import com.honeyspace.ui.honeypots.appscreen.presentation.DragGuide;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFullFolderContainer;
import com.honeyspace.ui.honeypots.homescreen.droptargetbar.CancelDropTarget;
import com.honeyspace.ui.honeypots.homescreen.droptargetbar.CancelDropTargetBar;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import com.honeyspace.ui.honeypots.workspace.presentation.DeletePageLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import dagger.hilt.EntryPoints;
import eb.m2;
import eb.o0;
import eb.w0;
import eb.w2;
import fm.j;
import fm.l;
import ie.q1;
import ie.u;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import lf.e0;
import lf.r;
import mm.n;
import of.n2;
import ra.k0;
import s9.i0;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class a extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13996e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f13997h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f13998i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(int i6, Object obj, Object obj2) {
        super(0);
        this.f13996e = i6;
        this.f13997h = obj;
        this.f13998i = obj2;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f13996e;
        Object obj = this.f13997h;
        Object obj2 = this.f13998i;
        switch (i6) {
            case 17:
                return Integer.valueOf(((yb.h) obj2).f26032t.getTaskbarHeight((Context) obj));
            default:
                return Integer.valueOf(((r) obj).T() + ((WindowBounds) obj2).getInsets().bottom);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(Object obj, Context context, int i6) {
        super(0);
        this.f13996e = i6;
        this.f13998i = obj;
        this.f13997h = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        n nVar = n.f17980a;
        int i6 = this.f13996e;
        Object obj = this.f13998i;
        Object obj2 = this.f13997h;
        switch (i6) {
            case 0:
                Context context = (Context) obj2;
                gi.k.l(context, "applicationContext");
                String str = ((b) obj).f13999a;
                gi.k.m(str, FlagManager.EXTRA_NAME);
                String strU = gi.k.U(".preferences_pb", str);
                gi.k.m(strU, "fileName");
                return new File(context.getApplicationContext().getFilesDir(), gi.k.U(strU, "datastore/"));
            case 1:
                invoke();
                return nVar;
            case 2:
                invoke();
                return nVar;
            case 3:
                invoke();
                return nVar;
            case 4:
                invoke();
                return nVar;
            case 5:
                invoke();
                return nVar;
            case 6:
                invoke();
                return nVar;
            case 7:
                invoke();
                return nVar;
            case 8:
                invoke();
                return nVar;
            case 9:
                invoke();
                return nVar;
            case 10:
                invoke();
                return nVar;
            case 11:
                invoke();
                return nVar;
            case 12:
                invoke();
                return nVar;
            case 13:
                HoneyGeneratedComponentManager honeyGeneratedComponentManager = ((OpenFullFolderContainer) obj).f6816t;
                Display display = ((Context) obj2).getDisplay();
                return ((HoneySpaceComponentEntryPoint) EntryPoints.get(honeyGeneratedComponentManager.generatedComponent(display != null ? display.getDisplayId() : 0), HoneySpaceComponentEntryPoint.class)).getHoneySharedData();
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
                mm.f fVar = (mm.f) obj;
                return ((SceneType) obj2).getFullCornerRadii(((Number) fVar.f17966e).floatValue(), ((Number) fVar.f17967h).floatValue());
            case 19:
                invoke();
                return nVar;
            case 20:
                invoke();
                return nVar;
            case 21:
                invoke();
                return nVar;
            case 22:
                invoke();
                return nVar;
            case 23:
                invoke();
                return nVar;
            case 24:
                invoke();
                return nVar;
            case 25:
                invoke();
                return nVar;
            case 26:
                return mo181invoke();
            case 27:
                invoke();
                return nVar;
            case 28:
                invoke();
                return nVar;
            default:
                invoke();
                return nVar;
        }
    }

    /* JADX WARN: Code duplicated, block: B:112:0x02c0  */
    /* JADX WARN: Multi-variable type inference failed */
    public final void invoke() {
        boolean z2;
        boolean z3;
        boolean zI0;
        n nVar;
        int i6 = this.f13996e;
        boolean zI1 = true;
        String str = null;
        Object obj = this.f13998i;
        Object obj2 = this.f13997h;
        switch (i6) {
            case 1:
                try {
                    ((com.honeyspace.core.repository.c) obj2).f5857e.getContentResolver().unregisterContentObserver((com.honeyspace.core.repository.a) obj);
                    return;
                } catch (SecurityException e3) {
                    LogTagBuildersKt.errorInfo((com.honeyspace.core.repository.c) obj2, "Fail to unregisterContentObserver: " + e3);
                    return;
                }
            case 2:
                ((g0) obj2).f5942i.unregisterContentObserver((b0) obj);
                return;
            case 3:
                ((LauncherApps) obj2).unregisterPackageInstallerSessionCallback((u0) obj);
                return;
            case 4:
                ((d1) obj2).f5885e.getContentResolver().unregisterContentObserver((b1) obj);
                return;
            case 5:
                ((q8.k) obj2).b().unregisterOnSharedPreferenceChangeListener((SharedPreferences.OnSharedPreferenceChangeListener) obj);
                return;
            case 6:
                Context context = (Context) obj2;
                String str2 = ((fm.a) obj).f11242e;
                if (!TextUtils.isEmpty(str2)) {
                    try {
                        Intent launchIntentForPackage = context.getPackageManager().getLaunchIntentForPackage(str2);
                        ((fm.b) h0.f24859e.f24861b).getClass();
                        launchIntentForPackage.setFlags(268435456);
                        context.startActivity(launchIntentForPackage);
                    } catch (Exception unused) {
                        zI1 = tm.a.i0(context, str2);
                    }
                    break;
                } else {
                    zI1 = false;
                }
                if (zI1) {
                    return;
                }
                new l(11);
                return;
            case 7:
                j jVar = (j) obj;
                Context context2 = (Context) obj2;
                if (!TextUtils.isEmpty(jVar.f11294u)) {
                    ((h0[]) h0.f24859e.f24860a)[b3.g(1)].o(jVar.f11294u, null);
                }
                try {
                    context2.getPackageManager().getPackageInfo(jVar.f11293t, 0);
                    z2 = true;
                } catch (PackageManager.NameNotFoundException unused2) {
                    z2 = false;
                }
                try {
                    context2.getPackageManager().getPackageInfo("com.android.vending", 0);
                    z3 = true;
                } catch (PackageManager.NameNotFoundException unused3) {
                    z3 = false;
                }
                if (z2) {
                    String str3 = TextUtils.isEmpty(jVar.f11295v) ? null : jVar.f11295v;
                    if (str3 == null) {
                        zI0 = false;
                    } else {
                        oc.a aVar = ((fm.b) h0.f24859e.f24861b).f11256i;
                        String str4 = jVar.f11293t;
                        aVar.getClass();
                        try {
                            ((LauncherApps) context2.getSystemService(LauncherApps.class)).startShortcut(str4, str3, null, null, Process.myUserHandle());
                            zI0 = true;
                        } catch (Exception unused4) {
                            zI0 = false;
                        }
                    }
                } else {
                    zI0 = false;
                }
                if (!zI0) {
                    try {
                        if (!TextUtils.isEmpty(jVar.f11291r)) {
                            str = jVar.f11291r;
                        }
                        if (str != null) {
                            Uri uri = Uri.parse(str);
                            boolean zEquals = "android-app".equals(uri.getScheme());
                            if (z2 || zEquals) {
                                Intent intent = new Intent("android.intent.action.VIEW");
                                intent.setData(uri);
                                ((fm.b) h0.f24859e.f24861b).getClass();
                                intent.setFlags(268435456);
                                if (!zEquals) {
                                    intent.setPackage(jVar.f11293t);
                                }
                                context2.startActivity(intent);
                                zI0 = true;
                            }
                        }
                    } catch (Exception unused5) {
                    }
                    zI0 = false;
                }
                if (!zI0) {
                    zI0 = jVar.a(context2, z2, z3, true);
                }
                if (!zI0) {
                    zI0 = jVar.a(context2, z2, z3, false);
                }
                if (!zI0) {
                    zI0 = tm.a.i0(context2, jVar.f11293t);
                }
                if (zI0) {
                    return;
                }
                new l(11);
                return;
            case 8:
                ((i0) obj2).f22182i.f(((c9.i0) obj).d());
                return;
            case 9:
                ra.i0 dragGuideDragListener = ((DragGuide) obj2).getDragGuideDragListener();
                if (dragGuideDragListener != null) {
                    DragInfo dragInfo = (DragInfo) obj;
                    List<DragItem> dragItems = dragInfo.getDragItems();
                    ArrayList arrayList = new ArrayList(cn.n.u0(dragItems, 10));
                    Iterator<T> it = dragItems.iterator();
                    while (it.hasNext()) {
                        arrayList.add(((DragItem) it.next()).getItem());
                    }
                    ((qa.c) ((k0) dragGuideDragListener).f21519a.f10082h).b(new AddToHomeSharedEventData(arrayList, false, false, dragInfo.getDragItems().size() == 1 ? SALogging.Constants.Event.ADD_SHORTCUT_DRAGNDROP_SINGLE_ITEM_AUTO : SALogging.Constants.Event.ADD_SHORTCUT_DRAGNDROP_MULTIPLE_ITEM_AUTO, 6, null));
                    return;
                }
                return;
            case 10:
                o0 o0Var = (o0) obj2;
                LogTagBuildersKt.info(o0Var, "dismiss dialog " + ((hb.i0) obj).d0());
                o0Var.q().c();
                o0Var.g();
                return;
            case 11:
                if (((m2) obj2).f9458e.f13063d0) {
                    return;
                }
                IconView iconView = (IconView) obj;
                iconView.setScaleX(1.0f);
                iconView.setScaleY(1.0f);
                iconView.setAlpha(1.0f);
                return;
            case 12:
                LogTagBuildersKt.info((w0) obj2, "onDismiss");
                w2 w2Var = (w2) obj;
                um.a aVar2 = w2Var.f9620o;
                if (aVar2 != null) {
                    aVar2.mo181invoke();
                    nVar = n.f17980a;
                } else {
                    nVar = null;
                }
                if (nVar == null) {
                    w2Var.d();
                }
                w2Var.f9619n = null;
                w2Var.f9620o = null;
                return;
            case 13:
            case 17:
            case 18:
            case 26:
            default:
                lf.i0 i0Var = (lf.i0) obj;
                ((um.f) obj2).invoke(Integer.valueOf(i0Var.c()), Integer.valueOf(((WidgetItem) i0Var).getAppWidgetId()), 0L);
                return;
            case 14:
                hb.i0 i0Var2 = (hb.i0) obj2;
                ObservableArrayList observableArrayList = i0Var2.f13071j;
                PairAppsItem pairAppsItem = (PairAppsItem) obj;
                ArrayList arrayList2 = new ArrayList();
                for (Object obj3 : observableArrayList) {
                    if ((((cb.n) obj3).d().getId() == pairAppsItem.getId()) != false) {
                        arrayList2.add(obj3);
                    }
                }
                Iterator it2 = arrayList2.iterator();
                while (it2.hasNext()) {
                    i0Var2.f13071j.remove((cb.n) it2.next());
                }
                hb.i0.Z0(i0Var2, arrayList2);
                return;
            case 15:
                hb.i0 i0Var3 = (hb.i0) obj2;
                i0Var3.f13060a0.invoke(Integer.valueOf(i0Var3.f13069i), (IconItem) obj);
                return;
            case 16:
                CancelDropTargetBar cancelDropTargetBar = (CancelDropTargetBar) obj2;
                CancelDropTarget cancelDropTarget = cancelDropTargetBar.f6883i;
                if (cancelDropTarget != null) {
                    if (cancelDropTarget.getVisibility() != 8) {
                        CancelDropTarget cancelDropTarget2 = cancelDropTargetBar.f6883i;
                        if (cancelDropTarget2 != null) {
                            if (cancelDropTarget2.getCancelVisible() && cancelDropTargetBar.f6884j) {
                                cancelDropTargetBar.f6884j = false;
                                ViewPropertyAnimator viewPropertyAnimator = cancelDropTargetBar.f6885k;
                                if (viewPropertyAnimator != null) {
                                    viewPropertyAnimator.cancel();
                                    cancelDropTargetBar.f6885k = null;
                                }
                                float f10 = cancelDropTargetBar.f6884j ? 1.0f : 0.0f;
                                if (Float.compare(cancelDropTargetBar.getAlpha(), f10) != 0) {
                                    cancelDropTargetBar.setVisibility(0);
                                    cancelDropTargetBar.f6885k = cancelDropTargetBar.animate().alpha(f10).setInterpolator(new AccelerateInterpolator()).setDuration(175L).withEndAction(cancelDropTargetBar.f6886l);
                                }
                            }
                        } else {
                            gi.k.Z("dropTarget");
                            throw null;
                        }
                    }
                    cancelDropTargetBar.setDropTargetVisibility(false);
                    ((um.a) obj).mo181invoke();
                    return;
                }
                gi.k.Z("dropTarget");
                throw null;
            case 19:
                ((hc.h0) obj2).f13301h.a0(uh.a.O(((fc.i) obj).b()));
                return;
            case 20:
                ((rc.h) obj2).f21629e.getContentResolver().unregisterContentObserver((b1) obj);
                return;
            case 21:
                ((SharedPreferences) obj2).unregisterOnSharedPreferenceChangeListener((SharedPreferences.OnSharedPreferenceChangeListener) obj);
                return;
            case 22:
                vc.i iVar = (vc.i) obj2;
                RecentStyler recentStyler = iVar.f24459l;
                MutableStateFlow<RecentStyler.RecentStyleData> recent = recentStyler.getRecent();
                FrameLayout frameLayout = ((sc.j) obj).f22452k;
                gi.k.l(frameLayout, "recentContainer");
                recentStyler.setRecentStyleData(recent, ViewExtensionKt.getViewScope(frameLayout), iVar.getContext());
                return;
            case 23:
                Context context3 = ((md.k) obj2).f17798e;
                md.h hVar = (md.h) obj;
                gi.k.m(context3, "context");
                gi.k.m(hVar, "callback");
                Object systemService = context3.getApplicationContext().getSystemService("launcherapps");
                gi.k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
                ((LauncherApps) systemService).unregisterCallback(hVar);
                return;
            case 24:
                ((TaskbarViewModel) obj2).e().unregisterOnSharedPreferenceChangeListener((SharedPreferences.OnSharedPreferenceChangeListener) obj);
                return;
            case 25:
                ((u) obj2).h(0);
                ((q1) obj).d().c();
                return;
            case 27:
                DeletePageLayout deletePageLayout = (DeletePageLayout) obj2;
                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(deletePageLayout), null, null, new of.j(deletePageLayout, deletePageLayout.getPageId(), null), 3, null);
                pf.k.e(((WorkspaceViewModel) obj).e0(), SALogging.Constants.Screen.HOME_PAGE_EDIT, SALogging.Constants.Event.EDIT_DELETE_PAGE, 0L, null, null, 28);
                return;
            case 28:
                ((n2) obj2).f19187e.B0(null, uh.a.O(((e0) ((lf.i0) obj)).f16917m));
                return;
        }
    }
}
