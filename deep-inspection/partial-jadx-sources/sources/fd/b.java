package fd;

import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.graphics.Point;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.appcompat.widget.o2;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHost;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.common.widget.HoneyAppWidgetProviderInfo;
import com.honeyspace.ui.common.widget.ResizeResult;
import com.honeyspace.ui.common.widget.WidgetManagerHelper;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.WeakHashMap;
import y0.y0;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends FastRecyclerView.FastRecyclerViewAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f11026e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyAppWidgetHost f11027h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final WidgetSizeUtil f11028i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final StackedWidgetViewModel f11029j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f11030k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public cd.g f11031l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList f11032m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public HoneyState f11033n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList f11034o;

    public b(Context context, HoneyAppWidgetHost honeyAppWidgetHost, WidgetSizeUtil widgetSizeUtil, StackedWidgetViewModel stackedWidgetViewModel) {
        gi.k.m(context, "context");
        gi.k.m(widgetSizeUtil, "widgetSizeUtil");
        gi.k.m(stackedWidgetViewModel, "viewModel");
        this.f11026e = context;
        this.f11027h = honeyAppWidgetHost;
        this.f11028i = widgetSizeUtil;
        this.f11029j = stackedWidgetViewModel;
        this.f11030k = "StackedWidgetAdapter";
        this.f11032m = new ArrayList();
        this.f11033n = HomeScreen.Normal.INSTANCE;
        this.f11034o = new ArrayList();
    }

    public final void a(cd.e eVar, cd.g gVar, a aVar, HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfo) {
        AppWidgetHostView appWidgetHostViewCreateDummyWidget;
        Point workspaceCurrentGrid = this.f11028i.getWorkspaceCurrentGrid();
        cd.f fVar = eVar.f4532a;
        int i6 = fVar.f4536h;
        Context context = this.f11026e;
        AppWidgetProviderInfo launcherAppWidgetInfo = honeyAppWidgetProviderInfo != null ? honeyAppWidgetProviderInfo : new WidgetManagerHelper(context).getLauncherAppWidgetInfo(i6, workspaceCurrentGrid);
        boolean z2 = fVar.f4542n == IconState.SMARTSWITCH_RESTORED.getState();
        StackedWidgetViewModel stackedWidgetViewModel = this.f11029j;
        if (launcherAppWidgetInfo == null && !z2) {
            cd.g gVar2 = this.f11031l;
            LogTagBuildersKt.info(this, "Id=" + (gVar2 != null ? Integer.valueOf(gVar2.f4545a) : null) + ", providerInfo is null");
            stackedWidgetViewModel.g(fVar, false, "No providerInfo");
            return;
        }
        HoneyAppWidgetHost honeyAppWidgetHost = this.f11027h;
        if (z2) {
            appWidgetHostViewCreateDummyWidget = honeyAppWidgetHost.createDummyWidget(context);
        } else {
            AppWidgetHostView appWidgetHostViewCreateWidgetView = honeyAppWidgetHost.createWidgetView(context, i6, launcherAppWidgetInfo);
            if (appWidgetHostViewCreateWidgetView instanceof HoneyAppWidgetHostView) {
                HoneyAppWidgetHostView honeyAppWidgetHostView = (HoneyAppWidgetHostView) appWidgetHostViewCreateWidgetView;
                honeyAppWidgetHostView.setItemId(fVar.f4535e);
                cd.g gVar3 = this.f11031l;
                honeyAppWidgetHostView.setContainerItemId(gVar3 != null ? gVar3.f4545a : -1);
            }
            appWidgetHostViewCreateDummyWidget = appWidgetHostViewCreateWidgetView;
        }
        if (honeyAppWidgetProviderInfo != null) {
            aVar.f11023e.f3779i.removeView(eVar.f4533b);
        }
        gVar.f4546b = Math.min(gVar.f4546b, workspaceCurrentGrid.x);
        int iMin = Math.min(gVar.f4547c, workspaceCurrentGrid.y);
        gVar.f4547c = iMin;
        WidgetSizeUtil widgetSizeUtil = this.f11028i;
        Context context2 = this.f11026e;
        int i10 = gVar.f4546b;
        HoneyAppWidgetHostView honeyAppWidgetHostView2 = appWidgetHostViewCreateDummyWidget instanceof HoneyAppWidgetHostView ? (HoneyAppWidgetHostView) appWidgetHostViewCreateDummyWidget : null;
        AppWidgetHostView appWidgetHostView = appWidgetHostViewCreateDummyWidget;
        widgetSizeUtil.updateWidgetSizeRanges(i6, context2, i10, iMin, (496 & 16) != 0 ? WidgetSizeUtil.Companion.getEMPTY_SIZE() : workspaceCurrentGrid, (496 & 32) != 0 ? Boolean.FALSE : honeyAppWidgetHostView2 != null ? Boolean.valueOf(honeyAppWidgetHostView2.isSmartSuggestion()) : null, (496 & 64) != 0 ? Boolean.FALSE : null, (496 & 128) != 0 ? Boolean.FALSE : null, (496 & 256) != 0 ? null : null);
        d(appWidgetHostView, gVar.f4546b, gVar.f4547c, aVar);
        stackedWidgetViewModel.w(eVar, appWidgetHostView);
        int i11 = gVar.f4546b;
        int i12 = gVar.f4547c;
        StringBuilder sb2 = new StringBuilder("addChild Id=");
        i4.e.u(sb2, gVar.f4545a, ", appWidgetId=", i6, ", spanX=");
        i4.e.u(sb2, i11, ", spanY=", i12, ", grid=");
        sb2.append(workspaceCurrentGrid);
        sb2.append(" view=");
        sb2.append(appWidgetHostView);
        LogTagBuildersKt.info(this, sb2.toString());
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void addPage(t2 t2Var, int i6) {
        a aVar = (a) t2Var;
        gi.k.m(aVar, "holder");
        this.f11034o.add(i6, aVar);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void bindViewHolder(t2 t2Var, int i6) {
        a aVar = (a) t2Var;
        gi.k.m(aVar, "holder");
        if (gi.k.d(this.f11033n, HomeScreen.Normal.INSTANCE)) {
            cd.e eVar = (cd.e) this.f11032m.get(i6);
            bd.i iVar = aVar.f11023e;
            FrameLayout frameLayout = iVar.f3779i;
            gi.k.l(frameLayout, "holder.binding.widgetView");
            cn.f fVar = new cn.f(cn.m.z0(k9.a.B(frameLayout), jc.c0.f15204k));
            while (fVar.hasNext()) {
                ((View) fVar.next()).setVisibility(8);
            }
            FrameLayout frameLayout2 = iVar.f3779i;
            gi.k.l(frameLayout2, "holder.binding.widgetView");
            cn.f fVar2 = new cn.f(cn.m.z0(k9.a.B(frameLayout2), jc.c0.f15205l));
            while (fVar2.hasNext()) {
                ViewExtensionKt.removeFromParent((View) fVar2.next());
            }
            View view = eVar.f4533b;
            if (view instanceof HoneyAppWidgetHostView) {
                HoneyAppWidgetHostView honeyAppWidgetHostView = (HoneyAppWidgetHostView) view;
                if (honeyAppWidgetHostView.getAppWidgetInfo() != null) {
                    int appWidgetId = honeyAppWidgetHostView.getAppWidgetId();
                    cd.f fVar3 = eVar.f4532a;
                    if (appWidgetId == fVar3.f4536h) {
                        cd.g gVar = this.f11031l;
                        Integer numValueOf = gVar != null ? Integer.valueOf(gVar.f4545a) : null;
                        LogTagBuildersKt.info(honeyAppWidgetHostView, "widgetView already added. Id=" + numValueOf + " appWidgetId=" + honeyAppWidgetHostView.getAppWidgetId() + " view=" + honeyAppWidgetHostView + " visibility=" + honeyAppWidgetHostView.getVisibility() + " alpha=" + honeyAppWidgetHostView.getAlpha());
                        ViewExtensionKt.removeFromParent(honeyAppWidgetHostView);
                        honeyAppWidgetHostView.setVisibility(0);
                        ViewExtensionKt.setScale(honeyAppWidgetHostView, 1.0f);
                        d(honeyAppWidgetHostView, fVar3.f4538j, fVar3.f4539k, aVar);
                        return;
                    }
                }
            }
            cd.g gVar2 = this.f11031l;
            if (gVar2 != null) {
                a(eVar, gVar2, aVar, null);
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final t2 createViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
        int i10 = bd.i.f3776l;
        bd.i iVar = (bd.i) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.stacked_widget_item, viewGroup, false, DataBindingUtil.getDefaultComponent());
        gi.k.l(iVar, "inflate(\n            Lay…          false\n        )");
        return new a(iVar);
    }

    public final void d(AppWidgetHostView appWidgetHostView, int i6, int i10, a aVar) {
        if (!(appWidgetHostView instanceof HoneyAppWidgetHostView)) {
            aVar.f11023e.f3779i.addView(appWidgetHostView);
            return;
        }
        ResizeResult widgetResizeResult = this.f11028i.getWidgetResizeResult(i6, i10);
        aVar.f11023e.f3779i.addView(appWidgetHostView, widgetResizeResult.getWidth(), widgetResizeResult.getHeight());
        ((HoneyAppWidgetHostView) appWidgetHostView).setResizeScaleResult(widgetResizeResult);
        WeakHashMap weakHashMap = y0.f25901a;
        if (!y0.n0.c(appWidgetHostView) || appWidgetHostView.isLayoutRequested()) {
            appWidgetHostView.addOnLayoutChangeListener(new o2(5, this));
        } else {
            g(appWidgetHostView);
        }
    }

    public final void f(ArrayList arrayList, cd.g gVar) {
        View view;
        gi.k.m(arrayList, "itemList");
        if (arrayList.isEmpty()) {
            return;
        }
        this.f11031l = gVar;
        ArrayList<cd.e> arrayList2 = this.f11032m;
        int size = arrayList2.size() - arrayList.size();
        if (size > 0) {
            an.b it = new an.c(1, size).iterator();
            while (it.f538i) {
                notifyRemoveViewHolder(arrayList2.size() - it.a());
            }
        }
        arrayList2.clear();
        arrayList2.addAll(arrayList);
        ArrayList arrayList3 = new ArrayList();
        Iterator it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            View view2 = ((cd.e) it2.next()).f4533b;
            if (view2 != null) {
                arrayList3.add(view2);
            }
        }
        Iterator it3 = arrayList3.iterator();
        while (it3.hasNext()) {
            ViewExtensionKt.removeFromParent((View) it3.next());
        }
        for (cd.e eVar : arrayList2) {
            if (!eVar.f4532a.f4543o && (view = eVar.f4533b) != null) {
                view.setOnLongClickListener(null);
            }
        }
        notifyDataSetChanged();
    }

    public final void g(View view) {
        float width;
        HoneyAppWidgetHostView honeyAppWidgetHostView = view instanceof HoneyAppWidgetHostView ? (HoneyAppWidgetHostView) view : null;
        if (honeyAppWidgetHostView != null) {
            if (honeyAppWidgetHostView.getLayoutDirection() == 1) {
                ResizeResult resizeResult = honeyAppWidgetHostView.getResizeResult();
                width = resizeResult != null ? resizeResult.getWidth() : 0;
            } else {
                width = 0.0f;
            }
            honeyAppWidgetHostView.setPivotX(width);
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final int getItemCount() {
        return this.f11032m.size();
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f11030k;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final t2 getViewHolder(int i6) {
        ArrayList arrayList = this.f11034o;
        if (i6 >= arrayList.size()) {
            return null;
        }
        return (a) arrayList.get(i6);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void removePage(int i6) {
        this.f11034o.remove(i6);
    }
}
