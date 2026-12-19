package oj;

import android.content.Context;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.ViewModelKt;
import androidx.lifecycle.ViewModelLazy;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.x1;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import com.sec.android.app.launcher.R;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.jvm.internal.a0;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import r9.l;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends HoneyPot implements View.OnUnhandledKeyEventListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySharedData f19439e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f19440h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ViewModelLazy f19441i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public mj.a f19442j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public k f19443k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f19444l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f19445m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final hj.h f19446n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public g(Context context, HoneySharedData honeySharedData) {
        super(context, null, 2, null);
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "sharedData");
        this.f19439e = honeySharedData;
        this.f19440h = "AppsEdge.AvailableAppListPot";
        f fVar = new f(this);
        this.f19441i = new ViewModelLazy(a0.a(AvailableListViewModel.class), new l(this, 28), fVar, null, 8, null);
        this.f19446n = new hj.h(this, context);
    }

    public final AvailableListViewModel a() {
        return (AvailableListViewModel) this.f19441i.getValue();
    }

    public final void b(mj.a aVar) {
        FrameLayout frameLayout = aVar.f17895h;
        ViewGroup.LayoutParams layoutParams = frameLayout.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
        LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) layoutParams;
        int iC = a().c();
        layoutParams2.setMarginStart(iC);
        layoutParams2.setMarginEnd(iC);
        frameLayout.setLayoutParams(layoutParams2);
        RelativeLayout relativeLayout = aVar.f17894e;
        ViewGroup.LayoutParams layoutParams3 = relativeLayout.getLayoutParams();
        gi.k.k(layoutParams3, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
        LinearLayout.LayoutParams layoutParams4 = (LinearLayout.LayoutParams) layoutParams3;
        layoutParams4.setMarginStart(iC);
        layoutParams4.setMarginEnd(iC);
        relativeLayout.setLayoutParams(layoutParams4);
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
    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        Flow flowOnEach;
        Flow flowOnEach2;
        Flow flowOnEach3;
        ViewDataBinding viewDataBindingInflate = DataBindingUtil.inflate(LayoutInflater.from(getContext()), R.layout.available_app_list_layout, null, false);
        mj.a aVar = (mj.a) viewDataBindingInflate;
        k kVar = new k(getContext(), a());
        this.f19443k = kVar;
        FrameLayout frameLayout = aVar.f17895h;
        gi.k.l(frameLayout, "it.availableSubToolBar");
        kVar.a(this, frameLayout);
        k kVar2 = this.f19443k;
        if (kVar2 == null) {
            gi.k.Z("availableSubToolBar");
            throw null;
        }
        RelativeLayout relativeLayout = kVar2.f19457l;
        if (relativeLayout != null) {
            relativeLayout.addOnUnhandledKeyEventListener(this);
        }
        b(aVar);
        aVar.c(a());
        AvailableListViewModel availableListViewModelA = a();
        HoneySharedData honeySharedData = availableListViewModelA.f7789i;
        MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "DeleteFavorite");
        if (event != null && (flowOnEach3 = FlowKt.onEach(event, new pj.a(availableListViewModelA, null))) != null) {
            FlowKt.launchIn(flowOnEach3, ViewModelKt.getViewModelScope(availableListViewModelA));
        }
        MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "DeleteFavoriteInFolder");
        if (event2 != null && (flowOnEach2 = FlowKt.onEach(event2, new pj.b(availableListViewModelA, null))) != null) {
            FlowKt.launchIn(flowOnEach2, ViewModelKt.getViewModelScope(availableListViewModelA));
        }
        MutableSharedFlow event3 = HoneySharedDataKt.getEvent(honeySharedData, "DragAvailableAppEnd");
        if (event3 != null && (flowOnEach = FlowKt.onEach(event3, new pj.c(availableListViewModelA, null))) != null) {
            FlowKt.launchIn(flowOnEach, ViewModelKt.getViewModelScope(availableListViewModelA));
        }
        availableListViewModelA.g();
        if (((Number) availableListViewModelA.f7802v.getValue()).intValue() != 0) {
            availableListViewModelA.e();
        }
        RecyclerView recyclerView = aVar.f17896i;
        gi.k.l(recyclerView, "list");
        ni.d dVar = new ni.d(a().D, a().C, this, a().f7800t);
        FlowKt.launchIn(FlowKt.onEach(a().f7796p, new d(dVar, this, recyclerView, null)), getHoneyPotScope());
        dVar.f18227m = this.f19446n;
        recyclerView.setAdapter(dVar);
        AvailableListViewModel availableListViewModelA2 = a();
        Context context = availableListViewModelA2.f7787e;
        recyclerView.setLayoutManager(new GridLayoutManager(availableListViewModelA2.d()));
        recyclerView.setOnTouchListener(new androidx.picker.features.composable.widget.b(12, this));
        Context context2 = getContext();
        gi.k.m(context2, "context");
        recyclerView.seslSetGoToTopEnabled(true, !((context2.getResources().getConfiguration().uiMode & 48) == 32));
        recyclerView.setItemAnimator(new c(0));
        recyclerView.setMotionEventSplittingEnabled(false);
        aVar.setLifecycleOwner(this);
        gi.k.l(viewDataBindingInflate, "inflate<AvailableAppList…lableAppListPot\n        }");
        mj.a aVar2 = (mj.a) viewDataBindingInflate;
        this.f19442j = aVar2;
        View root = aVar2.getRoot();
        gi.k.l(root, "binding.root");
        return root;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19440h;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        Iterator it = ((Iterable) a().f7796p.getValue()).iterator();
        while (it.hasNext()) {
            ((AppsEdgeItem) it.next()).getItem().getSupplier().setValue(null);
        }
        super.onDestroy();
    }

    @Override // android.view.View.OnUnhandledKeyEventListener
    public final boolean onUnhandledKeyEvent(View view, KeyEvent keyEvent) {
        boolean z2 = false;
        if (keyEvent == null) {
            return false;
        }
        int action = keyEvent.getAction();
        boolean z3 = true;
        if (action == 0) {
            int keyCode = keyEvent.getKeyCode();
            if (keyCode != 34) {
                if (keyCode == 113 || keyCode == 114) {
                    this.f19445m = true;
                    z2 = true;
                }
            } else if (this.f19445m) {
                if (((Boolean) a().f7803x.getValue()).booleanValue()) {
                    a().f();
                } else {
                    k kVar = this.f19443k;
                    if (kVar == null) {
                        gi.k.Z("availableSubToolBar");
                        throw null;
                    }
                    kVar.b();
                }
            }
            z3 = z2;
        } else {
            if (action != 1) {
                return false;
            }
            int keyCode2 = keyEvent.getKeyCode();
            if (keyCode2 == 4) {
                return a().f();
            }
            if (keyCode2 != 113 && keyCode2 != 114) {
                return false;
            }
            this.f19445m = false;
        }
        return z3;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        super.onViewCreated();
        FlowKt.launchIn(FlowKt.onEach(a().f7803x, new e(this, null)), getHoneyPotScope());
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void updateData(HoneyData honeyData) {
        gi.k.m(honeyData, "honeyData");
        super.updateData(honeyData);
        List<Object> data = honeyData.getData();
        boolean z2 = false;
        if (gi.k.d(data != null ? data.get(0) : null, "config_changed")) {
            mj.a aVar = this.f19442j;
            if (aVar == null) {
                gi.k.Z("binding");
                throw null;
            }
            b(aVar);
            a().g();
            mj.a aVar2 = this.f19442j;
            if (aVar2 == null) {
                gi.k.Z("binding");
                throw null;
            }
            RecyclerView recyclerView = aVar2.f17896i;
            x1 layoutManager = recyclerView.getLayoutManager();
            gi.k.k(layoutManager, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager");
            ((GridLayoutManager) layoutManager).w1(a().d());
            k1 adapter = recyclerView.getAdapter();
            recyclerView.setAdapter(null);
            recyclerView.setAdapter(adapter);
        }
        Bundle bundleData = honeyData.getBundleData();
        if (bundleData != null && bundleData.getBoolean("KEY_IS_SEARCH_MODE", false)) {
            z2 = true;
        }
        if (z2) {
            AvailableListViewModel availableListViewModelA = a();
            availableListViewModelA.w.setValue(Boolean.TRUE);
            availableListViewModelA.e();
        }
    }
}
