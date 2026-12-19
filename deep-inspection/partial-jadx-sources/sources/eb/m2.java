package eb;

import android.animation.AnimatorSet;
import android.content.ClipData;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.PointF;
import android.view.Display;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ObservableArrayList;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.BinderChecker;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.quickoption.DragListener;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.transition.CloseTarget;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragShadowBuilderWrapper;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchAction;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchInfo;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderCellLayout;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderViewModel;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class m2 extends FastRecyclerView.FastRecyclerViewAdapter implements DragListener {
    public final i2 A;
    public final j B;
    public UniversalSwitchAction C;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final hb.i0 f9458e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final FastRecyclerViewModel f9459h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyPot f9460i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final QuickOptionUtil f9461j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneySharedData f9462k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Context f9463l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final View f9464m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final VibratorUtil f9465n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f9466o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList f9467p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ArrayList f9468q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ArrayList f9469r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final r2 f9470s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public AnimatorSet f9471t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public AnimatorSet f9472u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f9473v;
    public final HoneyGeneratedComponentManager w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final HoneySpaceComponentEntryPoint f9474x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final mm.j f9475y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final mm.j f9476z;

    public m2(hb.i0 i0Var, FastRecyclerViewModel fastRecyclerViewModel, HoneyPot honeyPot, QuickOptionUtil quickOptionUtil, ShortcutDataSource shortcutDataSource, HoneySystemSource honeySystemSource, HoneySharedData honeySharedData, Context context, View view, VibratorUtil vibratorUtil) {
        gi.k.m(i0Var, "viewModel");
        gi.k.m(honeyPot, "parentHoney");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(context, "context");
        this.f9458e = i0Var;
        this.f9459h = fastRecyclerViewModel;
        this.f9460i = honeyPot;
        this.f9461j = quickOptionUtil;
        this.f9462k = honeySharedData;
        this.f9463l = context;
        this.f9464m = view;
        this.f9465n = vibratorUtil;
        this.f9466o = "OpenFolderFRViewAdapter";
        this.f9467p = new ArrayList();
        this.f9468q = new ArrayList();
        this.f9469r = new ArrayList();
        this.f9473v = i0Var.E * i0Var.F;
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeySpaceComponent = ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
        this.w = honeySpaceComponent;
        Display display = context.getDisplay();
        int i6 = 0;
        Object obj = EntryPoints.get(honeySpaceComponent.generatedComponent(display != null ? display.getDisplayId() : 0), HoneySpaceComponentEntryPoint.class);
        gi.k.l(obj, "get(\n        generatedCo…ryPoint::class.java\n    )");
        this.f9474x = (HoneySpaceComponentEntryPoint) obj;
        int i10 = 2;
        this.f9475y = gi.k.G(new f2(this, i10));
        this.f9476z = gi.k.G(new f2(this, i6));
        i2 i2Var = new i2(this);
        this.A = i2Var;
        j jVar = new j(this, 1);
        this.B = jVar;
        g2 g2Var = new g2(this);
        this.C = new l2(this);
        t();
        i0Var.R.addOnListChangedCallback(i2Var);
        i0Var.Y.add(jVar);
        i0Var.S = g2Var;
        this.f9470s = new r2(context, i0Var, honeyPot, shortcutDataSource, honeySystemSource, new z4.a(i10, this), new a2(this), view, i0Var instanceof FolderViewModel ? new c2(this) : null);
    }

    public static final void a(m2 m2Var, View view, IconItem iconItem, PopupAnchorInfo popupAnchorInfo, m2 m2Var2) {
        m2Var.getClass();
        if (view instanceof IconView) {
            gi.k.k(popupAnchorInfo, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.domain.model.OpenFolderItem");
            m2Var.f9461j.setDragListener(m2Var2, iconItem, view, ((cb.n) popupAnchorInfo).e());
            QuickOptionUtil.DefaultImpls.showForIcon$default(m2Var.f9461j, popupAnchorInfo, view, m2Var.f9460i, null, false, true, 24, null);
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void addPage(androidx.recyclerview.widget.t2 t2Var, int i6) {
        e2 e2Var = (e2) t2Var;
        gi.k.m(e2Var, "holder");
        LogTagBuildersKt.info(this, "addPage " + i6 + " " + this.f9458e.d0());
        this.f9467p.add(i6, e2Var.f9355e);
        this.f9469r.add(i6, e2Var);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void addRemainHolderItems(androidx.recyclerview.widget.t2 t2Var, int i6) {
        e2 e2Var = (e2) t2Var;
        gi.k.m(e2Var, "holder");
        OpenFolderCellLayout openFolderCellLayout = e2Var.f9355e.f3692e;
        gi.k.l(openFolderCellLayout, "holder.binding.openFolderCellLayout");
        d(openFolderCellLayout, i6);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void bindEmptyViewHolder(androidx.recyclerview.widget.t2 t2Var, int i6) {
        e2 e2Var = (e2) t2Var;
        gi.k.m(e2Var, "holder");
        OpenFolderCellLayout openFolderCellLayout = e2Var.f9355e.f3692e;
        gi.k.l(openFolderCellLayout, "this");
        hb.i0 i0Var = this.f9458e;
        openFolderCellLayout.setGridSize(i0Var.E, i0Var.F);
        openFolderCellLayout.requestLayout();
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void bindViewHolder(androidx.recyclerview.widget.t2 t2Var, int i6, boolean z2) {
        e2 e2Var = (e2) t2Var;
        gi.k.m(e2Var, "holder");
        Integer numValueOf = Integer.valueOf(i6);
        bb.i iVar = e2Var.f9355e;
        ((bb.j) iVar).f3695j = numValueOf;
        OpenFolderCellLayout openFolderCellLayout = iVar.f3692e;
        gi.k.l(openFolderCellLayout, "this");
        hb.i0 i0Var = this.f9458e;
        openFolderCellLayout.setGridSize(i0Var.E, i0Var.F);
        if (z2) {
            d(openFolderCellLayout, i6);
        }
        openFolderCellLayout.requestLayout();
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final androidx.recyclerview.widget.t2 createViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
        int i10 = bb.i.f3691k;
        bb.i iVar = (bb.i) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.open_folder_cell_layout, viewGroup, false, DataBindingUtil.getDefaultComponent());
        bb.j jVar = (bb.j) iVar;
        jVar.f3693h = this.f9458e;
        jVar.f3694i = this.f9459h;
        return new e2(iVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void d(CellLayout cellLayout, int i6) {
        int i10;
        View viewD;
        ArrayList arrayList = this.f9468q;
        ArrayList<cb.n> arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            i10 = this.f9473v;
            if (!zHasNext) {
                break;
            }
            Object next = it.next();
            if (((cb.n) next).e() / i10 == i6) {
                arrayList2.add(next);
            }
        }
        for (cb.n nVar : arrayList2) {
            r2 r2Var = this.f9470s;
            if (r2Var == null) {
                gi.k.Z("iconInflater");
                throw null;
            }
            gi.k.m(nVar, "appItem");
            if (nVar instanceof cb.k) {
                viewD = r2Var.c((cb.k) nVar);
            } else if (nVar instanceof cb.j) {
                viewD = r2Var.b((cb.j) nVar);
            } else {
                viewD = nVar instanceof cb.l ? r2Var.d((cb.l) nVar) : r2Var.a(nVar);
            }
            cellLayout.addItem(viewD, nVar.e() % i10);
            if (!this.f9458e.r0() && (viewD instanceof UniversalSwitchOperable)) {
                s((UniversalSwitchOperable) viewD, nVar);
            }
        }
    }

    public final void f(int i6, int i10, View view, float f10, float f11, boolean z2) {
        ArrayList arrayList = this.f9467p;
        if (uh.a.F(arrayList) < i6) {
            notifyAddEmptyViewHolder(i6);
        }
        OpenFolderCellLayout openFolderCellLayout = ((bb.i) arrayList.get(i6)).f3692e;
        int i11 = i10 % this.f9473v;
        gi.k.l(openFolderCellLayout, "clearMarkAndAddItem$lambda$36");
        TextView textView = view instanceof TextView ? (TextView) view : null;
        LogTagBuildersKt.info(openFolderCellLayout, "clearMarkAndAddItem " + ((Object) (textView != null ? textView.getText() : null)) + " " + i11);
        openFolderCellLayout.getOccupied().markCells(i11 % openFolderCellLayout.getCellX(), i11 / openFolderCellLayout.getCellX(), 1, 1, false);
        if (z2) {
            openFolderCellLayout.addViewToCellWithAnimation(view, f10, f11, i11);
        } else {
            openFolderCellLayout.addItem(view, i11);
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final CloseTarget.Value findCloseTarget(ModelItemSupplier modelItemSupplier, an.c cVar) {
        gi.k.m(modelItemSupplier, "targetItem");
        gi.k.m(cVar, "pageList");
        ComponentName componentName = modelItemSupplier instanceof cb.j ? ((cb.j) modelItemSupplier).f4430e.getComponent().getComponentName() : null;
        View view = ((e2) this.f9469r.get(cVar.f533e)).itemView;
        gi.k.k(view, "null cannot be cast to non-null type android.view.ViewGroup");
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        View view2 = null;
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = viewGroup.getChildAt(i6);
            gi.k.l(childAt, "getChildAt(index)");
            IconView iconView = (IconView) childAt;
            if (iconView.getItemId() == modelItemSupplier.getItem().getId()) {
                LogTagBuildersKt.info(this, "findCloseTarget : " + iconView.getItemId() + ", " + componentName);
                view2 = childAt;
            }
        }
        if (view2 != null) {
            return new CloseTarget.Value(view2, componentName, modelItemSupplier instanceof cb.m);
        }
        return null;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final View findViewById(int i6, int i10) {
        View view = ((e2) this.f9469r.get(i10)).itemView;
        gi.k.k(view, "null cannot be cast to non-null type android.view.ViewGroup");
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        View view2 = null;
        for (int i11 = 0; i11 < childCount; i11++) {
            View childAt = viewGroup.getChildAt(i11);
            gi.k.l(childAt, "getChildAt(index)");
            if (((IconView) childAt).getItemId() == i6) {
                view2 = childAt;
            }
        }
        return view2;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final int getItemCount() {
        return Integer.max(((this.f9468q.size() - 1) / this.f9473v) + 1, 0);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f9466o;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final UniversalSwitchAction getUniversalSwitchAction() {
        return this.C;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final androidx.recyclerview.widget.t2 getViewHolder(int i6) {
        ArrayList arrayList = this.f9469r;
        if (i6 >= arrayList.size()) {
            return null;
        }
        return (e2) arrayList.get(i6);
    }

    public final Honey h(View view) {
        Object obj;
        Object next;
        Honey honey;
        Iterator<T> it = this.f9460i.getHoneys().iterator();
        do {
            obj = null;
            if (it.hasNext()) {
                next = it.next();
                honey = (Honey) next;
                if (!(honey instanceof Honey)) {
                    honey = null;
                }
            }
            return (Honey) obj;
        } while (!gi.k.d(honey != null ? honey.getView() : null, view));
        obj = next;
        return (Honey) obj;
    }

    public final IconView n(cb.n nVar) {
        int iE = nVar.e();
        int i6 = this.f9473v;
        View childWithRank = ((bb.i) this.f9467p.get(iE / i6)).f3692e.getChildWithRank(nVar.e() % i6);
        if (childWithRank instanceof IconView) {
            return (IconView) childWithRank;
        }
        return null;
    }

    @Override // com.honeyspace.sdk.quickoption.DragListener
    public final void onChangeTargetScreen(View view) {
        DragListener.DefaultImpls.onChangeTargetScreen(this, view);
    }

    public final void q(IconView iconView, int i6, int i10, int i11) {
        ((bb.i) this.f9467p.get(i6)).f3692e.removeView(iconView);
        f(i10, i11, iconView, 0.0f, 0.0f, false);
        iconView.setVisibility(0);
    }

    public final void r() {
        hb.i0 i0Var;
        Object next;
        HoneyData data;
        ArrayList<cb.n> arrayList = new ArrayList();
        Iterator it = this.f9468q.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            boolean z2 = true;
            i0Var = this.f9458e;
            if (!zHasNext) {
                break;
            }
            Object next2 = it.next();
            cb.n nVar = (cb.n) next2;
            ObservableArrayList observableArrayList = i0Var.f13073k;
            if (!(observableArrayList instanceof Collection) || !observableArrayList.isEmpty()) {
                Iterator<T> it2 = observableArrayList.iterator();
                do {
                    if (!it2.hasNext()) {
                        z2 = false;
                        break;
                    }
                } while (!(nVar.d().getId() == ((cb.n) it2.next()).d().getId()));
            } else {
                z2 = false;
                break;
            }
            if (!z2) {
                arrayList.add(next2);
            }
        }
        boolean z3 = false;
        for (cb.n nVar2 : arrayList) {
            LogTagBuildersKt.info(this, "removeItem " + nVar2.d() + BinderChecker.LINE_PREFIX + i0Var.d0());
            int id2 = nVar2.d().getId();
            HoneyPot honeyPot = this.f9460i;
            Iterator<T> it3 = honeyPot.getHoneys().iterator();
            do {
                if (!it3.hasNext()) {
                    next = null;
                    break;
                } else {
                    next = it3.next();
                    data = ((Honey) next).getData();
                }
            } while (!(data != null && id2 == data.getId()));
            Honey honey = (Honey) next;
            if (honey != null) {
                ViewExtensionKt.removeFromParent(honey.getView());
                HoneyPot.removeHoney$default(honeyPot, honey, false, 2, null);
            }
            z3 = true;
        }
        if (z3) {
            List listW0 = nm.m.W0(i0Var.f13073k);
            LogTagBuildersKt.info(this, "removeEmptyPages " + listW0.size() + BinderChecker.LINE_PREFIX + i0Var.d0());
            if (listW0.size() < 2) {
                return;
            }
            int size = (listW0.size() - 1) / this.f9473v;
            for (int size2 = this.f9467p.size() - 1; -1 < size2; size2--) {
                if (size2 > size) {
                    LogTagBuildersKt.info(this, "notifyRemoveViewHolder index: " + size2 + BinderChecker.LINE_PREFIX + i0Var.d0());
                    notifyRemoveViewHolder(size2);
                }
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void release() {
        hb.i0 i0Var = this.f9458e;
        i0Var.R.removeOnListChangedCallback(this.A);
        j jVar = this.B;
        gi.k.m(jVar, "observer");
        i0Var.Y.remove(jVar);
        i0Var.S = null;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void removePage(int i6) {
        LogTagBuildersKt.info(this, "removePage " + i6 + " " + this.f9458e.d0());
        this.f9469r.remove(i6);
        this.f9467p.remove(i6);
    }

    public final void s(UniversalSwitchOperable universalSwitchOperable, cb.n nVar) {
        String str;
        boolean z2 = !this.f9458e.P0();
        boolean zIsHomeOnlySpace = this.f9460i.getHoneySpaceInfo().isHomeOnlySpace();
        if (z2) {
            str = "App";
        } else {
            str = zIsHomeOnlySpace ? UniversalSwitchEvent.TYPE_SHORTCUT_HOME_ONLY : "Shortcut";
        }
        universalSwitchOperable.setUniversalSwitchInfo(new UniversalSwitchInfo(nVar, nVar instanceof cb.j ? ((cb.j) nVar).f4430e.getComponent().getComponentName() : null, str, new f2(this, 3), this.C, this.f9460i));
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void setUniversalSwitchAction(UniversalSwitchAction universalSwitchAction) {
        gi.k.m(universalSwitchAction, "<set-?>");
        this.C = universalSwitchAction;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.sdk.quickoption.DragListener
    public final boolean startDrag(BaseItem baseItem, View view, int i6, PointF pointF) {
        MultiSelectPanelBinding multiSelectPanelBinding;
        gi.k.m(baseItem, "iconItem");
        gi.k.m(view, "view");
        hb.i0 i0Var = this.f9458e;
        LogTagBuildersKt.info(this, "startDrag item: " + baseItem + "  position: " + i6 + " " + i0Var.d0());
        this.f9465n.performHapticFeedback(view, VibratorUtil.Companion.getVIBRATION_DRAG_AND_DROP());
        ClipData clipDataI = i0Var.I(baseItem, view);
        int i10 = 0;
        ArrayList<DragItem> arrayListC = uh.a.c(new DragItem(view, baseItem, null, null, i6 / this.f9473v, 12, null));
        MutableLiveData mutableLiveData = i0Var.f13065e0;
        MultiSelectMode multiSelectMode = (MultiSelectMode) mutableLiveData.getValue();
        i0Var.f13082o0 = multiSelectMode != null && multiSelectMode.getVisibility();
        MultiSelectMode multiSelectMode2 = (MultiSelectMode) mutableLiveData.getValue();
        boolean z2 = multiSelectMode2 != null && multiSelectMode2.getVisibility();
        HoneyPot honeyPot = this.f9460i;
        if (z2) {
            int id2 = baseItem.getId();
            FrameLayout frameLayout = (FrameLayout) honeyPot.getRoot().getView().findViewById(R.id.multi_select_panel);
            MultiSelectPanel vm2 = (frameLayout == null || (multiSelectPanelBinding = (MultiSelectPanelBinding) DataBindingUtil.getBinding(frameLayout)) == null) ? null : multiSelectPanelBinding.getVm();
            if (vm2 != null) {
                ArrayList<BaseItem> selectedItems = vm2.getSelectedItems();
                ArrayList<BaseItem> arrayList = new ArrayList();
                for (Object obj : selectedItems) {
                    if (((BaseItem) obj).getId() != id2) {
                        arrayList.add(obj);
                    }
                }
                for (BaseItem baseItem2 : arrayList) {
                    ArrayList arrayList2 = this.f9467p;
                    ArrayList<OpenFolderCellLayout> arrayList3 = new ArrayList(cn.n.u0(arrayList2, 10));
                    Iterator it = arrayList2.iterator();
                    while (it.hasNext()) {
                        arrayList3.add(((bb.i) it.next()).f3692e);
                    }
                    for (OpenFolderCellLayout openFolderCellLayout : arrayList3) {
                        gi.k.l(openFolderCellLayout, "cellLayout");
                        int childCount = openFolderCellLayout.getChildCount();
                        for (int i11 = 0; i11 < childCount; i11++) {
                            View childAt = openFolderCellLayout.getChildAt(i11);
                            gi.k.l(childAt, "getChildAt(index)");
                            if ((childAt instanceof SearchableView) && ((SearchableView) childAt).getItemId() == baseItem2.getId()) {
                                arrayListC.add(new DragItem(childAt, baseItem2, null, null, 0, 28, null));
                            }
                        }
                    }
                }
            }
        }
        h2 h2Var = new h2(view, arrayListC);
        DragShadowBuilderWrapper dragShadowBuilderWrapper = DragShadowBuilderWrapper.INSTANCE;
        View.DragShadowBuilder dragShadowBuilderCreateDragShadowBuilder = dragShadowBuilderWrapper.createDragShadowBuilder(view, h2Var, arrayListC, false);
        View.DragShadowBuilder dragShadowBuilderCreateDragShadowBuilder$default = DragShadowBuilderWrapper.createDragShadowBuilder$default(dragShadowBuilderWrapper, view, h2Var, arrayListC, false, 8, null);
        HoneyState honeyState = gi.k.d(i0Var.O, AppScreen.Normal.INSTANCE) ? AppScreen.OpenFolder.INSTANCE : HomeScreen.OpenFolder.INSTANCE;
        HoneyType honeyType = HoneyType.FOLDER;
        DragInfo dragInfo = new DragInfo(arrayListC, new DragType(honeyState, honeyType, null, i0Var.f13069i, null, 20, null), new j2(this, i10), new n8.b(2, this));
        MutableStateFlow state = HoneySharedDataKt.getState(this.f9462k, "IsNewDex");
        if (state != null && ((Boolean) state.getValue()).booleanValue()) {
            i0Var.J().setDragInfo(dragInfo);
        }
        DragAnimationOperator dragAnimationOperator = DragAnimationOperator.Companion.getDragAnimationOperator(view);
        if (dragAnimationOperator != null) {
            DragType dragType = new DragType(honeyState, honeyType, null, i0Var.f13069i, null, 20, null);
            int i12 = 1;
            DragInfo dragInfo2 = new DragInfo(arrayListC, dragType, new j2(this, i12), new la.f(i12, dragAnimationOperator, this));
            if (!view.startDragAndDrop(clipDataI, dragShadowBuilderCreateDragShadowBuilder, dragInfo2, 768)) {
                return false;
            }
            i0Var.X = dragInfo2;
            View view2 = this.f9464m;
            dragAnimationOperator.startDrag(arrayListC, view2 != null ? view2.getElevation() : 0.0f, new k2(view, dragShadowBuilderCreateDragShadowBuilder$default, arrayListC, this, dragAnimationOperator, 0));
            return true;
        }
        boolean zStartDragAndDrop = view.startDragAndDrop(clipDataI, dragShadowBuilderCreateDragShadowBuilder$default, dragInfo, 768);
        if (zStartDragAndDrop) {
            i0Var.X = dragInfo;
            view.setVisibility(4);
            ArrayList arrayList4 = new ArrayList();
            Iterator<T> it2 = arrayListC.iterator();
            while (it2.hasNext()) {
                View view3 = ((DragItem) it2.next()).getView();
                if (view3 != null) {
                    arrayList4.add(view3);
                }
            }
            Iterator it3 = arrayList4.iterator();
            while (it3.hasNext()) {
                Honey honeyH = h((View) it3.next());
                if (honeyH != null) {
                    honeyPot.removeHoney(honeyH, true);
                }
            }
        }
        return zStartDragAndDrop;
    }

    public final void t() {
        r();
        ArrayList arrayList = this.f9468q;
        arrayList.clear();
        hb.i0 i0Var = this.f9458e;
        List<cb.n> listI0 = i0Var.i0(i0Var.f13071j);
        ArrayList<cb.n> arrayList2 = new ArrayList();
        for (cb.n nVar : listI0) {
            cb.n nVarL = i0Var.l(nVar.e(), nVar.d(), nVar.g(), false);
            if (nVarL != null) {
                arrayList2.add(nVarL);
            }
        }
        for (cb.n nVar2 : arrayList2) {
            arrayList.add(nVar2);
            LogTagBuildersKt.info(this, "updateAppItems " + nVar2);
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void updateItemAccessibility(int i6) {
        ArrayList arrayList = this.f9469r;
        ArrayList<OpenFolderCellLayout> arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((e2) it.next()).f9355e.f3692e);
        }
        for (OpenFolderCellLayout openFolderCellLayout : arrayList2) {
            gi.k.l(openFolderCellLayout, "cellLayout");
            int childCount = openFolderCellLayout.getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = openFolderCellLayout.getChildAt(i10);
                gi.k.l(childAt, "getChildAt(index)");
                childAt.setImportantForAccessibility(i6);
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void updateItemForKeyboard(int i6) {
        ArrayList arrayList = this.f9469r;
        ArrayList<OpenFolderCellLayout> arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((e2) it.next()).f9355e.f3692e);
        }
        for (OpenFolderCellLayout openFolderCellLayout : arrayList2) {
            gi.k.l(openFolderCellLayout, "cellLayout");
            int childCount = openFolderCellLayout.getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = openFolderCellLayout.getChildAt(i10);
                gi.k.l(childAt, "getChildAt(index)");
                childAt.setFocusable(i6);
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void updatePageAccessibility(int i6) {
        ArrayList arrayList = this.f9469r;
        ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((e2) it.next()).f9355e.getRoot().setImportantForAccessibility(i6);
            arrayList2.add(mm.n.f17980a);
        }
    }
}
