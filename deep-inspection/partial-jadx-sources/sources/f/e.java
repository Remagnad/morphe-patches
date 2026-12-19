package f;

import android.animation.AnimatorSet;
import android.app.ActionBar;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.os.Looper;
import android.util.Log;
import android.view.MotionEvent;
import android.view.SurfaceControl;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.appcompat.widget.ActionMenuView;
import androidx.appcompat.widget.Toolbar;
import androidx.lifecycle.DispatchQueue;
import androidx.picker.widget.SeslAppPickerSelectLayout;
import androidx.profileinstaller.ProfileInstallerInitializer;
import androidx.recyclerview.widget.t1;
import com.android.systemui.shared.navigationbar.RegionSamplingHelper;
import com.honeyspace.common.Rune;
import com.honeyspace.common.stub.SamsungAccountManager;
import com.honeyspace.common.utils.SemBlurInfoWrapper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.gesture.presentation.GestureTaskListView;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.transition.ShellAnimationRunner;
import com.honeyspace.transition.ShellTransitionManager;
import com.honeyspace.transition.delegate.AppLaunchAnimationDelegate;
import com.honeyspace.transition.floating.FloatingIconView;
import com.honeyspace.transition.floating.FloatingWidgetView;
import com.honeyspace.transition.utils.ReleaseCheck;
import com.honeyspace.ui.common.pageindicator.PageIndicatorView;
import com.honeyspace.ui.common.quickoption.RemoveFromHome;
import com.honeyspace.ui.honeypots.folder.presentation.OpenPopupFolderContainer;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetFastRecyclerView;
import com.samsung.context.sdk.samsunganalytics.LogBuilders;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Map;
import java.util.Objects;
import java.util.Queue;
import java.util.Random;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9957e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f9958h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f9959i;

    public /* synthetic */ e(int i6, Object obj, Object obj2) {
        this.f9957e = i6;
        this.f9958h = obj;
        this.f9959i = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:103:0x0388  */
    /* JADX WARN: Code duplicated, block: B:105:0x0392  */
    /* JADX WARN: Code duplicated, block: B:107:0x039a  */
    /* JADX WARN: Code duplicated, block: B:108:0x039c  */
    /* JADX WARN: Code duplicated, block: B:112:0x03aa  */
    /* JADX WARN: Code duplicated, block: B:169:0x03a5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:177:? A[RETURN, SYNTHETIC] */
    @Override // java.lang.Runnable
    public final void run() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        final y0.c0 c0VarA;
        boolean z2;
        ViewGroup viewGroup;
        int childCount;
        int i6;
        View childAt;
        int measuredWidth;
        int i10;
        boolean z3;
        android.support.v4.media.n nVar = null;
        View view = null;
        int i11 = 1;
        switch (this.f9957e) {
            case 0:
                LinearLayout linearLayout = (LinearLayout) this.f9958h;
                ArrayList arrayList = (ArrayList) this.f9959i;
                if (arrayList.size() != 0) {
                    int height = linearLayout.getHeight();
                    int width = linearLayout.getWidth();
                    Rect rect = new Rect(0, 0, width, height);
                    ArrayList arrayList2 = new ArrayList();
                    Iterator it = arrayList.iterator();
                    while (it.hasNext()) {
                        arrayList2.add(y0.e0.b(linearLayout, (View) it.next()));
                    }
                    y0.z zVar = linearLayout.getOrientation() == 0 ? new y0.z(0, rect) : new y0.z(1, rect);
                    Rect rect2 = (Rect) arrayList2.get(arrayList2.size() - 1);
                    arrayList2.add(new Rect(Math.max(0, width - rect2.right) + width, Math.max(0, height - rect2.bottom) + height, width, height));
                    Rect rect3 = new Rect(0, 0, 0, 0);
                    android.support.v4.media.n nVar2 = new android.support.v4.media.n(linearLayout);
                    int i12 = 0;
                    while (i12 < arrayList.size()) {
                        Rect rect4 = (Rect) arrayList2.get(i12);
                        int i13 = i12 + 1;
                        Rect rect5 = (Rect) arrayList2.get(i13);
                        int i14 = zVar.f25906a;
                        Rect rect6 = zVar.f25907b;
                        switch (i14) {
                            case 0:
                                c0VarA = y0.c0.a(rect4.left - rect3.right, rect4.top - rect6.top, Math.max(0, rect5.left - rect4.right) / 2, rect6.bottom - rect4.bottom);
                                break;
                            default:
                                c0VarA = y0.c0.a(rect4.left - rect6.left, rect4.top - rect3.bottom, rect6.right - rect4.right, Math.max(0, rect5.top - rect4.bottom) / 2);
                                break;
                        }
                        final View view2 = (View) arrayList.get(i12);
                        ((Queue) nVar2.f588i).add(new x0.a() { // from class: y0.a0
                            @Override // x0.a
                            public final void accept(Object obj) {
                                ((e0) obj).a(view2, c0VarA);
                            }
                        });
                        rect3 = rect4;
                        i12 = i13;
                    }
                    nVar = nVar2;
                }
                if (nVar != null) {
                    View view3 = (View) nVar.f587h;
                    Objects.requireNonNull(view3);
                    ((View) nVar.f587h).post(new e(4, nVar, new androidx.activity.l(i11, view3)));
                    return;
                }
                return;
            case 1:
                s0 s0Var = (s0) this.f9958h;
                Runnable runnable = (Runnable) this.f9959i;
                s0Var.getClass();
                try {
                    runnable.run();
                    return;
                } finally {
                    s0Var.a();
                }
            case 2:
                Toolbar toolbar = (Toolbar) this.f9958h;
                ViewGroup viewGroup2 = (ViewGroup) this.f9959i;
                int i15 = Toolbar.f914h0;
                toolbar.getClass();
                y0.e0 e0Var = new y0.e0(viewGroup2);
                if (toolbar.q(toolbar.f924j)) {
                    e0Var.a(toolbar.f924j, y0.c0.a(0, toolbar.f924j.getTop(), 0, viewGroup2.getHeight() - toolbar.f924j.getBottom()));
                    z2 = true;
                } else {
                    z2 = false;
                }
                int childCount2 = viewGroup2.getChildCount();
                for (int i16 = 0; i16 < childCount2; i16++) {
                    View childAt2 = viewGroup2.getChildAt(i16);
                    if (childAt2 instanceof ActionMenuView) {
                        view = childAt2;
                        if (view != null && view.getVisibility() == 0) {
                            viewGroup = (ViewGroup) view;
                            childCount = viewGroup.getChildCount();
                            i6 = 0;
                            z2 = z2;
                            while (i6 < childCount) {
                                childAt = viewGroup.getChildAt(i6);
                                if (childAt.getVisibility() == 0) {
                                    measuredWidth = childAt.getMeasuredWidth() / 2;
                                    if (i6 == 0) {
                                        i10 = measuredWidth;
                                    } else {
                                        i10 = 0;
                                    }
                                    e0Var.a(childAt, y0.c0.a(i10, measuredWidth, 0, measuredWidth));
                                    z2 = true;
                                }
                                i6++;
                                z2 = z2;
                            }
                        }
                        if (z2) {
                            viewGroup2.setTouchDelegate(e0Var);
                            return;
                        }
                        return;
                    }
                }
                if (view != null) {
                    viewGroup = (ViewGroup) view;
                    childCount = viewGroup.getChildCount();
                    i6 = 0;
                    z2 = z2;
                    while (i6 < childCount) {
                        childAt = viewGroup.getChildAt(i6);
                        if (childAt.getVisibility() == 0) {
                            measuredWidth = childAt.getMeasuredWidth() / 2;
                            if (i6 == 0) {
                                i10 = measuredWidth;
                            } else {
                                i10 = 0;
                            }
                            e0Var.a(childAt, y0.c0.a(i10, measuredWidth, 0, measuredWidth));
                            z2 = true;
                        }
                        i6++;
                        z2 = z2;
                    }
                }
                if (z2) {
                    viewGroup2.setTouchDelegate(e0Var);
                    return;
                }
                return;
            case 3:
                ((gi.k) this.f9958h).K((Typeface) this.f9959i);
                return;
            case 4:
                android.support.v4.media.n nVar3 = (android.support.v4.media.n) this.f9958h;
                x0.a aVar = (x0.a) this.f9959i;
                nVar3.getClass();
                y0.e0 e0Var2 = new y0.e0((View) nVar3.f587h);
                Iterator it2 = ((Queue) nVar3.f588i).iterator();
                while (it2.hasNext()) {
                    ((x0.a) it2.next()).accept(e0Var2);
                }
                aVar.accept(e0Var2);
                int i17 = y0.e0.f25848c;
                return;
            case 5:
            default:
                bd.e eVar = (bd.e) this.f9958h;
                fd.v0 v0Var = (fd.v0) this.f9959i;
                gi.k.m(eVar, "$this_setCurrentItem");
                gi.k.m(v0Var, "this$0");
                bd.c cVar = v0Var.f11150r;
                eVar.f3765j.b((cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null) ? 0 : stackedWidgetFastRecyclerView.getCurrentPage(), false);
                return;
            case 6:
                String str = (String) this.f9958h;
                n1.j jVar = (n1.j) this.f9959i;
                n1.b bVar = n1.c.f18010a;
                gi.k.m(jVar, "$violation");
                Log.e("FragmentStrictMode", "Policy violation with PENALTY_DEATH in " + str, jVar);
                throw jVar;
            case 7:
                DispatchQueue.m7dispatchAndEnqueue$lambda2$lambda1((DispatchQueue) this.f9958h, (Runnable) this.f9959i);
                return;
            case 8:
                androidx.picker.widget.k kVar = (androidx.picker.widget.k) this.f9958h;
                t1 t1Var = (t1) this.f9959i;
                kVar.getClass();
                SeslAppPickerSelectLayout seslAppPickerSelectLayout = kVar.f2660b;
                x1.b.a(seslAppPickerSelectLayout, "setItemAnimator =" + t1Var);
                seslAppPickerSelectLayout.f2330i.setItemAnimator(t1Var);
                return;
            case 9:
                ProfileInstallerInitializer profileInstallerInitializer = (ProfileInstallerInitializer) this.f9958h;
                Context context = (Context) this.f9959i;
                profileInstallerInitializer.getClass();
                t2.h.a(Looper.getMainLooper()).postDelayed(new t2.e(context, 0), new Random().nextInt(Math.max(1000, 1)) + 5000);
                return;
            case 10:
                f3.x xVar = (f3.x) this.f9958h;
                String[] strArr = (String[]) this.f9959i;
                int i18 = f3.w.f10288h;
                gi.k.m(xVar, "this$0");
                gi.k.m(strArr, "$tables");
                f3.u uVar = xVar.f10291b;
                String[] strArr2 = (String[]) Arrays.copyOf(strArr, strArr.length);
                uVar.getClass();
                gi.k.m(strArr2, "tables");
                synchronized (uVar.f10281j) {
                    Iterator it3 = uVar.f10281j.iterator();
                    while (true) {
                        m.e eVar2 = (m.e) it3;
                        if (eVar2.hasNext()) {
                            Map.Entry entry = (Map.Entry) eVar2.next();
                            gi.k.l(entry, "(observer, wrapper)");
                            f3.s sVar = (f3.s) entry.getKey();
                            f3.t tVar = (f3.t) entry.getValue();
                            switch (((f3.f) sVar).f10193b) {
                                case 1:
                                    z3 = true;
                                    break;
                                default:
                                    z3 = false;
                                    break;
                            }
                            if (!z3) {
                                tVar.b(strArr2);
                            }
                        }
                    }
                }
                return;
            case 11:
                Runnable runnable2 = (Runnable) this.f9958h;
                s0 s0Var2 = (s0) this.f9959i;
                gi.k.m(runnable2, "$command");
                gi.k.m(s0Var2, "this$0");
                try {
                    runnable2.run();
                    return;
                } finally {
                    s0Var2.a();
                }
            case 12:
                ((RegionSamplingHelper) this.f9958h).lambda$unregisterSamplingListener$1((SurfaceControl) this.f9959i);
                return;
            case 13:
                ((SamsungAccountManager) this.f9958h).lambda$updateCountryCodeByProvider$0((Context) this.f9959i);
                return;
            case 14:
                i8.g.a((i8.g) this.f9958h, (ImageView) this.f9959i);
                return;
            case 15:
                com.honeyspace.core.repository.t.a((com.honeyspace.core.repository.t) this.f9958h, (String) this.f9959i);
                return;
            case 16:
                GestureTaskListView.requestAppearTaskList$lambda$17((GestureTaskListView) this.f9958h, (MotionEvent) this.f9959i);
                return;
            case 17:
                String str2 = (String) this.f9958h;
                Map<String, String> map = (Map) this.f9959i;
                i9.c cVar2 = i9.c.f14208e;
                gi.k.m(str2, "$eventId");
                gi.k.m(map, "$detail");
                Map<String, String> mapBuild = new LogBuilders.EventBuilder().setEventId("FD_".concat(str2)).setDimension(map).build();
                gi.k.l(mapBuild, "EventBuilder()\n         …                 .build()");
                i9.c.f14208e.getClass();
                i9.c.h(mapBuild);
                return;
            case 18:
                ShellAnimationRunner.onAnimationStart$lambda$5$lambda$4((Runnable) this.f9958h, (ShellAnimationRunner) this.f9959i);
                return;
            case 19:
                ShellTransitionManager.startShellTransition$lambda$47((ShellTransitionManager) this.f9958h, (ShellTransition.Info) this.f9959i);
                return;
            case 20:
                AppLaunchAnimationDelegate.AnonymousClass2.onAnimationStart$lambda$0((AppLaunchAnimationDelegate) this.f9958h, (AnimatorSet) this.f9959i);
                return;
            case 21:
                FloatingIconView.Companion.getFakeFloatingView$lambda$5((FloatingIconView) this.f9958h, (ViewGroup) this.f9959i);
                return;
            case 22:
                FloatingWidgetView.init$lambda$2$lambda$0((FloatingWidgetView) this.f9958h, (ViewGroup) this.f9959i);
                return;
            case 23:
                ReleaseCheck.addOnSafeToReleaseCallback$lambda$0((Runnable) this.f9958h, (Runnable) this.f9959i);
                return;
            case 24:
                RemoveFromHome.onClick$lambda$0((RemoveFromHome) this.f9958h, (View) this.f9959i);
                return;
            case 25:
                BaseItem baseItem = (BaseItem) this.f9958h;
                ka.q qVar = (ka.q) this.f9959i;
                gi.k.m(baseItem, "$item");
                gi.k.m(qVar, "this$0");
                if (Rune.Companion.getSUPPORT_FOLDER_LOCK()) {
                    FolderItem folderItem = (FolderItem) baseItem;
                    if (gi.k.d(folderItem.isLocked().getValue(), Boolean.TRUE)) {
                        folderItem.getFolderEvent().getRemoveLockedFolder().mo181invoke();
                        return;
                    }
                }
                BuildersKt__Builders_commonKt.launch$default(qVar.f16333l, null, null, new ka.o(qVar, baseItem, null), 3, null);
                return;
            case 26:
                PageIndicatorView pageIndicatorView = (PageIndicatorView) this.f9958h;
                OpenPopupFolderContainer openPopupFolderContainer = (OpenPopupFolderContainer) this.f9959i;
                int i19 = OpenPopupFolderContainer.f6819u;
                gi.k.m(pageIndicatorView, "$it");
                gi.k.m(openPopupFolderContainer, "this$0");
                pageIndicatorView.changeMarkerColor(openPopupFolderContainer.getViewModel().D());
                return;
            case 27:
                xb.m0 m0Var = (xb.m0) this.f9958h;
                FrameLayout frameLayout = (FrameLayout) this.f9959i;
                gi.k.m(m0Var, "this$0");
                gi.k.m(frameLayout, "$it");
                Bitmap capturedBlurBitmap = m0Var.getBackgroundManager().getCapturedBlurBitmap(new Rect(frameLayout.getLeft(), frameLayout.getTop(), frameLayout.getRight(), frameLayout.getBottom()));
                if (capturedBlurBitmap != null) {
                    View view4 = new View(m0Var.getContext());
                    view4.setBackground(m0Var.c().getBlurShape());
                    view4.setClipToOutline(true);
                    frameLayout.addView(view4, 0, new ActionBar.LayoutParams(-1, -1));
                    SemBlurInfoWrapper.INSTANCE.setSemBlurInfo(view4, 1, (88 & 4) != 0 ? null : Integer.valueOf(m0Var.getContext().getResources().getInteger(R.integer.homescreen_multi_select_panel_captured_blur_radius)), (88 & 8) != 0 ? null : null, (88 & 16) != 0 ? null : null, (88 & 32) != 0 ? null : capturedBlurBitmap, (88 & 64) != 0 ? null : null);
                    return;
                }
                return;
            case 28:
                xb.m0 m0Var2 = (xb.m0) this.f9958h;
                rb.a aVar2 = (rb.a) this.f9959i;
                gi.k.m(m0Var2, "this$0");
                gi.k.m(aVar2, "$it");
                View view5 = m0Var2.getView();
                View root = aVar2.getRoot();
                gi.k.l(root, "it.root");
                ViewExtensionKt.removeView(view5, root);
                m0Var2.I = null;
                if (gi.k.d(m0Var2.getCurrentChangeState(), HomeScreen.Normal.INSTANCE)) {
                    m0Var2.p(true);
                    return;
                }
                return;
        }
    }
}
