package la;

import android.content.ClipData;
import android.graphics.PointF;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import cn.n;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.OpenFolderMode;
import com.honeyspace.sdk.quickoption.DragListener;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.Scrollable;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragShadowBuilderWrapper;
import com.honeyspace.ui.common.drag.DragTriggerType;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayout;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class h implements b, DragListener, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ApplistViewModel f16805e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f16806h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList f16807i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final QuickOptionUtil f16808j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneyPot f16809k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final VibratorUtil f16810l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f16811m;

    public h(ApplistViewModel applistViewModel, ArrayList arrayList, ArrayList arrayList2, QuickOptionUtil quickOptionUtil, HoneyPot honeyPot, VibratorUtil vibratorUtil) {
        gi.k.m(applistViewModel, "viewModel");
        gi.k.m(arrayList, "appItems");
        gi.k.m(arrayList2, "pageItems");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(honeyPot, "parentHoney");
        gi.k.m(vibratorUtil, "vibratorUtil");
        this.f16805e = applistViewModel;
        this.f16806h = arrayList;
        this.f16807i = arrayList2;
        this.f16808j = quickOptionUtil;
        this.f16809k = honeyPot;
        this.f16810l = vibratorUtil;
        this.f16811m = "AppScreenLongClickAction";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static boolean b(h hVar, BaseItem baseItem, View view, AppScreen.Select select, PointF pointF, int i6) {
        PointF downTouchRawPos;
        Iterator it;
        View view2;
        FrameLayout frameLayout;
        MultiSelectPanelBinding multiSelectPanelBinding;
        HoneyState honeyState = (i6 & 4) != 0 ? AppScreen.Normal.INSTANCE : select;
        PointF pointF2 = (i6 & 8) != 0 ? null : pointF;
        hVar.getClass();
        hVar.f16810l.performHapticFeedback(view, VibratorUtil.Companion.getVIBRATION_DRAG_AND_DROP());
        ClipData clipData = new ClipData("", new String[]{""}, new ClipData.Item(""));
        int i10 = 0;
        ArrayList arrayListC = uh.a.c(new DragItem(view, baseItem, null, null, 0, 28, null));
        ApplistViewModel applistViewModel = hVar.f16805e;
        MultiSelectMode multiSelectMode = (MultiSelectMode) applistViewModel.f0.getValue();
        boolean z2 = multiSelectMode != null && multiSelectMode.getVisibility();
        Honey honey = hVar.f16809k;
        if (z2) {
            int id2 = baseItem.getId();
            Honey parent = honey.getParent();
            MultiSelectPanel vm2 = (parent == null || (view2 = parent.getView()) == null || (frameLayout = (FrameLayout) view2.findViewById(R.id.multi_select_panel)) == null || (multiSelectPanelBinding = (MultiSelectPanelBinding) DataBindingUtil.getBinding(frameLayout)) == null) ? null : multiSelectPanelBinding.getVm();
            if (vm2 != null) {
                ArrayList<BaseItem> selectedItems = vm2.getSelectedItems();
                ArrayList arrayList = new ArrayList();
                for (Object obj : selectedItems) {
                    if (((BaseItem) obj).getId() != id2) {
                        arrayList.add(obj);
                    }
                }
                Iterator it2 = arrayList.iterator();
                while (it2.hasNext()) {
                    BaseItem baseItem2 = (BaseItem) it2.next();
                    ArrayList arrayList2 = hVar.f16807i;
                    ArrayList<ApplistCellLayout> arrayList3 = new ArrayList(n.u0(arrayList2, 10));
                    Iterator it3 = arrayList2.iterator();
                    while (it3.hasNext()) {
                        arrayList3.add(((ga.a) it3.next()).f12086e);
                    }
                    for (ApplistCellLayout applistCellLayout : arrayList3) {
                        gi.k.l(applistCellLayout, "cellLayout");
                        int childCount = applistCellLayout.getChildCount();
                        int i11 = i10;
                        while (i11 < childCount) {
                            View childAt = applistCellLayout.getChildAt(i11);
                            gi.k.l(childAt, "getChildAt(index)");
                            if (childAt instanceof SearchableView) {
                                it = it2;
                                if (((SearchableView) childAt).getItemId() == baseItem2.getId()) {
                                    arrayListC.add(new DragItem(childAt, baseItem2, null, null, 0, 28, null));
                                }
                            } else {
                                it = it2;
                            }
                            i11++;
                            it2 = it;
                            i10 = 0;
                        }
                    }
                }
            }
        }
        e eVar = new e(view, arrayListC);
        DragShadowBuilderWrapper dragShadowBuilderWrapper = DragShadowBuilderWrapper.INSTANCE;
        View.DragShadowBuilder dragShadowBuilderCreateDragShadowBuilder = dragShadowBuilderWrapper.createDragShadowBuilder(view, eVar, arrayListC, false);
        View.DragShadowBuilder dragShadowBuilderCreateDragShadowBuilder$default = DragShadowBuilderWrapper.createDragShadowBuilder$default(dragShadowBuilderWrapper, view, eVar, arrayListC, false, 8, null);
        DragAnimationOperator dragAnimationOperator = DragAnimationOperator.Companion.getDragAnimationOperator(view);
        PointF pointF3 = pointF2;
        DragType dragType = new DragType(honeyState, HoneyType.APPLIST, null, 0, null, 28, null);
        dragType.setDragTriggerType(DragTriggerType.HOLD);
        DragInfo dragInfo = new DragInfo(arrayListC, dragType, new androidx.compose.ui.platform.e(27, hVar), new f(0, dragAnimationOperator, hVar));
        if (applistViewModel.V()) {
            ClipDataHelper clipDataHelper = applistViewModel.clipDataHelper;
            if (clipDataHelper == null) {
                gi.k.Z("clipDataHelper");
                throw null;
            }
            clipDataHelper.setDragInfo(dragInfo);
        }
        if (dragAnimationOperator == null) {
            boolean zStartDragAndDrop = view.startDragAndDrop(clipData, dragShadowBuilderCreateDragShadowBuilder$default, dragInfo, 768);
            if (!zStartDragAndDrop) {
                return zStartDragAndDrop;
            }
            view.setVisibility(4);
            return zStartDragAndDrop;
        }
        if (!view.startDragAndDrop(clipData, dragShadowBuilderCreateDragShadowBuilder, dragInfo, 768)) {
            Scrollable scrollable = honey instanceof Scrollable ? (Scrollable) honey : null;
            if (scrollable != null) {
                scrollable.skipScroll();
            }
            return false;
        }
        if (pointF3 != null && (downTouchRawPos = dragAnimationOperator.getDownTouchRawPos()) != null) {
            downTouchRawPos.set(pointF3);
        }
        DragAnimationOperator.DefaultImpls.startDrag$default(dragAnimationOperator, arrayListC, 0.0f, new g(view, dragShadowBuilderCreateDragShadowBuilder$default, 0), 2, null);
        return true;
    }

    @Override // la.b
    public final boolean a(View view, ha.e eVar) {
        gi.k.m(view, "view");
        ApplistViewModel applistViewModel = this.f16805e;
        HoneyState honeyState = applistViewModel.f6695v0;
        AppScreen.Select select = AppScreen.Select.INSTANCE;
        if (gi.k.d(honeyState, select)) {
            b(this, eVar.c(), view, select, null, 8);
        } else if (!gi.k.d(applistViewModel.f6695v0, AppScreen.Drag.INSTANCE) && !(applistViewModel.f6695v0 instanceof OpenFolderMode)) {
            if (this.f16809k.getHoneyScreenManager().isOnStateTransition()) {
                LogTagBuildersKt.info(this, "skip long click item state is in transition");
            } else if (QuickOptionUtil.Companion.isShowQuickOption()) {
                LogTagBuildersKt.info(this, "skip long click item quickoption is showing");
            } else {
                IconItem iconItemC = eVar.c();
                if (view instanceof IconView) {
                    QuickOptionUtil.DefaultImpls.setDragListener$default(this.f16808j, this, iconItemC, view, 0, 8, null);
                    QuickOptionUtil.DefaultImpls.showForIcon$default(this.f16808j, eVar, view, this.f16809k, null, false, false, 56, null);
                }
            }
            return false;
        }
        return true;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16811m;
    }

    @Override // com.honeyspace.sdk.quickoption.DragListener
    public final void onChangeTargetScreen(View view) {
        gi.k.m(view, "view");
        DragAnimationOperator dragAnimationOperator = DragAnimationOperator.Companion.getDragAnimationOperator(view);
        if (dragAnimationOperator != null) {
            dragAnimationOperator.finish();
        }
    }

    @Override // com.honeyspace.sdk.quickoption.DragListener
    public final boolean startDrag(BaseItem baseItem, View view, int i6, PointF pointF) {
        gi.k.m(baseItem, "iconItem");
        gi.k.m(view, "view");
        return b(this, baseItem, view, null, pointF, 4);
    }
}
