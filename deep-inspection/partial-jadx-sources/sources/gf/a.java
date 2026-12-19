package gf;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.view.Display;
import android.view.View;
import android.view.ViewParent;
import android.widget.ImageView;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.widget.WidgetData;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.presentation.AddWidgetView;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ExpandedWidgetViewTablet;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayoutContainer;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.samsung.android.sdk.pen.ocr.SpenOcrEngine;
import com.samsung.app.honeyspace.edge.appsedge.ui.folder.viewmodel.AppsEdgeFolderViewModel;
import com.sec.android.app.launcher.LauncherApplication;
import com.sec.android.app.launcher.R;
import com.sec.android.app.launcher.gts.HoneySpaceGtsCellProvider;
import com.sec.android.app.launcher.overlayapps.OverlayAppsService;
import dagger.hilt.EntryPoints;
import java.util.ArrayList;
import java.util.Iterator;
import kotlinx.coroutines.CompletableJob;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import lf.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12121e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f12122h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(int i6, Object obj) {
        super(0);
        this.f12121e = i6;
        this.f12122h = obj;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f12121e;
        Object obj = this.f12122h;
        switch (i6) {
            case 3:
                return Integer.valueOf(((lf.b) obj).d());
            default:
                return Integer.valueOf(((i0) obj).getItem().getId());
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowBounds mo181invoke() {
        int i6 = this.f12121e;
        Object obj = this.f12122h;
        switch (i6) {
            case 4:
                lf.s sVar = (lf.s) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(sVar.f17043e), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(sVar.f17043e);
            default:
                LauncherApplication launcherApplication = (LauncherApplication) obj;
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(launcherApplication), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(launcherApplication);
        }
    }

    public final void invoke() {
        int i6 = this.f12121e;
        Object obj = this.f12122h;
        switch (i6) {
            case 2:
                Iterator it = ((ArrayList) obj).iterator();
                while (it.hasNext()) {
                    Iterator<T> it2 = ((WidgetListData) it.next()).getWidgetData().iterator();
                    while (it2.hasNext()) {
                        ((WidgetData) it2.next()).setDrawable(null);
                    }
                }
                break;
            default:
                ((AppsEdgeFolderViewModel) obj).x0();
                break;
        }
    }

    /* JADX WARN: Code duplicated, block: B:71:0x01c7  */
    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        boolean z2;
        boolean z3;
        boolean z9;
        Drawable drawable;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f12121e;
        boolean zA = true;
        HoneySpaceComponent honeySpaceComponent = null;
        Object obj = this.f12122h;
        switch (i6) {
            case 0:
                switch (i6) {
                    case 0:
                        return ((AddWidgetView) obj).f7383e;
                    default:
                        return ((ExpandedWidgetViewTablet) obj).f7386e;
                }
            case 1:
                switch (i6) {
                    case 0:
                        return ((AddWidgetView) obj).f7383e;
                    default:
                        return ((ExpandedWidgetViewTablet) obj).f7386e;
                }
            case 2:
                invoke();
                return nVar;
            case 3:
                return mo181invoke();
            case 4:
                return mo181invoke();
            case 5:
                return mo181invoke();
            case 6:
                ViewParent parent = ((WorkspaceCellLayoutContainer) obj).getParent();
                gi.k.k(parent, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView");
                return (WorkspaceFastRecyclerView) parent;
            case 7:
                return ((kf.m) obj).f16525j.getAllWidgetInfo();
            case 8:
                View view = ((qf.d) obj).f20931i;
                if (view == null) {
                    return null;
                }
                ViewExtensionKt.removeFromParent(view);
                return nVar;
            case 9:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(((tf.d) obj).f23056e), SingletonEntryPoint.class)).getSALoggingHelper();
            case 10:
                Context context = ((yf.a) obj).f26114a;
                gi.k.l(context, "this.applicationContext");
                qh.a aVar = new qh.a(context);
                try {
                    PackageInfo packageInfo = context.getPackageManager().getPackageInfo("com.samsung.android.sdk.ocr", 128);
                    Log.i("Recognizer", "OCRDataProvider Version = " + packageInfo.versionName + ", Version Code = " + Integer.toString(packageInfo.versionCode));
                    z2 = packageInfo.versionCode < 110000000;
                } catch (PackageManager.NameNotFoundException unused) {
                    Log.e("Recognizer", "OCRDataProvider is not found");
                } catch (Exception e3) {
                    Log.e("Recognizer", e3.getLocalizedMessage());
                }
                if (z2) {
                    if (xh.a.a()) {
                        if (!SpenOcrEngine.f7669a) {
                            Log.e("SpenOcrEngine", "SOCR is not supported: so library does not exist.");
                        } else {
                            try {
                                Log.i("SpenOcrEngine", "OCRDataProvider Version = " + context.getPackageManager().getPackageInfo("com.samsung.android.sdk.ocr", 128).versionName);
                                z3 = true;
                            } catch (PackageManager.NameNotFoundException unused2) {
                                Log.e("SpenOcrEngine", "OCRDataProvider is not found");
                                z3 = false;
                            } catch (Exception e10) {
                                Log.e("SpenOcrEngine", e10.getLocalizedMessage());
                                z3 = false;
                            }
                            if (z3) {
                                z9 = true;
                            } else {
                                Log.e("SpenOcrEngine", "SOCR is not supported: OCR provider does not exist.");
                            }
                            if (!z9) {
                                zA = false;
                            }
                        }
                        z9 = false;
                        if (!z9) {
                            zA = false;
                        }
                    } else {
                        zA = false;
                    }
                } else {
                    zA = xh.a.a();
                }
                Log.i("VisionTextImpl", gi.k.U(Boolean.valueOf(zA), "isSupported "));
                if (zA) {
                    return aVar;
                }
                return null;
            case 11:
                ci.b bVar = (ci.b) obj;
                ImageView imageView = (ImageView) bVar.findViewById(R.id.pair_icon);
                imageView.setImageDrawable(bVar.f4610h);
                return imageView;
            case 12:
                invoke();
                return nVar;
            case 13:
                hj.a aVar2 = (hj.a) obj;
                int i10 = aVar2.f13680h;
                Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i10, i10, Bitmap.Config.ARGB_8888);
                gi.k.l(bitmapCreateBitmap, "createBitmap(iconSize, i… Bitmap.Config.ARGB_8888)");
                Canvas canvas = new Canvas(bitmapCreateBitmap);
                Context context2 = aVar2.f13679e;
                if (aVar2.f13681i) {
                    drawable = context2.getResources().getDrawable(R.drawable.edge_apps_btn_add_mtrl, null);
                    drawable.setColorFilter(new PorterDuffColorFilter(context2.getResources().getColor(R.color.edge_panel_empty_slot_color, null), PorterDuff.Mode.SRC_IN));
                } else {
                    drawable = context2.getResources().getDrawable(R.drawable.edge_apps_edit_ic_empty_mtrl, null);
                    drawable.setColorFilter(new PorterDuffColorFilter(context2.getResources().getColor(R.color.edge_panel_empty_slot_color, null), PorterDuff.Mode.SRC_IN));
                }
                int i11 = aVar2.f13680h;
                drawable.setBounds(0, 0, i11, i11);
                drawable.draw(canvas);
                return new BitmapDrawable(context2.getResources(), bitmapCreateBitmap);
            case 14:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(((oj.k) obj).f19452e), SingletonEntryPoint.class)).getOpenThemeDataSource();
            case 15:
                return mo181invoke();
            case 16:
                Context context3 = ((HoneySpaceGtsCellProvider) obj).getContext();
                gi.k.j(context3);
                return (ml.o) ((gl.t) ((ml.p) EntryPoints.get(context3.getApplicationContext(), ml.p.class))).f12467d1.get();
            case 17:
                CompletableJob completableJobSupervisorJob$default = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
                CoroutineDispatcher coroutineDispatcher = ((OverlayAppsService) obj).dispatcher;
                if (coroutineDispatcher != null) {
                    return CoroutineScopeKt.CoroutineScope(completableJobSupervisorJob$default.plus(coroutineDispatcher));
                }
                gi.k.Z("dispatcher");
                throw null;
            case 18:
                vl.c cVar = (vl.c) obj;
                Display display = cVar.getDisplay();
                if (display != null) {
                    honeySpaceComponent = (HoneySpaceComponent) cVar.f24591e.generatedComponent(display.getDisplayId());
                }
                return ((gl.q) ((y8.d) EntryPoints.get(honeySpaceComponent, y8.d.class))).getHoneyFactory();
            case 19:
                switch (i6) {
                    case 19:
                        return zn.a.O((Object[]) obj);
                    default:
                        return ((Iterable) obj).iterator();
                }
            case 20:
                switch (i6) {
                    case 19:
                        return zn.a.O((Object[]) obj);
                    default:
                        return ((Iterable) obj).iterator();
                }
            case 21:
                return obj;
            default:
                hn.h hVar = (hn.h) obj;
                return Integer.valueOf(t5.f.u(hVar, hVar.f13973f));
        }
    }
}
