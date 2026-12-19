package hc;

import android.graphics.Point;
import android.graphics.Rect;
import android.view.View;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.MoveItemFrom;
import com.honeyspace.ui.common.AnnounceResources;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator;
import com.honeyspace.ui.common.accessibility.CustomAction;
import com.honeyspace.ui.common.accessibility.HoneyExploreByTouchHelper;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends AccessibilityMoveOperator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IconView f13356e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AccessibilityUtils f13357h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HotseatCellLayout f13358i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HotseatViewModel f13359j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneySharedData f13360k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final AnnounceResources f13361l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(IconView iconView, AccessibilityUtils accessibilityUtils, HotseatCellLayout hotseatCellLayout, HotseatViewModel hotseatViewModel, HoneySharedData honeySharedData) {
        super(iconView, accessibilityUtils, hotseatCellLayout);
        gi.k.m(iconView, "iconView");
        gi.k.m(accessibilityUtils, "accessibilityUtils");
        gi.k.m(hotseatCellLayout, "hotseatCellLayout");
        this.f13356e = iconView;
        this.f13357h = accessibilityUtils;
        this.f13358i = hotseatCellLayout;
        this.f13359j = hotseatViewModel;
        this.f13360k = honeySharedData;
        this.f13361l = new AnnounceResources(getContext());
    }

    public final CustomAction.MoveType a(fc.i iVar, fc.i iVar2) {
        if (this.f13357h.getMoveFrom() == MoveItemFrom.WORKSPACE) {
            if (this.f13359j.P.size() == this.f13358i.getHotseatMaxCount()) {
                if ((iVar != null ? iVar.b() : null) instanceof FolderItem) {
                    return null;
                }
                if (!(iVar2.b() instanceof FolderItem)) {
                    return CustomAction.MoveType.MAKE_FOLDER;
                }
            }
            if (!((iVar != null ? iVar.b() : null) instanceof FolderItem) && (iVar2.b() instanceof FolderItem)) {
                return CustomAction.MoveType.MOVE_TO_FOLDER;
            }
        }
        return CustomAction.MoveType.MOVE_TO_POINT;
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final void endMoveItem(CustomAction.EndReason endReason) {
        Object next;
        gi.k.m(endReason, "reason");
        int i6 = f.f13266a[endReason.ordinal()];
        AccessibilityUtils accessibilityUtils = this.f13357h;
        HotseatCellLayout hotseatCellLayout = this.f13358i;
        if (i6 == 1) {
            sendMoveEvent(false);
        } else if (i6 == 2 && accessibilityUtils.getMoveFrom() == MoveItemFrom.HOTSEAT) {
            IconView iconView = this.f13356e;
            hotseatCellLayout.x(iconView);
            HotseatViewModel hotseatViewModel = this.f13359j;
            Iterator it = hotseatViewModel.P.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((fc.i) next).b().getId() == iconView.getItemId()));
            fc.i iVar = (fc.i) next;
            if (iVar != null) {
                hotseatViewModel.P.remove(iVar);
            }
            HotseatCellLayout.w(hotseatCellLayout, null, 3);
            hotseatViewModel.X();
        }
        accessibilityUtils.setMoveMode(false, MoveItemFrom.HOTSEAT);
        hotseatCellLayout.setImportantForAccessibility(2);
        Iterator it2 = k9.a.B(hotseatCellLayout).iterator();
        while (it2.hasNext()) {
            ((View) it2.next()).setImportantForAccessibility(1);
        }
        CellLayout.setEditGuideVisible$default(hotseatCellLayout, 4, false, 2, null);
        super.endMoveItem(endReason);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final AccessibilityUtils getAccessibilityUtils() {
        return this.f13357h;
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final Rect getCellRect(int i6) {
        HotseatCellLayout hotseatCellLayout = this.f13358i;
        int cellWidth = hotseatCellLayout.getCellWidth();
        int cellHeight = hotseatCellLayout.getCellHeight();
        int paddingLeft = (i6 * cellWidth) + hotseatCellLayout.getPaddingLeft() + ((int) hotseatCellLayout.getX());
        int paddingTop = hotseatCellLayout.getPaddingTop();
        Object parent = hotseatCellLayout.getParent();
        gi.k.k(parent, "null cannot be cast to non-null type android.view.View");
        int y2 = paddingTop + ((int) ((View) parent).getY());
        return new Rect(paddingLeft, y2, cellWidth + paddingLeft, cellHeight + y2);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final int getCellSize() {
        return this.f13358i.getCellX();
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final String getContentDescription(int i6) {
        Object obj;
        Object next;
        kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
        HotseatViewModel hotseatViewModel = this.f13359j;
        Iterator it = hotseatViewModel.P.iterator();
        do {
            obj = null;
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((fc.i) next).b().getId() == this.f13356e.getItemId()));
        zVar.f16619e = next;
        if (next == null && this.f13357h.getMoveFrom() == MoveItemFrom.WORKSPACE) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new g(zVar, this, null), 3, null);
        }
        for (Object obj2 : hotseatViewModel.P) {
            if (((fc.i) obj2).c() == i6) {
                obj = obj2;
                break;
            }
        }
        fc.i iVar = (fc.i) obj;
        Object obj3 = zVar.f16619e;
        if (obj3 == null || iVar == null) {
            return "";
        }
        CustomAction.MoveType moveTypeA = a((fc.i) obj3, iVar);
        int i10 = moveTypeA == null ? -1 : f.f13267b[moveTypeA.ordinal()];
        AnnounceResources announceResources = this.f13361l;
        if (i10 == 1) {
            return announceResources.getMoveToEmptyCell(new Point());
        }
        if (i10 != 2) {
            return i10 != 3 ? "" : announceResources.getCreateFolder(PopupAnchorInfo.DefaultImpls.getLabel(iVar));
        }
        return announceResources.getAddToFolder(PopupAnchorInfo.DefaultImpls.getLabel(iVar));
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final IconView getIconView() {
        return this.f13356e;
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final CoroutineScope getScope() {
        return ViewModelKt.getViewModelScope(this.f13359j);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final Point getTouchOffset() {
        HotseatCellLayout hotseatCellLayout = this.f13358i;
        int x2 = (int) hotseatCellLayout.getX();
        Object parent = hotseatCellLayout.getParent();
        gi.k.k(parent, "null cannot be cast to non-null type android.view.View");
        return new Point(x2, (int) ((View) parent).getY());
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0096  */
    /* JADX WARN: Code duplicated, block: B:37:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:38:0x00a5  */
    /* JADX WARN: Code duplicated, block: B:48:0x00ba  */
    /* JADX WARN: Code duplicated, block: B:49:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:52:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:54:0x00d0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:56:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:57:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:58:0x010e  */
    /* JADX WARN: Code duplicated, block: B:60:0x011a  */
    /* JADX WARN: Code duplicated, block: B:64:0x00a9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final Object moveItem(int i6, Continuation continuation) {
        h hVar;
        IconView iconView;
        Object next;
        fc.i iVar;
        Iterator it;
        Object next2;
        fc.i iVar2;
        CustomAction.MoveType moveTypeA;
        int i10;
        AnnounceResources announceResources;
        HotseatViewModel hotseatViewModel;
        HotseatCellLayout hotseatCellLayout;
        MoveItemFrom moveFrom;
        MoveItemFrom moveItemFrom;
        IconView iconView2;
        boolean z2;
        if (continuation instanceof h) {
            hVar = (h) continuation;
            int i11 = hVar.f13299k;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                hVar.f13299k = i11 - Integer.MIN_VALUE;
            } else {
                hVar = new h(this, continuation);
            }
        } else {
            hVar = new h(this, continuation);
        }
        Object objH = hVar.f13297i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = hVar.f13299k;
        if (i12 == 0) {
            uh.a.l0(objH);
            HotseatViewModel hotseatViewModel2 = this.f13359j;
            Iterator it2 = hotseatViewModel2.P.iterator();
            do {
                boolean zHasNext = it2.hasNext();
                iconView = this.f13356e;
                if (!zHasNext) {
                    next = null;
                    break;
                }
                next = it2.next();
            } while (!(((fc.i) next).b().getId() == iconView.getItemId()));
            iVar = (fc.i) next;
            if (iVar == null && this.f13357h.getMoveFrom() == MoveItemFrom.WORKSPACE) {
                int itemId = iconView.getItemId();
                hVar.f13295e = this;
                hVar.f13296h = i6;
                hVar.f13299k = 1;
                objH = hotseatViewModel2.H(itemId, hVar);
                if (objH == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            it = this.f13359j.P.iterator();
            do {
                if (it.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it.next();
                if (((fc.i) next2).c() == i6) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            } while (!z2);
            iVar2 = (fc.i) next2;
            mm.n nVar = mm.n.f17980a;
            if (iVar != null && iVar2 != null) {
                moveTypeA = this.a(iVar, iVar2);
                if (moveTypeA == null) {
                    i10 = -1;
                } else {
                    i10 = f.f13267b[moveTypeA.ordinal()];
                }
                announceResources = this.f13361l;
                hotseatViewModel = this.f13359j;
                hotseatCellLayout = this.f13358i;
                if (i10 != 1) {
                    moveFrom = this.f13357h.getMoveFrom();
                    moveItemFrom = MoveItemFrom.HOTSEAT;
                    iconView2 = this.f13356e;
                    if (moveFrom == moveItemFrom) {
                        hotseatCellLayout.removeView(iconView2);
                        hotseatViewModel.P.remove(iVar);
                    }
                    hotseatViewModel.P.add(iVar2.c(), iVar);
                    hotseatCellLayout.addItem(iconView2, iVar2.c());
                    hotseatCellLayout.announceForAccessibility(announceResources.getItemMoved());
                } else if (i10 != 2) {
                    hotseatViewModel.u(iVar2.b().getId(), uh.a.O(iVar.b()), true, false);
                    HotseatCellLayout.w(hotseatCellLayout, null, 3);
                    hotseatCellLayout.announceForAccessibility(announceResources.getMovedIntoFolder());
                } else if (i10 == 3) {
                    hotseatViewModel.x(uh.a.P(iVar.b(), iVar2.b()));
                    hotseatCellLayout.announceForAccessibility(announceResources.getFolderCreated());
                }
                hotseatViewModel.X();
            }
            return nVar;
        }
        if (i12 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        i6 = hVar.f13296h;
        this = hVar.f13295e;
        uh.a.l0(objH);
        iVar = (fc.i) objH;
        it = this.f13359j.P.iterator();
        do {
            if (it.hasNext()) {
                next2 = null;
                break;
            }
            next2 = it.next();
            if (((fc.i) next2).c() == i6) {
                z2 = true;
            } else {
                z2 = false;
            }
        } while (!z2);
        iVar2 = (fc.i) next2;
        mm.n nVar2 = mm.n.f17980a;
        if (iVar != null) {
            moveTypeA = this.a(iVar, iVar2);
            if (moveTypeA == null) {
                i10 = -1;
            } else {
                i10 = f.f13267b[moveTypeA.ordinal()];
            }
            announceResources = this.f13361l;
            hotseatViewModel = this.f13359j;
            hotseatCellLayout = this.f13358i;
            if (i10 != 1) {
                moveFrom = this.f13357h.getMoveFrom();
                moveItemFrom = MoveItemFrom.HOTSEAT;
                iconView2 = this.f13356e;
                if (moveFrom == moveItemFrom) {
                    hotseatCellLayout.removeView(iconView2);
                    hotseatViewModel.P.remove(iVar);
                }
                hotseatViewModel.P.add(iVar2.c(), iVar);
                hotseatCellLayout.addItem(iconView2, iVar2.c());
                hotseatCellLayout.announceForAccessibility(announceResources.getItemMoved());
            } else if (i10 != 2) {
                hotseatViewModel.u(iVar2.b().getId(), uh.a.O(iVar.b()), true, false);
                HotseatCellLayout.w(hotseatCellLayout, null, 3);
                hotseatCellLayout.announceForAccessibility(announceResources.getMovedIntoFolder());
            } else if (i10 == 3) {
                hotseatViewModel.x(uh.a.P(iVar.b(), iVar2.b()));
                hotseatCellLayout.announceForAccessibility(announceResources.getFolderCreated());
            }
            hotseatViewModel.X();
        }
        return nVar2;
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final void sendMoveEvent(boolean z2) {
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this.f13359j), null, null, new i(this, z2, null), 3, null);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final Object shouldMakeVirtualView(int i6, Continuation continuation) {
        j jVar;
        if (continuation instanceof j) {
            jVar = (j) continuation;
            int i10 = jVar.f13345j;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                jVar.f13345j = i10 - Integer.MIN_VALUE;
            } else {
                jVar = new j(this, continuation);
            }
        } else {
            jVar = new j(this, continuation);
        }
        Object objH = jVar.f13343h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = jVar.f13345j;
        if (i11 == 0) {
            uh.a.l0(objH);
            if (this.f13357h.getMoveFrom() == MoveItemFrom.WORKSPACE) {
                int itemId = this.f13356e.getItemId();
                jVar.f13342e = this;
                jVar.f13345j = 1;
                objH = this.f13359j.H(itemId, jVar);
                if (objH == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return Boxing.boxBoolean(true);
        }
        if (i11 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        this = jVar.f13342e;
        uh.a.l0(objH);
        fc.i iVar = (fc.i) objH;
        if (iVar != null) {
            int size = this.f13359j.P.size();
            HotseatCellLayout hotseatCellLayout = this.f13358i;
            if (size == hotseatCellLayout.getHotseatMaxCount() && (iVar.b() instanceof FolderItem)) {
                hotseatCellLayout.setImportantForAccessibility(2);
                return Boxing.boxBoolean(false);
            }
        }
        return Boxing.boxBoolean(true);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final void startMoveItem() {
        MoveItemFrom moveItemFrom = MoveItemFrom.HOTSEAT;
        AccessibilityUtils accessibilityUtils = this.f13357h;
        accessibilityUtils.setMoveMode(true, moveItemFrom);
        if (accessibilityUtils.getMoveFrom() == moveItemFrom) {
            sendMoveEvent(true);
        }
        HotseatCellLayout hotseatCellLayout = this.f13358i;
        setHost(hotseatCellLayout);
        setHoneyExploreByTouchHelper(new HoneyExploreByTouchHelper(this));
        CellLayout.setEditGuideVisible$default(hotseatCellLayout, 0, false, 2, null);
        hotseatCellLayout.setImportantForAccessibility(1);
        Iterator it = k9.a.B(hotseatCellLayout).iterator();
        while (it.hasNext()) {
            ((View) it.next()).setImportantForAccessibility(4);
        }
        y0.y0.j(hotseatCellLayout, getHoneyExploreByTouchHelper());
        hotseatCellLayout.setOnHoverListener(getHoneyExploreByTouchHelper());
        super.startMoveItem();
    }
}
