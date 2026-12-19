package hc;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.view.DragEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.lifecycle.ViewModelLazy;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.NoScrollRecyclerView;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.taskbar.DockedTaskbarAnimationHelper;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.util.ResourceUtil;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class k3 extends e {

    @Inject
    public ClipDataHelper clipDataHelper;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final QuickOptionUtil f13370l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HoneySharedData f13371m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final BadgeDataSource f13372n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final VibratorUtil f13373o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final HoneySystemSource f13374p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final DockedTaskbarAnimationHelper f13375q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final CommonSettingsDataSource f13376r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final HoneySpacePackageSource f13377s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final String f13378t;

    @Inject
    public TaskbarTips taskbarTips;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final ViewModelLazy f13379u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final ViewModelLazy f13380v;
    public final mm.j w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public NoScrollRecyclerView f13381x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public ImageView f13382y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public ec.m f13383z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public k3(Context context, QuickOptionUtil quickOptionUtil, HoneySharedData honeySharedData, BadgeDataSource badgeDataSource, VibratorUtil vibratorUtil, HoneySystemSource honeySystemSource, DockedTaskbarAnimationHelper dockedTaskbarAnimationHelper, CombinedDexInfo combinedDexInfo, CommonSettingsDataSource commonSettingsDataSource, HoneySpacePackageSource honeySpacePackageSource) {
        super(context, honeySharedData, combinedDexInfo);
        gi.k.m(context, "context");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(badgeDataSource, "badgeDataSource");
        gi.k.m(vibratorUtil, "vibratorUtil");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(dockedTaskbarAnimationHelper, "dockedTaskbarAnimationHelper");
        gi.k.m(combinedDexInfo, "combinedDexInfo");
        gi.k.m(commonSettingsDataSource, "commonSettingsDataSource");
        gi.k.m(honeySpacePackageSource, "honeySpacePackageSource");
        this.f13370l = quickOptionUtil;
        this.f13371m = honeySharedData;
        this.f13372n = badgeDataSource;
        this.f13373o = vibratorUtil;
        this.f13374p = honeySystemSource;
        this.f13375q = dockedTaskbarAnimationHelper;
        this.f13376r = commonSettingsDataSource;
        this.f13377s = honeySpacePackageSource;
        this.f13378t = "RunningTaskPot";
        i3 i3Var = new i3(this);
        this.f13379u = new ViewModelLazy(kotlin.jvm.internal.a0.a(HotseatViewModel.class), new r9.l(this, 12), i3Var, null, 8, null);
        j3 j3Var = new j3(this);
        r9.l lVar = new r9.l(this, 13);
        this.f13380v = new ViewModelLazy(kotlin.jvm.internal.a0.a(RunningTaskViewModel.class), lVar, j3Var, null, 8, null);
        this.w = gi.k.G(new c(6, this));
    }

    @Override // hc.e
    public final void a(boolean z2) {
        ic.a uVar;
        if (z2) {
            RunningTaskViewModel runningTaskViewModelD = d();
            ClipDataHelper clipDataHelper = this.clipDataHelper;
            if (clipDataHelper == null) {
                gi.k.Z("clipDataHelper");
                throw null;
            }
            uVar = new ic.x(runningTaskViewModelD, clipDataHelper, this.f13376r, this.f13377s);
        } else {
            TaskbarTips taskbarTips = this.taskbarTips;
            if (taskbarTips == null) {
                gi.k.Z("taskbarTips");
                throw null;
            }
            uVar = new ic.u(taskbarTips);
        }
        this.f13249i = uVar;
        v2 v2Var = (v2) this.w.getValue();
        ic.a aVar = this.f13249i;
        if (aVar == null) {
            throw new IllegalStateException("Required value was null.".toString());
        }
        v2Var.getClass();
        v2Var.f13533p = aVar;
    }

    public final void c(List list, boolean z2) {
        MutableStateFlow state = HoneySharedDataKt.getState(this.f13371m, "HotseatCount");
        gi.k.j(state);
        int iIntValue = ((Number) state.getValue()).intValue();
        int iIntValue2 = ((Number) d().H.getValue()).intValue();
        if (((List) d().B.getValue()).size() + iIntValue > iIntValue2) {
            int i6 = iIntValue2 - iIntValue;
            d().D.setValue(Integer.valueOf(i6));
            e(list.subList(0, i6), z2);
        } else {
            d().D.setValue(0);
            e(list, z2);
        }
        ImageView imageView = this.f13382y;
        if (imageView != null) {
            BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new x2(this, imageView, this, null), 3, null);
        } else {
            gi.k.Z("moreTaskButtonView");
            throw null;
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        ec.m mVar = (ec.m) DataBindingUtil.inflate(getLayoutInflater(), R.layout.running_task_pot_main, null, false);
        gi.k.l(mVar, "this");
        this.f13383z = mVar;
        mVar.c(d());
        mVar.setLifecycleOwner(this);
        final NoScrollRecyclerView noScrollRecyclerView = mVar.f9696h;
        this.f13381x = noScrollRecyclerView;
        v2 v2Var = (v2) this.w.getValue();
        v2Var.f13532o = new b(d().f7033q, this.f13370l, getContext());
        noScrollRecyclerView.setAdapter(v2Var);
        noScrollRecyclerView.setItemAnimator(new s2());
        getContext();
        noScrollRecyclerView.setLayoutManager(new GridLayoutManager(1, 0, false));
        ImageView imageView = mVar.f9695e;
        gi.k.l(imageView, "moreTaskButton");
        this.f13382y = imageView;
        imageView.setOnClickListener(new e2.a(19, this));
        noScrollRecyclerView.setOnDragListener(new View.OnDragListener() { // from class: hc.w2
            @Override // android.view.View.OnDragListener
            public final boolean onDrag(View view, DragEvent dragEvent) {
                NoScrollRecyclerView noScrollRecyclerView2 = noScrollRecyclerView;
                gi.k.m(noScrollRecyclerView2, "$this_run");
                k3 k3Var = this;
                gi.k.m(k3Var, "this$0");
                if (dragEvent.getAction() == 4) {
                    for (View view2 : k9.a.B(noScrollRecyclerView2)) {
                        gi.k.k(view2, "null cannot be cast to non-null type android.widget.FrameLayout");
                        ((FrameLayout) view2).getChildAt(0).setAlpha(1.0f);
                    }
                }
                ic.a aVar = k3Var.f13249i;
                if (aVar != null) {
                    return aVar.a(dragEvent);
                }
                return false;
            }
        });
        d().f7039x.observe(this, new com.honeyspace.ui.common.d(6, new androidx.compose.ui.platform.e(28, this)));
        noScrollRecyclerView.stopScroll();
        View root = mVar.getRoot();
        gi.k.l(root, "root");
        return root;
    }

    public final RunningTaskViewModel d() {
        return (RunningTaskViewModel) this.f13380v.getValue();
    }

    public final void e(List list, boolean z2) {
        Integer num;
        mm.j jVar = this.w;
        v2 v2Var = (v2) jVar.getValue();
        int i6 = d().I;
        RecyclerView recyclerView = v2Var.f13531n;
        int i10 = 0;
        if (recyclerView != null) {
            for (View view : k9.a.B(recyclerView)) {
                view.getLayoutParams().width = i6;
                view.invalidate();
                View childAt = ((ViewGroup) view).getChildAt(0);
                gi.k.l(childAt, "it as ViewGroup).getChildAt(0)");
                childAt.getLayoutParams().width = i6;
                childAt.invalidate();
            }
        }
        g();
        RunningTaskViewModel runningTaskViewModelD = d();
        MutableLiveData mutableLiveData = runningTaskViewModelD.w;
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        SettingsKey<Integer> navigation_bar_gesture_while_hidden = globalSettingKeys.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN();
        GlobalSettingsDataSource globalSettingsDataSource = runningTaskViewModelD.f7030n;
        Integer num2 = (Integer) globalSettingsDataSource.get(navigation_bar_gesture_while_hidden).getValue();
        mutableLiveData.setValue((num2 != null && num2.intValue() == 1 && (num = (Integer) globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_HINT()).getValue()) != null && num.intValue() == 1) ? 16 : 17);
        Boolean boolValueOf = Boolean.valueOf(((Number) runningTaskViewModelD.E.getValue()).intValue() > 0);
        if (!boolValueOf.booleanValue()) {
            runningTaskViewModelD.f(PanelState.CLOSE);
        }
        runningTaskViewModelD.f7040y.setValue(boolValueOf);
        ec.m mVar = this.f13383z;
        if (mVar == null) {
            gi.k.Z("binding");
            throw null;
        }
        mVar.executePendingBindings();
        v2 v2Var2 = (v2) jVar.getValue();
        v2Var2.getClass();
        gi.k.m(list, "_itemList");
        androidx.recyclerview.widget.t tVarG = k9.a.g(new u2(v2Var2, list, i10));
        ArrayList arrayList = v2Var2.f13530m;
        arrayList.clear();
        arrayList.addAll(list);
        if (z2) {
            tVarG.a(new androidx.recyclerview.widget.y0(v2Var2));
        } else {
            v2Var2.notifyDataSetChanged();
        }
        BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new h3(list, this, z2, null), 3, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void f() {
        MutableLiveData mutableLiveData = d().C;
        IconStyle iconStyle = (IconStyle) d().C.getValue();
        mutableLiveData.postValue(iconStyle != null ? iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : d().J, (32766 & 2) != 0 ? iconStyle.hideLabel : true, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false) : null);
        RunningTaskViewModel runningTaskViewModelD = d();
        runningTaskViewModelD.getClass();
        Integer num = (Integer) runningTaskViewModelD.f7030n.get(GlobalSettingKeys.INSTANCE.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()).getValue();
        boolean z2 = num != null && num.intValue() == 1;
        double screenInches = ResourceUtil.INSTANCE.getScreenInches(runningTaskViewModelD.f7023e);
        MutableStateFlow mutableStateFlow = runningTaskViewModelD.G;
        if (screenInches >= 10.0d) {
            if (z2) {
                mutableStateFlow.setValue(17);
            } else {
                mutableStateFlow.setValue(15);
            }
        } else if (z2) {
            mutableStateFlow.setValue(11);
        } else {
            mutableStateFlow.setValue(9);
        }
        DockedTaskbarAnimationHelper dockedTaskbarAnimationHelper = this.f13375q;
        if (dockedTaskbarAnimationHelper.isAnimationAvailable()) {
            dockedTaskbarAnimationHelper.enableLayoutTransition();
            ec.m mVar = this.f13383z;
            if (mVar == null) {
                gi.k.Z("binding");
                throw null;
            }
            mVar.f9697i.setClipChildren(false);
        } else {
            dockedTaskbarAnimationHelper.disableLayoutTransition();
            ec.m mVar2 = this.f13383z;
            if (mVar2 == null) {
                gi.k.Z("binding");
                throw null;
            }
            mVar2.f9697i.setClipChildren(true);
        }
        c((List) d().B.getValue(), !((Collection) d().B.getValue()).isEmpty());
    }

    public final void g() {
        MutableLiveData<Drawable> icon;
        if (((Number) d().E.getValue()).intValue() <= 0 || d().K <= 0) {
            return;
        }
        RunningTaskViewModel runningTaskViewModelD = d();
        IconItem iconItem = ((yc.g) ((List) d().B.getValue()).get(((Number) d().E.getValue()).intValue())).f26073n;
        gi.k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
        runningTaskViewModelD.getClass();
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(runningTaskViewModelD), null, null, new jc.t1(runningTaskViewModelD, (AppItem) iconItem, null), 3, null);
        IconItem iconItem2 = ((yc.g) ((List) d().B.getValue()).get(((Number) d().E.getValue()).intValue())).f26073n;
        Drawable value = (iconItem2 == null || (icon = iconItem2.getIcon()) == null) ? null : icon.getValue();
        Drawable drawable = getContext().getResources().getDrawable(R.drawable.new_mode_more_apps);
        int i6 = d().J;
        if (i6 < 1) {
            i6 = 1;
        }
        int i10 = (int) (((double) d().K) * 0.94d);
        int i11 = (int) (((double) d().J) * 0.94d);
        if (i11 < 1) {
            i11 = 1;
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(d().K, i6, Bitmap.Config.ARGB_8888);
        gi.k.l(bitmapCreateBitmap, "createBitmap(\n          …g.ARGB_8888\n            )");
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        float dimension = getContext().getResources().getDimension(R.dimen.more_task_icon_offset);
        gi.k.l(drawable, "moreTaskIcon");
        Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(k9.a.v0(drawable, 0, 0, 7), i10, i11, true);
        gi.k.l(bitmapCreateScaledBitmap, "createScaledBitmap(\n    …   true\n                )");
        canvas.drawBitmap(bitmapCreateScaledBitmap, dimension, dimension, (Paint) null);
        if (value != null) {
            Bitmap bitmapCreateScaledBitmap2 = Bitmap.createScaledBitmap(k9.a.v0(value, 0, 0, 7).copy(Bitmap.Config.ARGB_8888, true), i6, i6, true);
            gi.k.l(bitmapCreateScaledBitmap2, "createScaledBitmap(\n    …   true\n                )");
            canvas.drawBitmap(bitmapCreateScaledBitmap2, new Matrix(), null);
        }
        ImageView imageView = this.f13382y;
        if (imageView == null) {
            gi.k.Z("moreTaskButtonView");
            throw null;
        }
        Resources resources = getContext().getResources();
        gi.k.l(resources, "context.resources");
        imageView.setBackground(new BitmapDrawable(resources, bitmapCreateBitmap));
        int i12 = (d().I - i6) / 2;
        ImageView imageView2 = this.f13382y;
        if (imageView2 == null) {
            gi.k.Z("moreTaskButtonView");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams = imageView2.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        marginLayoutParams.setMarginStart(i12);
        marginLayoutParams.setMarginEnd(i12);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13378t;
    }

    public final void h() {
        d().K = ((int) getContext().getResources().getFraction(R.fraction.more_task_icon_width, getContext().getResources().getDisplayMetrics().widthPixels, 1)) + d().J;
        ImageView imageView = this.f13382y;
        if (imageView == null) {
            gi.k.Z("moreTaskButtonView");
            throw null;
        }
        imageView.getLayoutParams().width = d().K;
    }

    @Override // hc.e, com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        Flow flowOnEach;
        Flow flowOnEach2;
        Flow flowOnEach3;
        super.onViewCreated();
        FlowKt.launchIn(FlowKt.onEach(d().B, new y2(this, null)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(this.f13374p.getIconSource().getIconCacheResetForTaskbar(), new z2(this, null)), getHoneyPotScope());
        h();
        FlowKt.launchIn(FlowKt.onEach(((HotseatViewModel) this.f13379u.getValue()).R, new a3(this, null)), getHoneyPotScope());
        HoneySharedData honeySharedData = this.f13371m;
        MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "RemovedRunningHotSeatTask");
        if (event != null && (flowOnEach3 = FlowKt.onEach(event, new b3(this, null))) != null) {
            FlowKt.launchIn(flowOnEach3, getHoneyPotScope());
        }
        MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "AddToHotSeat");
        if (event2 != null && (flowOnEach2 = FlowKt.onEach(event2, new e3(this, null))) != null) {
            FlowKt.launchIn(flowOnEach2, getHoneyPotScope());
        }
        MutableSharedFlow event3 = HoneySharedDataKt.getEvent(honeySharedData, "CloseAllPanels");
        if (event3 != null && (flowOnEach = FlowKt.onEach(event3, new f3(this, null))) != null) {
            FlowKt.launchIn(flowOnEach, getHoneyPotScope());
        }
        FlowKt.launchIn(FlowKt.onEach(this.f13372n.getCounter(), new g3(this, null)), getHoneyPotScope());
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void refresh(int i6) {
        RunningTaskViewModel runningTaskViewModelD = d();
        if (i6 == 1) {
            Iterator it = ((Iterable) runningTaskViewModelD.B.getValue()).iterator();
            while (it.hasNext()) {
                IconItem iconItem = ((yc.g) it.next()).f26073n;
                gi.k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(runningTaskViewModelD), null, null, new jc.t1(runningTaskViewModelD, (AppItem) iconItem, null), 3, null);
            }
        } else {
            runningTaskViewModelD.getClass();
        }
        List<Honey> honeys = getHoneys();
        ArrayList arrayList = new ArrayList();
        for (Object obj : honeys) {
            if (obj instanceof HoneyPot) {
                arrayList.add(obj);
            }
        }
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            ((HoneyPot) it2.next()).refresh(i6);
        }
        g();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void updateData(HoneyData honeyData) {
        gi.k.m(honeyData, "honeyData");
        List<Object> data = honeyData.getData();
        if (data != null) {
            Object obj = data.get(0);
            gi.k.k(obj, "null cannot be cast to non-null type kotlin.Int");
            int iIntValue = ((Integer) obj).intValue();
            Object obj2 = data.get(1);
            gi.k.k(obj2, "null cannot be cast to non-null type kotlin.Int");
            int iIntValue2 = ((Integer) obj2).intValue();
            if (iIntValue < 1) {
                iIntValue = 1;
            }
            d().I = iIntValue2;
            d().J = iIntValue;
            h();
            f();
        }
        super.updateData(honeyData);
    }
}
