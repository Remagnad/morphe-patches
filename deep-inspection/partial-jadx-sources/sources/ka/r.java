package ka;

import android.graphics.Point;
import android.graphics.Rect;
import androidx.lifecycle.ViewModelKt;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.source.entity.A11yMovableItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.MoveItemFrom;
import com.honeyspace.ui.common.AnnounceResources;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator;
import com.honeyspace.ui.common.accessibility.CustomAction;
import com.honeyspace.ui.common.accessibility.HoneyExploreByTouchHelper;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayout;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends AccessibilityMoveOperator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IconView f16350e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AccessibilityUtils f16351h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ApplistCellLayout f16352i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final FastRecyclerView f16353j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ApplistViewModel f16354k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final AnnounceResources f16355l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(IconView iconView, AccessibilityUtils accessibilityUtils, ApplistCellLayout applistCellLayout, FastRecyclerView fastRecyclerView, ApplistViewModel applistViewModel) {
        super(iconView, accessibilityUtils, applistCellLayout);
        gi.k.m(iconView, "iconView");
        gi.k.m(accessibilityUtils, "accessibilityUtils");
        gi.k.m(applistCellLayout, "applistCellLayout");
        this.f16350e = iconView;
        this.f16351h = accessibilityUtils;
        this.f16352i = applistCellLayout;
        this.f16353j = fastRecyclerView;
        this.f16354k = applistViewModel;
        this.f16355l = new AnnounceResources(getContext());
    }

    public final Point a(int i6) {
        ApplistCellLayout applistCellLayout = this.f16352i;
        return new Point(i6 % applistCellLayout.getCellX(), i6 / applistCellLayout.getCellX());
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final void endMoveItem(CustomAction.EndReason endReason) {
        gi.k.m(endReason, "reason");
        this.f16351h.setMoveMode(false, MoveItemFrom.APPLIST);
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = this.f16353j.getAdapter();
        if (adapter != null) {
            adapter.updateItemAccessibility(0);
        }
        CellLayout.setEditGuideVisible$default(this.f16352i, 4, false, 2, null);
        super.endMoveItem(endReason);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final AccessibilityUtils getAccessibilityUtils() {
        return this.f16351h;
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final Rect getCellRect(int i6) {
        Point pointA = a(i6);
        ApplistCellLayout applistCellLayout = this.f16352i;
        int cellWidth = applistCellLayout.getCellWidth();
        int cellHeight = applistCellLayout.getCellHeight();
        int paddingLeft = applistCellLayout.getPaddingLeft();
        FastRecyclerView fastRecyclerView = this.f16353j;
        int paddingLeft2 = (pointA.x * cellWidth) + fastRecyclerView.getPaddingLeft() + paddingLeft;
        int topMarginForSyncOnGuide = (pointA.y * cellHeight) + fastRecyclerView.getTopMarginForSyncOnGuide() + applistCellLayout.getPaddingTop();
        return new Rect(paddingLeft2, topMarginForSyncOnGuide, cellWidth + paddingLeft2, cellHeight + topMarginForSyncOnGuide);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final int getCellSize() {
        ApplistCellLayout applistCellLayout = this.f16352i;
        return applistCellLayout.getCellY() * applistCellLayout.getCellX();
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final String getContentDescription(int i6) {
        Point pointA = a(i6);
        ha.e eVarE = this.f16354k.E(i6, this.f16352i.getPageIndex());
        IconItem iconItemC = eVarE != null ? eVarE.c() : null;
        AnnounceResources announceResources = this.f16355l;
        if (iconItemC == null || this.f16350e.cellCoordEquals(pointA) || !(iconItemC instanceof A11yMovableItem)) {
            return announceResources.getMoveToEmptyCell(pointA);
        }
        return iconItemC instanceof FolderItem ? announceResources.getAddToFolder(((A11yMovableItem) iconItemC).getA11yLabel()) : announceResources.getCreateFolder(((A11yMovableItem) iconItemC).getA11yLabel());
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final IconView getIconView() {
        return this.f16350e;
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final CoroutineScope getScope() {
        return ViewModelKt.getViewModelScope(this.f16354k);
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
    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final Object moveItem(int i6, Continuation continuation) {
        Point pointA = a(i6);
        ApplistCellLayout applistCellLayout = this.f16352i;
        int iJ = applistCellLayout.j(pointA);
        IconView iconView = this.f16350e;
        int itemId = iconView.getItemId();
        ApplistViewModel applistViewModel = this.f16354k;
        ha.e eVarA = applistViewModel.A(itemId);
        if (eVarA != null) {
            boolean z2 = iJ == applistCellLayout.getChildCount();
            AnnounceResources announceResources = this.f16355l;
            if (z2) {
                ha.e eVarE = applistViewModel.E(iJ - 1, applistCellLayout.getPageIndex());
                if (eVarE != null) {
                    ViewExtensionKt.removeFromParent(iconView);
                    applistViewModel.b0(iconView.getItemId(), eVarE.c().getId(), eVarA.d() == applistCellLayout.getPageIndex());
                    ha.e eVarA2 = applistViewModel.A(iconView.getItemId());
                    if (eVarA2 != null) {
                        applistCellLayout.addItem(iconView, eVarA2.e());
                    }
                }
                applistCellLayout.announceForAccessibility(announceResources.getItemMoved());
            } else {
                if (z2) {
                    throw new androidx.fragment.app.y();
                }
                ha.e eVarE2 = applistViewModel.E(iJ, applistCellLayout.getPageIndex());
                if (eVarE2 != null) {
                    if (eVarE2.c() instanceof FolderItem) {
                        applistViewModel.r(iconView.getItemId(), eVarE2.c().getId());
                        applistCellLayout.announceForAccessibility(announceResources.getMovedIntoFolder());
                    } else if (eVarE2.c() instanceof A11yMovableItem) {
                        applistViewModel.x(uh.a.P(eVarA.c(), eVarE2.c()));
                        applistCellLayout.announceForAccessibility(announceResources.getFolderCreated());
                    }
                }
            }
        }
        return mm.n.f17980a;
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final Object shouldMakeVirtualView(int i6, Continuation continuation) {
        int pageIndex = this.f16352i.getPageIndex();
        ApplistViewModel applistViewModel = this.f16354k;
        ha.e eVarE = applistViewModel.E(i6, pageIndex);
        ha.e eVarA = applistViewModel.A(this.f16350e.getItemId());
        if (eVarA == null || !(eVarA.c() instanceof FolderItem)) {
            return Boxing.boxBoolean(eVarE == null || (eVarE.c() instanceof A11yMovableItem));
        }
        return Boxing.boxBoolean(eVarE == null);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final void startMoveItem() {
        this.f16351h.setMoveMode(true, MoveItemFrom.APPLIST);
        FastRecyclerView fastRecyclerView = this.f16353j;
        setHost(fastRecyclerView);
        setHoneyExploreByTouchHelper(new HoneyExploreByTouchHelper(this));
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = fastRecyclerView.getAdapter();
        if (adapter != null) {
            adapter.updateItemAccessibility(4);
        }
        CellLayout.setEditGuideVisible$default(this.f16352i, 0, false, 2, null);
        super.startMoveItem();
    }
}
