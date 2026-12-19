package fd;

import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.graphics.Point;
import android.graphics.PointF;
import android.os.UserHandle;
import android.util.Size;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHost;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.common.widget.ResizeResult;
import com.honeyspace.ui.common.widget.WidgetManagerHelper;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Collections;
import java.util.WeakHashMap;
import y0.y0;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends k1 implements d, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f11057e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyPot f11058h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyAppWidgetHost f11059i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final WidgetSizeUtil f11060j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final StackedWidgetViewModel f11061k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final VibratorUtil f11062l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f11063m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public cd.g f11064n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList f11065o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public HoneyState f11066p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public c f11067q;

    public h(Context context, HoneyPot honeyPot, HoneyAppWidgetHost honeyAppWidgetHost, WidgetSizeUtil widgetSizeUtil, StackedWidgetViewModel stackedWidgetViewModel, VibratorUtil vibratorUtil) {
        gi.k.m(context, "context");
        gi.k.m(honeyPot, "parentHoney");
        gi.k.m(honeyAppWidgetHost, "appWidgetHost");
        gi.k.m(widgetSizeUtil, "widgetSizeUtil");
        gi.k.m(stackedWidgetViewModel, "viewModel");
        gi.k.m(vibratorUtil, "vibratorUtil");
        this.f11057e = context;
        this.f11058h = honeyPot;
        this.f11059i = honeyAppWidgetHost;
        this.f11060j = widgetSizeUtil;
        this.f11061k = stackedWidgetViewModel;
        this.f11062l = vibratorUtil;
        this.f11063m = "StackedWidgetEditAdapter";
        this.f11065o = new ArrayList();
        this.f11066p = HomeScreen.StackedWidgetEdit.INSTANCE;
    }

    public static final void a(h hVar, View view) {
        float width;
        hVar.getClass();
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

    /* JADX WARN: Multi-variable type inference failed */
    public final FrameLayout b(AppWidgetHostView appWidgetHostView, cd.e eVar, int i6, Size size) {
        Context context = this.f11057e;
        FrameLayout frameLayout = new FrameLayout(context);
        View view = new View(context);
        view.setClickable(true);
        PointF pointF = new PointF(0.0f, 0.0f);
        view.setOnTouchListener(new androidx.picker.features.composable.widget.b(9, pointF));
        view.setOnLongClickListener(new e(this, appWidgetHostView, eVar, i6, pointF));
        StackedWidgetViewModel stackedWidgetViewModel = this.f11061k;
        Integer num = (Integer) stackedWidgetViewModel.R.getValue();
        Integer num2 = 0;
        if (num == null) {
            num = num2;
        }
        int iIntValue = num.intValue();
        Integer num3 = (Integer) stackedWidgetViewModel.T.getValue();
        frameLayout.setLayoutParams(new FrameLayout.LayoutParams(iIntValue, (num3 != null ? num3 : 0).intValue(), 17));
        frameLayout.setForegroundGravity(17);
        if (size != null) {
            frameLayout.addView(appWidgetHostView, size.getWidth(), size.getHeight());
        } else {
            frameLayout.addView(appWidgetHostView);
        }
        frameLayout.addView(view);
        ViewExtensionKt.setScale(frameLayout, stackedWidgetViewModel.q());
        return frameLayout;
    }

    public final void c(int i6, int i10) {
        if (i6 != i10) {
            ArrayList arrayList = this.f11065o;
            if (i10 == arrayList.size() - 1 || i6 == arrayList.size() - 1) {
                return;
            }
            LogTagBuildersKt.info(this, "onItemChanged from=" + i6 + " to=" + i10);
            Collections.swap(arrayList, i6, i10);
            notifyItemChanged(i10);
            notifyItemChanged(i6);
        }
    }

    public final void d(ArrayList arrayList, cd.g gVar) {
        gi.k.m(arrayList, "itemList");
        this.f11064n = gVar;
        ArrayList arrayList2 = this.f11065o;
        t5.f.z(arrayList2);
        arrayList2.clear();
        arrayList2.addAll(arrayList);
        UserHandle userHandle = UserHandle.SEM_CURRENT;
        gi.k.l(userHandle, "SEM_CURRENT");
        arrayList2.add(new cd.e(1, null, new cd.f(-1, -1, "", -1, -1, userHandle, -1, 0, false, 384)));
        notifyDataSetChanged();
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f11065o.size();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f11063m;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        AppWidgetHostView appWidgetHostViewCreateDummyWidget;
        f fVar = (f) t2Var;
        gi.k.m(fVar, "holder");
        if (gi.k.d(this.f11066p, HomeScreen.StackedWidgetEdit.INSTANCE)) {
            cd.e eVar = (cd.e) this.f11065o.get(i6);
            boolean z2 = eVar.f4534c == 0;
            bd.i iVar = fVar.f11051e;
            FrameLayout frameLayout = iVar.f3779i;
            gi.k.l(frameLayout, "holder.binding.widgetView");
            cn.f fVar2 = new cn.f(cn.m.z0(k9.a.B(frameLayout), jc.c0.f15208o));
            while (fVar2.hasNext()) {
                ((View) fVar2.next()).setVisibility(z2 ? 0 : 8);
            }
            FrameLayout frameLayout2 = iVar.f3779i;
            gi.k.l(frameLayout2, "holder.binding.widgetView");
            cn.f fVar3 = new cn.f(cn.m.z0(k9.a.B(frameLayout2), jc.c0.f15207n));
            while (fVar3.hasNext()) {
                ViewExtensionKt.removeFromParent((View) fVar3.next());
            }
            int i10 = eVar.f4534c;
            StackedWidgetViewModel stackedWidgetViewModel = this.f11061k;
            if (i10 != 0) {
                LayoutInflater layoutInflater = this.f11058h.getLayoutInflater();
                int i11 = bd.g.f3770j;
                bd.g gVar = (bd.g) ViewDataBinding.inflateInternal(layoutInflater, R.layout.stacked_widget_edit_plus_page, null, false, DataBindingUtil.getDefaultComponent());
                gVar.c(stackedWidgetViewModel);
                frameLayout2.addView(gVar.getRoot(), new FrameLayout.LayoutParams(-2, -2, 17));
                return;
            }
            cd.f fVar4 = eVar.f4532a;
            fVar4.f4541m = i6;
            int i12 = fVar4.f4536h;
            iVar.c(Integer.valueOf(i12));
            LogTagBuildersKt.info(this, "onBindViewHolder " + i6 + " " + eVar);
            View view = eVar.f4533b;
            if (view instanceof HoneyAppWidgetHostView) {
                HoneyAppWidgetHostView honeyAppWidgetHostView = (HoneyAppWidgetHostView) view;
                if (honeyAppWidgetHostView.getAppWidgetInfo() != null && honeyAppWidgetHostView.getAppWidgetId() == i12) {
                    cd.g gVar2 = this.f11064n;
                    Integer numValueOf = gVar2 != null ? Integer.valueOf(gVar2.f4545a) : null;
                    LogTagBuildersKt.info(honeyAppWidgetHostView, "widgetView already added. Id=" + numValueOf + " appWidgetId=" + honeyAppWidgetHostView.getAppWidgetId() + " view=" + honeyAppWidgetHostView + " visibility=" + honeyAppWidgetHostView.getVisibility() + " alpha=" + honeyAppWidgetHostView.getAlpha());
                    ViewExtensionKt.removeFromParent(honeyAppWidgetHostView);
                    frameLayout2.addView(b(honeyAppWidgetHostView, eVar, i6, null));
                    WeakHashMap weakHashMap = y0.f25901a;
                    if (!y0.n0.c(honeyAppWidgetHostView) || honeyAppWidgetHostView.isLayoutRequested()) {
                        honeyAppWidgetHostView.addOnLayoutChangeListener(new g(this, 1));
                        return;
                    } else {
                        a(this, honeyAppWidgetHostView);
                        return;
                    }
                }
            }
            cd.g gVar3 = this.f11064n;
            if (gVar3 != null) {
                WidgetSizeUtil widgetSizeUtil = this.f11060j;
                Point workspaceCurrentGrid = widgetSizeUtil.getWorkspaceCurrentGrid();
                int i13 = fVar4.f4536h;
                Context context = this.f11057e;
                AppWidgetProviderInfo launcherAppWidgetInfo = new WidgetManagerHelper(context).getLauncherAppWidgetInfo(i13, workspaceCurrentGrid);
                boolean z3 = fVar4.f4542n == IconState.SMARTSWITCH_RESTORED.getState();
                if (launcherAppWidgetInfo == null && !z3) {
                    cd.g gVar4 = this.f11064n;
                    LogTagBuildersKt.info(this, "Id=" + (gVar4 != null ? Integer.valueOf(gVar4.f4545a) : null) + ", providerInfo is null");
                    stackedWidgetViewModel.h(i12, false);
                    return;
                }
                HoneyAppWidgetHost honeyAppWidgetHost = this.f11059i;
                if (z3) {
                    appWidgetHostViewCreateDummyWidget = honeyAppWidgetHost.createDummyWidget(context);
                } else {
                    AppWidgetHostView appWidgetHostViewCreateWidgetView = honeyAppWidgetHost.createWidgetView(context, i13, launcherAppWidgetInfo);
                    if (appWidgetHostViewCreateWidgetView instanceof HoneyAppWidgetHostView) {
                        HoneyAppWidgetHostView honeyAppWidgetHostView2 = (HoneyAppWidgetHostView) appWidgetHostViewCreateWidgetView;
                        honeyAppWidgetHostView2.setItemId(fVar4.f4535e);
                        cd.g gVar5 = this.f11064n;
                        honeyAppWidgetHostView2.setContainerItemId(gVar5 != null ? gVar5.f4545a : -1);
                    }
                    appWidgetHostViewCreateDummyWidget = appWidgetHostViewCreateWidgetView;
                }
                gVar3.f4546b = Math.min(gVar3.f4546b, workspaceCurrentGrid.x);
                int iMin = Math.min(gVar3.f4547c, workspaceCurrentGrid.y);
                gVar3.f4547c = iMin;
                WidgetSizeUtil widgetSizeUtil2 = this.f11060j;
                Context context2 = this.f11057e;
                int i14 = gVar3.f4546b;
                boolean z9 = appWidgetHostViewCreateDummyWidget instanceof HoneyAppWidgetHostView;
                HoneyAppWidgetHostView honeyAppWidgetHostView3 = z9 ? (HoneyAppWidgetHostView) appWidgetHostViewCreateDummyWidget : null;
                widgetSizeUtil2.updateWidgetSizeRanges(i13, context2, i14, iMin, (496 & 16) != 0 ? WidgetSizeUtil.Companion.getEMPTY_SIZE() : workspaceCurrentGrid, (496 & 32) != 0 ? Boolean.FALSE : honeyAppWidgetHostView3 != null ? Boolean.valueOf(honeyAppWidgetHostView3.isSmartSuggestion()) : null, (496 & 64) != 0 ? Boolean.FALSE : null, (496 & 128) != 0 ? Boolean.FALSE : null, (496 & 256) != 0 ? null : null);
                ResizeResult widgetResizeResult = widgetSizeUtil.getWidgetResizeResult(gVar3.f4546b, gVar3.f4547c);
                frameLayout2.addView(b(appWidgetHostViewCreateDummyWidget, eVar, i6, new Size(widgetResizeResult.getWidth(), widgetResizeResult.getHeight())));
                HoneyAppWidgetHostView honeyAppWidgetHostView4 = z9 ? (HoneyAppWidgetHostView) appWidgetHostViewCreateDummyWidget : null;
                if (honeyAppWidgetHostView4 != null) {
                    honeyAppWidgetHostView4.setResizeScaleResult(widgetResizeResult);
                }
                WeakHashMap weakHashMap2 = y0.f25901a;
                if (!y0.n0.c(appWidgetHostViewCreateDummyWidget) || appWidgetHostViewCreateDummyWidget.isLayoutRequested()) {
                    appWidgetHostViewCreateDummyWidget.addOnLayoutChangeListener(new g(this, 0));
                } else {
                    a(this, appWidgetHostViewCreateDummyWidget);
                }
                eVar.f4533b = appWidgetHostViewCreateDummyWidget;
                stackedWidgetViewModel.w(eVar, appWidgetHostViewCreateDummyWidget);
                int i15 = gVar3.f4546b;
                int i16 = gVar3.f4547c;
                StringBuilder sb2 = new StringBuilder("addChild Id=");
                i4.e.u(sb2, gVar3.f4545a, ", appWidgetId=", i13, ", spanX=");
                i4.e.u(sb2, i15, ", spanY=", i16, ", grid=");
                sb2.append(workspaceCurrentGrid);
                sb2.append(" view=");
                sb2.append(appWidgetHostViewCreateDummyWidget);
                LogTagBuildersKt.info(this, sb2.toString());
            }
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
        int i10 = bd.i.f3776l;
        bd.i iVar = (bd.i) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.stacked_widget_item, viewGroup, false, DataBindingUtil.getDefaultComponent());
        gi.k.l(iVar, "inflate(\n            Lay…          false\n        )");
        iVar.setLifecycleOwner(this.f11058h);
        iVar.d(this.f11061k);
        return new f(iVar);
    }
}
