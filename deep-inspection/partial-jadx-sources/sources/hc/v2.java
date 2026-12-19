package hc;

import android.graphics.PointF;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class v2 extends androidx.recyclerview.widget.k1 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RunningTaskViewModel f13524e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final QuickOptionUtil f13525h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final k3 f13526i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final VibratorUtil f13527j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneyScreenManager f13528k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f13529l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList f13530m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public RecyclerView f13531n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public b f13532o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public ic.a f13533p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final mm.j f13534q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ic.w f13535r;

    public v2(RunningTaskViewModel runningTaskViewModel, QuickOptionUtil quickOptionUtil, k3 k3Var, VibratorUtil vibratorUtil, HoneyScreenManager honeyScreenManager) {
        gi.k.m(runningTaskViewModel, "viewModel");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(k3Var, "parentHoney");
        gi.k.m(vibratorUtil, "vibratorUtil");
        gi.k.m(honeyScreenManager, "honeyScreenManager");
        this.f13524e = runningTaskViewModel;
        this.f13525h = quickOptionUtil;
        this.f13526i = k3Var;
        this.f13527j = vibratorUtil;
        this.f13528k = honeyScreenManager;
        this.f13529l = "RunningTaskListAdapter";
        this.f13530m = new ArrayList();
        this.f13534q = gi.k.G(new c(5, this));
        this.f13535r = new ic.w(k3Var.getContext().getResources().getDimensionPixelSize(R.dimen.app_widget_start_drag_threshold_docked_taskbar) / 3);
    }

    public final void a(View view, yc.g gVar) {
        this.f13526i.b();
        this.f13527j.performHapticFeedback(view, VibratorUtil.Companion.getVIBRATION_DRAG_AND_DROP());
        ic.a aVar = this.f13533p;
        if (aVar != null) {
            int i6 = gVar.f26074o;
            ic.w wVar = this.f13535r;
            wVar.getClass();
            aVar.b(view, i6, new PointF(wVar.f14291h, wVar.f14292i));
        }
    }

    public final void b(View view, yc.g gVar) {
        HoneyScreenManager honeyScreenManager = this.f13528k;
        if (honeyScreenManager.isAddWidgetState()) {
            honeyScreenManager.gotoScreen(honeyScreenManager.getCurrentHoneyScreen() == HoneyScreen.Name.HOME ? HomeScreen.Normal.INSTANCE : AppScreen.Normal.INSTANCE);
        }
        SALogging.insertEventLogDeX$default((SALogging) this.f13534q.getValue(), this.f13526i.getContext(), "900", SALogging.Constants.Event.NEW_DEX_VIEW_QUICK_OPTION_TASKBAR, 0L, null, null, 56, null);
        if (view instanceof IconView) {
            QuickOptionUtil.DefaultImpls.showForIcon$default(this.f13525h, gVar, view, this.f13526i, null, false, false, 56, null);
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f13530m.size();
    }

    @Override // androidx.recyclerview.widget.k1
    public final long getItemId(int i6) {
        Object obj = this.f13530m.get(i6);
        gi.k.k(obj, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.runningtasks.domain.model.RunningTaskItem");
        return ((yc.g) obj).f26066e;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13529l;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onAttachedToRecyclerView(RecyclerView recyclerView) {
        gi.k.m(recyclerView, "recyclerView");
        this.f13531n = recyclerView;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(androidx.recyclerview.widget.t2 t2Var, int i6) {
        IconItem iconItem;
        t2 t2Var2 = (t2) t2Var;
        gi.k.m(t2Var2, "holder");
        yc.g gVar = (yc.g) this.f13530m.get(i6);
        Object tag = t2Var2.itemView.getTag();
        View view = null;
        yc.g gVar2 = tag instanceof yc.g ? (yc.g) tag : null;
        MutableLiveData<IconStyle> style = (gVar2 == null || (iconItem = gVar2.f26073n) == null) ? null : iconItem.getStyle();
        boolean zD = gi.k.d(t2Var2.itemView.getTag(), gVar);
        RunningTaskViewModel runningTaskViewModel = this.f13524e;
        if (zD) {
            if (gi.k.d(style != null ? style.getValue() : null, runningTaskViewModel.C.getValue())) {
                return;
            }
        }
        gVar.f26074o = i6;
        t2Var2.itemView.setTag(gVar);
        IconItem iconItem2 = gVar.f26073n;
        ec.k kVar = t2Var2.f13499e;
        kVar.c(iconItem2);
        View view2 = t2Var2.itemView;
        gi.k.k(view2, "null cannot be cast to non-null type android.view.ViewGroup");
        ((ViewGroup) view2).removeAllViews();
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.gravity = 1;
        IconItem iconItem3 = gVar.f26073n;
        int i10 = 2;
        if (iconItem3 != null) {
            iconItem3.setStyle(runningTaskViewModel.C);
            Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this.f13526i, null, HoneyType.APPICON.getType(), 0, uh.a.Q(ItemType.APP.getValue(), iconItem3), 5, null);
            if (honeyCreateHoney$default == null) {
                LogTagBuildersKt.info(this, "HoneyIcon is null...");
            } else {
                view = honeyCreateHoney$default.getView();
                gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                ((IconView) view).updateRunningCueVisibility(((AppItem) iconItem3).getRunningTaskId() != -1);
            }
        }
        if (view != null) {
            view.setTag(gVar);
            IconView iconView = (IconView) view;
            iconView.setDockedTaskbarChild(true);
            iconView.getIconStyle().setAdjustIconSize(false);
            View view3 = t2Var2.itemView;
            gi.k.l(view3, "holder.itemView");
            ViewExtensionKt.addView(view3, view, layoutParams);
            view.setOnTouchListener(new androidx.picker.features.composable.widget.b(7, this));
            view.setOnLongClickListener(new com.honeyspace.ui.common.quickoption.b(this, gVar, view, i10));
            view.setOnClickListener(new v1.d(16, view, this));
            view.setOnHoverListener(this.f13532o);
            view.getLayoutParams().width = runningTaskViewModel.I;
            view.invalidate();
            FrameLayout frameLayout = kVar.f9692e;
            gi.k.l(frameLayout, "holder.binding.appIconContainer");
            frameLayout.getLayoutParams().width = runningTaskViewModel.I;
            frameLayout.invalidate();
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final androidx.recyclerview.widget.t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
        int i10 = ec.k.f9691i;
        ec.k kVar = (ec.k) ViewDataBinding.inflateInternal(layoutInflaterFrom, com.sec.android.app.launcher.R.layout.running_task_item, viewGroup, false, DataBindingUtil.getDefaultComponent());
        gi.k.l(kVar, "inflate(\n            Lay…          false\n        )");
        kVar.setLifecycleOwner(this.f13526i);
        return new t2(kVar);
    }
}
