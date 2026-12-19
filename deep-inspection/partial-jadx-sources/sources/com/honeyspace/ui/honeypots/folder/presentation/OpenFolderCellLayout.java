package com.honeyspace.ui.honeypots.folder.presentation;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.v4.media.e;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.ImageView;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ObservableArrayList;
import androidx.dynamicanimation.animation.p;
import androidx.dynamicanimation.animation.q;
import androidx.dynamicanimation.animation.r;
import androidx.lifecycle.ViewModelKt;
import bb.i;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.LongLongClickOperator;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.accessibility.DragAnnouncer;
import com.honeyspace.ui.common.c;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragOutlineProvider;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.drag.DropTarget;
import com.honeyspace.ui.common.drag.OtherType;
import com.honeyspace.ui.common.drag.OutlineStyleProvider;
import com.honeyspace.ui.common.iconview.IconView;
import eb.o1;
import eb.p1;
import eb.v1;
import eb.w1;
import eb.x0;
import f9.y1;
import gi.k;
import hb.d;
import hb.i0;
import hb.v;
import hb.w;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import mm.n;
import r9.b;
import ra.h0;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class OpenFolderCellLayout extends CellLayout implements View.OnDragListener {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final /* synthetic */ int f6785p = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6786e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Job f6787h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f6788i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final w1 f6789j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public i f6790k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final LongLongClickOperator f6791l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public DragAnimationOperator f6792m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public a f6793n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public DragAnnouncer f6794o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public OpenFolderCellLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6786e = "OpenFolderCellLayout";
        this.f6788i = -1;
        this.f6789j = new w1(context);
        LongLongClickOperator longLongClickOperator = new LongLongClickOperator(ViewExtensionKt.getViewScope(this));
        longLongClickOperator.setLongLongClickListener(new b(14, this));
        this.f6791l = longLongClickOperator;
        this.f6793n = y1.f10798t;
        setOnDragListener(this);
    }

    private final int getMaxItemCountPerPage() {
        return getCellY() * getCellX();
    }

    /* JADX WARN: Code duplicated, block: B:176:0x0424  */
    /* JADX WARN: Code duplicated, block: B:178:0x042b  */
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
    public final n c(DragInfo dragInfo, int i6, float f10, float f11, boolean z2) {
        i0 i0Var;
        int iIntValue;
        Object next;
        Iterator it;
        Object next2;
        Object next3;
        int iE;
        int iconSize;
        Object next4;
        i0 i0Var2;
        int i10;
        boolean z3;
        OpenFolderCellLayout openFolderCellLayout = this;
        int i11 = i6;
        i iVar = openFolderCellLayout.f6790k;
        if (iVar == null || (i0Var = iVar.f3693h) == null) {
            return null;
        }
        int maxItemCountPerPage = getMaxItemCountPerPage();
        Integer num = iVar.f3695j;
        boolean z9 = true;
        ObservableArrayList observableArrayList = i0Var.f13071j;
        if (num != null) {
            iIntValue = num.intValue() * maxItemCountPerPage;
            maxItemCountPerPage *= num.intValue() + 1;
            if (num.intValue() > 0 && getChildCount() == 0 && iIntValue == i11) {
                List<DragItem> dragItems = dragInfo.getDragItems();
                ArrayList arrayList = new ArrayList(cn.n.u0(dragItems, 10));
                Iterator<T> it2 = dragItems.iterator();
                while (it2.hasNext()) {
                    arrayList.add(((DragItem) it2.next()).getItem());
                }
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : observableArrayList) {
                    cb.n nVar = (cb.n) obj;
                    if (arrayList.isEmpty()) {
                        z3 = false;
                        break;
                    }
                    Iterator it3 = arrayList.iterator();
                    while (true) {
                        if (!it3.hasNext()) {
                            z3 = false;
                            break;
                        }
                        if (nVar.d().getId() == ((BaseItem) it3.next()).getId()) {
                            z3 = true;
                            break;
                        }
                    }
                    if (!z3) {
                        arrayList2.add(obj);
                    }
                }
                if (arrayList2.isEmpty()) {
                    i10 = -1;
                } else {
                    Iterator it4 = arrayList2.iterator();
                    if (!it4.hasNext()) {
                        throw new NoSuchElementException();
                    }
                    int iE2 = ((cb.n) it4.next()).e();
                    while (it4.hasNext()) {
                        int iE3 = ((cb.n) it4.next()).e();
                        if (iE2 < iE3) {
                            iE2 = iE3;
                        }
                    }
                    i10 = iE2;
                }
                int i12 = i10 + 1;
                if (i12 != i11) {
                    i11 = i12;
                }
            }
        } else {
            iIntValue = 0;
        }
        DragType fromType = dragInfo.getFromType();
        if (!fromType.from(OtherType.QUICK_OPTION) && !fromType.from(HoneyType.WIDGETLIST) && !fromType.from(OtherType.ADD_ITEM) && !fromType.from(HoneyType.RUNNINGTASKS)) {
            i iVar2 = openFolderCellLayout.f6790k;
            if (!((iVar2 == null || (i0Var2 = iVar2.f3693h) == null || !i0Var2.P0()) ? false : true) || (!fromType.from(HoneyType.APPLIST) && !fromType.from(AppScreen.OpenFolder.INSTANCE))) {
                z9 = false;
            }
        }
        Iterator it5 = dragInfo.getDragItems().iterator();
        while (it5.hasNext()) {
            DragItem dragItem = (DragItem) it5.next();
            BaseItem item = dragItem.getItem();
            k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
            IconItem iconItem = (IconItem) item;
            if (!i0Var.F()) {
                Iterator it6 = i0Var.i0(observableArrayList).iterator();
                do {
                    if (!it6.hasNext()) {
                        next4 = null;
                        break;
                    }
                    next4 = it6.next();
                } while (!(((cb.n) next4).d().getId() == iconItem.getId()));
                cb.n nVar2 = (cb.n) next4;
                if (nVar2 != null) {
                    i0Var.X0(nVar2);
                }
                it = it5;
            } else if (i0Var.J0(iconItem)) {
                Iterator<T> it7 = observableArrayList.iterator();
                while (true) {
                    if (!it7.hasNext()) {
                        it = it5;
                        next2 = null;
                        break;
                    }
                    next2 = it7.next();
                    it = it5;
                    if (((cb.n) next2).d().getId() == iconItem.getId()) {
                        break;
                    }
                    it5 = it;
                }
                cb.n nVar3 = (cb.n) next2;
                if (nVar3 != null) {
                    if (nVar3.e() != i11) {
                        LogTagBuildersKt.info(i0Var, "addDropItem to " + i11 + " item: " + nVar3 + " " + z9 + " " + i0Var.d0());
                        nVar3.i(i11);
                        i0Var.R().b(nVar3, i0Var.f13069i);
                    }
                    i0Var.X0(nVar3);
                }
            } else {
                it = it5;
                cb.n nVarL = i0Var.l(i11, iconItem, i0Var.P0(), z9);
                if (nVarL != null) {
                    LogTagBuildersKt.info(i0Var, "addDropItem from external to " + i11 + " item: " + nVarL.d() + " " + z9 + " " + i0Var.d0());
                    observableArrayList.add(nVarL);
                    if (z9) {
                        i0Var.R().g(nVarL, i0Var.f13069i);
                    } else {
                        i0Var.R().b(nVarL, i0Var.f13069i);
                    }
                    i0Var.X0(nVarL);
                }
            }
            if (i11 < iIntValue || i11 >= maxItemCountPerPage) {
                maxItemCountPerPage = maxItemCountPerPage;
                i11++;
            } else {
                Object parent = getParent();
                k.k(parent, "null cannot be cast to non-null type android.view.View");
                if (openFolderCellLayout.h((View) parent) || !z2) {
                    maxItemCountPerPage = maxItemCountPerPage;
                    i11++;
                } else {
                    if (i0Var.F()) {
                        iE = i11 % getMaxItemCountPerPage();
                        i11++;
                    } else {
                        Iterator it8 = i0Var.i0(observableArrayList).iterator();
                        do {
                            if (!it8.hasNext()) {
                                next3 = null;
                                break;
                            }
                            next3 = it8.next();
                        } while (!(((cb.n) next3).d().getId() == dragItem.getItem().getId()));
                        cb.n nVar4 = (cb.n) next3;
                        iE = nVar4 != null ? nVar4.e() : -1;
                    }
                    if (iE != -1) {
                        BaseItem item2 = dragItem.getItem();
                        k.k(item2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
                        IconStyle value = ((IconItem) item2).getStyle().getValue();
                        if (value != null) {
                            iconSize = value.getIconSize();
                        } else {
                            View view = dragItem.getView();
                            k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                            iconSize = ((IconView) view).getIconStyle().getIconSize();
                        }
                        View childWithRank = openFolderCellLayout.getChildWithRank(iE);
                        if (childWithRank != null) {
                            IconView iconView = (IconView) childWithRank;
                            w1 w1Var = openFolderCellLayout.f6789j;
                            w1Var.getClass();
                            Context context = w1Var.f9611a;
                            ImageView imageView = new ImageView(context);
                            Drawable icon = iconView.getIcon();
                            imageView.setImageBitmap(icon != null ? k9.a.v0(icon, 0, 0, 7) : null);
                            Drawable icon2 = iconView.getIcon();
                            imageView.setColorFilter(icon2 != null ? icon2.getColorFilter() : null);
                            float f12 = iconSize / 2;
                            imageView.setX(f10 - f12);
                            imageView.setY(f11 - f12);
                            View rootView = getRootView();
                            k.l(rootView, "dropContainer.rootView");
                            ViewExtensionKt.addView(rootView, imageView, new ViewGroup.LayoutParams(iconSize, iconSize));
                            ViewGroup.LayoutParams layoutParams = iconView.getLayoutParams();
                            k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                            CellLayout.LayoutParams layoutParams2 = (CellLayout.LayoutParams) layoutParams;
                            iconView.measure(View.MeasureSpec.makeMeasureSpec(((ViewGroup.MarginLayoutParams) layoutParams2).width, 1073741824), View.MeasureSpec.makeMeasureSpec(((ViewGroup.MarginLayoutParams) layoutParams2).height, 1073741824));
                            q qVar = new q(new p());
                            IconStyle iconStyle = iconView.getIconStyle();
                            int iconSize2 = iconStyle.getIconSize();
                            boolean z10 = e.i(context) == 1;
                            iconView.setSizeWithHideOption(((ViewGroup.MarginLayoutParams) layoutParams2).height);
                            Rect paddingForStartPosition = iconView.getPaddingForStartPosition(((ViewGroup.MarginLayoutParams) layoutParams2).height);
                            float f13 = iconStyle.getOrientation() == 1 ? z10 ? paddingForStartPosition.right : paddingForStartPosition.left : (((ViewGroup.MarginLayoutParams) layoutParams2).width - iconSize2) / 2.0f;
                            float f14 = iconView.getHorizontalStyle() ? (((ViewGroup.MarginLayoutParams) layoutParams2).height - iconSize2) / 2.0f : paddingForStartPosition.top;
                            float f15 = iconSize2 / imageView.getLayoutParams().width;
                            float f16 = (imageView.getLayoutParams().width - iconSize2) / 2.0f;
                            iconView.setVisibility(4);
                            int[] iArr = {layoutParams2.getX() + i, layoutParams2.getY() + i};
                            openFolderCellLayout.getLocationOnScreen(iArr);
                            int i13 = iArr[0];
                            int i14 = iArr[1];
                            qVar.b(new h0(1, w1Var, new v1(imageView, iconView, imageView.getX(), imageView.getY(), f13, f14, f16, f15)));
                            qVar.a(new c(iconView, imageView, 2));
                            r rVar = new r();
                            rVar.b(200.0f);
                            rVar.a(0.78f);
                            qVar.f1943s = rVar;
                            qVar.e(0.002f);
                            qVar.g(0.0f);
                            qVar.k(1.0f);
                        }
                    }
                    i11 = i11;
                }
            }
            openFolderCellLayout = this;
            it5 = it;
            maxItemCountPerPage = maxItemCountPerPage;
        }
        if (dragInfo.from(HoneyType.HOTSEAT)) {
            Iterator<T> it9 = dragInfo.getDragItems().iterator();
            do {
                if (!it9.hasNext()) {
                    next = null;
                    break;
                }
                next = it9.next();
            } while (!(((DragItem) next).getItem() instanceof AppItem));
            if (((DragItem) next) != null) {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(i0Var), null, null, new w(i0Var, null), 3, null);
            }
        }
        i0Var.Y0(false);
        return n.f17980a;
    }

    public final void d(boolean z2) {
        i0 i0Var;
        DragInfo dragInfo;
        View view;
        i0 i0Var2;
        i iVar = this.f6790k;
        if (iVar == null || (i0Var = iVar.f3693h) == null || (dragInfo = i0Var.X) == null || (view = dragInfo.getDragItems().get(0).getView()) == null) {
            return;
        }
        DragOutlineProvider dragOutlineProvider = getDragOutlineProvider();
        Context context = getContext();
        k.l(context, "context");
        int cellWidth = getCellWidth();
        int cellHeight = getCellHeight();
        o1 o1Var = new o1(this);
        Resources resources = getContext().getResources();
        k.l(resources, "context.resources");
        i iVar2 = this.f6790k;
        dragOutlineProvider.createDragOutline(context, view, cellWidth, cellHeight, o1Var, new OutlineStyleProvider(resources, (iVar2 == null || (i0Var2 = iVar2.f3693h) == null) ? null : i0Var2.I, false, 0, 0, null, 0, false, 252, null), (64 & 64) != 0 ? false : false);
        if (z2) {
            DragOutlineProvider.hideCurrentOutline$default(getDragOutlineProvider(), false, 1, null);
            i(this.f6788i);
        }
    }

    public final n e(DragInfo dragInfo, float f10, float f11, boolean z2) {
        i iVar = this.f6790k;
        if (iVar == null) {
            return null;
        }
        i0 i0Var = iVar.f3693h;
        if (i0Var != null && (i0Var.P0() || !dragInfo.from(OtherType.QUICK_OPTION))) {
            Integer num = iVar.f3695j;
            boolean z3 = false;
            int iIntValue = num != null ? num.intValue() * getMaxItemCountPerPage() : 0;
            int childCount = getChildCount();
            int maxItemCountPerPage = getMaxItemCountPerPage() - 1;
            if (childCount > maxItemCountPerPage) {
                childCount = maxItemCountPerPage;
            }
            int i6 = childCount + iIntValue;
            LogTagBuildersKt.info(this, "dropToOutSideCell rankStart: " + iIntValue + " targetRank: " + i6);
            if (dragInfo.getDragItems().get(0).getItem() instanceof PendingItem) {
                i0Var.s(i6);
            } else {
                i0Var.l1(i6, false);
                Integer num2 = iVar.f3695j;
                int iG = num2 != null ? i0Var.g(i6, num2.intValue()) : i6;
                i0Var.r(iG, dragInfo.getDragItems());
                c(dragInfo, iG, f10, f11, z2);
                DragInfo dragInfo2 = i0Var.X;
                if (dragInfo2 != null && !dragInfo2.from(OtherType.ADD_ITEM)) {
                    z3 = true;
                }
                if (z3) {
                    dragInfo.getDropCallback().invoke(k.d(i0Var.O, HomeScreen.Normal.INSTANCE) ? DropTarget.HomeFolder.INSTANCE : DropTarget.AppsFolder.INSTANCE, dragInfo);
                }
            }
        }
        return n.f17980a;
    }

    public final int f(DragEvent dragEvent) {
        Integer num;
        Point pointFindCellCoordinate = findCellCoordinate((int) dragEvent.getX(), (int) dragEvent.getY());
        i iVar = this.f6790k;
        int cellX = 0;
        int iIntValue = (iVar == null || (num = iVar.f3695j) == null) ? 0 : num.intValue() * getMaxItemCountPerPage();
        if (getChildCount() != 0) {
            cellX = getChildCount() > (getCellX() * pointFindCellCoordinate.y) + pointFindCellCoordinate.x ? pointFindCellCoordinate.x + (getCellX() * pointFindCellCoordinate.y) : getChildCount();
        }
        return iIntValue + cellX;
    }

    public final boolean g() {
        FastRecyclerViewModel fastRecyclerViewModel;
        i iVar = this.f6790k;
        if (iVar == null || (fastRecyclerViewModel = iVar.f3694i) == null) {
            return false;
        }
        int iIntValue = fastRecyclerViewModel.getCurrentPage().getValue().intValue();
        Integer num = iVar.f3695j;
        if (num == null) {
            num = 0;
        }
        return num != null && iIntValue == num.intValue();
    }

    @Override // com.honeyspace.ui.common.CellLayout, android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6786e;
    }

    public final boolean h(View view) {
        if (view.getScaleX() < 0.99f || view.getScaleY() < 0.99f) {
            return true;
        }
        if (view.getTranslationX() == 0.0f) {
            return !((view.getTranslationY() > 0.0f ? 1 : (view.getTranslationY() == 0.0f ? 0 : -1)) == 0);
        }
        return true;
    }

    public final void i(int i6) {
        int maxItemCountPerPage = i6 % getMaxItemCountPerPage();
        DragOutlineProvider dragOutlineProvider = getDragOutlineProvider();
        Context context = getContext();
        k.l(context, "context");
        dragOutlineProvider.checkAndUpdateDragOutlinePosition(context, new Point(isRtl() ? (getCellX() - (maxItemCountPerPage % getCellX())) - 1 : maxItemCountPerPage % getCellX(), maxItemCountPerPage / getCellX()), getCellWidth(), getCellHeight(), (112 & 16) != 0 ? 1 : 0, (112 & 32) != 0 ? 1 : 0, (112 & 64) != 0 ? false : false);
    }

    @Override // com.honeyspace.ui.common.CellLayout
    public final void initAccessibilityMoveOperator(IconView iconView) {
        k.m(iconView, "iconView");
        FastRecyclerView frViewTypeParent = getFrViewTypeParent();
        if (frViewTypeParent != null) {
            setAccessibilityMoveOperator(new x0(iconView, getAccessibilityUtils(), this, frViewTypeParent, this.f6790k));
        }
    }

    @Override // com.honeyspace.ui.common.CellLayout
    public final void moveToOutside(IconView iconView, boolean z2) {
        i0 i0Var;
        Object next;
        k.m(iconView, "iconView");
        ViewExtensionKt.removeFromParent(iconView);
        i iVar = this.f6790k;
        if (iVar == null || (i0Var = iVar.f3693h) == null) {
            return;
        }
        int itemId = iconView.getItemId();
        LogTagBuildersKt.info(i0Var, "moveToOutside: " + i0Var.d0());
        ObservableArrayList observableArrayList = i0Var.f13071j;
        Iterator<T> it = observableArrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((cb.n) next).d().getId() == itemId));
        cb.n nVar = (cb.n) next;
        if (nVar != null) {
            observableArrayList.remove(nVar);
            i0Var.R().c(nVar, "MoveToOutside");
            i0.Z0(i0Var, uh.a.O(nVar));
            if (!z2) {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(i0Var), null, null, new v(nVar, i0Var, null), 3, null);
                return;
            }
            IconItem iconItemD = nVar.d();
            k.m(iconItemD, ParserConstants.TAG_ITEM);
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(i0Var), null, null, new d(i0Var, iconItemD, null), 3, null);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f6790k = (i) DataBindingUtil.getBinding(this);
    }

    /* JADX WARN: Code duplicated, block: B:95:0x0169  */
    @Override // android.view.View.OnDragListener
    public final boolean onDrag(View view, DragEvent dragEvent) {
        DragAnnouncer dragAnnouncer;
        i0 i0Var;
        i iVar;
        i0 i0Var2;
        i0 i0Var3;
        DragAnnouncer dragAnnouncer2;
        i0 i0Var4;
        i0 i0Var5;
        DragAnnouncer dragAnnouncer3;
        i0 i0Var6;
        FastRecyclerView frViewTypeParent;
        i0 i0Var7;
        i0 i0Var8;
        View view2;
        LongLongClickOperator longLongClickOperator = this.f6791l;
        longLongClickOperator.checkLongLongClick(dragEvent);
        String strD0 = null;
        Integer numValueOf = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        boolean z2 = false;
        if (numValueOf != null && numValueOf.intValue() == 1) {
            this.f6788i = -1;
            if (this.f6792m == null) {
                this.f6792m = DragAnimationOperator.Companion.getDragAnimationOperator(this);
            }
            i iVar2 = this.f6790k;
            if (iVar2 != null && (i0Var7 = iVar2.f3693h) != null) {
                LogTagBuildersKt.info(this, "drag started " + i0Var7.d0());
                i0Var7.q1(dragEvent);
                DragInfo dragInfo = i0Var7.X;
                if (dragInfo != null && g()) {
                    if (!i0Var7.P0() && dragInfo.from(OtherType.QUICK_OPTION)) {
                        LogTagBuildersKt.info(this, "skip dragging deep shortcut in apps open folder item ");
                        return false;
                    }
                    if (i0Var7.f13082o0 || i0Var7.O0()) {
                        longLongClickOperator.setLongLongClickEnable(true);
                    }
                    if (this.f6792m == null) {
                        for (DragItem dragItem : dragInfo.getDragItems()) {
                            if (i0Var7.J0(dragItem.getItem()) && (view2 = dragItem.getView()) != null) {
                                ViewExtensionKt.removeFromParent(view2);
                            }
                        }
                    }
                    List<DragItem> dragItems = dragInfo.getDragItems();
                    ArrayList arrayList = new ArrayList(cn.n.u0(dragItems, 10));
                    Iterator<T> it = dragItems.iterator();
                    while (it.hasNext()) {
                        arrayList.add(((DragItem) it.next()).getItem());
                    }
                    i0Var7.r1(arrayList);
                    if (i0Var7.F() && dragInfo.from(HoneyType.FOLDER) && i0Var7.J0(dragInfo.getDragItems().get(0).getItem())) {
                        int iF = f(dragEvent);
                        i iVar3 = this.f6790k;
                        if (iVar3 != null && (i0Var8 = iVar3.f3693h) != null) {
                            i0Var8.l1(iF, true);
                        }
                    }
                    CellLayout.setEditGuideVisible$default(this, 0, false, 2, null);
                }
            }
            return true;
        }
        if (numValueOf != null && numValueOf.intValue() == 2) {
            i iVar4 = this.f6790k;
            if (iVar4 != null && g()) {
                Object parent = getParent();
                k.k(parent, "null cannot be cast to non-null type android.view.View");
                if (!h((View) parent)) {
                    ViewParent parent2 = getParent();
                    FastRecyclerView fastRecyclerView = parent2 instanceof FastRecyclerView ? (FastRecyclerView) parent2 : null;
                    if (fastRecyclerView != null) {
                        fastRecyclerView.showScrollHintOnDragOver(dragEvent.getX(), this);
                    }
                    int iF2 = f(dragEvent);
                    if (this.f6788i != iF2) {
                        Job job = this.f6787h;
                        if (job != null) {
                            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                        }
                        this.f6787h = null;
                        i0 i0Var9 = iVar4.f3693h;
                        if ((i0Var9 == null || i0Var9.N) ? false : true) {
                            DragOutlineProvider.hideCurrentOutline$default(getDragOutlineProvider(), false, 1, null);
                            i(iF2);
                        } else if (i0Var9 != null && i0Var9.f13082o0) {
                            DragOutlineProvider.hideCurrentOutline$default(getDragOutlineProvider(), false, 1, null);
                            i(iF2);
                        }
                        if (getAccessibilityUtils().isScreenReaderEnabled()) {
                            if (this.f6794o == null && (frViewTypeParent = getFrViewTypeParent()) != null) {
                                this.f6794o = new DragAnnouncer(frViewTypeParent, this, getAccessibilityUtils());
                            }
                            DragAnnouncer dragAnnouncer4 = this.f6794o;
                            if (dragAnnouncer4 != null) {
                                dragAnnouncer4.enterNewCell(new Point(iF2 % getCellX(), iF2 / getCellX()));
                            }
                            DragAnnouncer dragAnnouncer5 = this.f6794o;
                            if (dragAnnouncer5 != null) {
                                dragAnnouncer5.announce(0, true);
                            }
                        }
                    }
                    if (this.f6787h == null) {
                        this.f6787h = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new p1(this, iF2, null), 3, null);
                    }
                    this.f6788i = iF2;
                    i0 i0Var10 = iVar4.f3693h;
                    if (i0Var10 != null) {
                        i0Var10.p1(true);
                    }
                }
            }
            return true;
        }
        if (numValueOf != null && numValueOf.intValue() == 3) {
            i iVar5 = this.f6790k;
            if (iVar5 != null && (i0Var6 = iVar5.f3693h) != null) {
                DragInfo dragInfo2 = i0Var6.X;
                if (dragInfo2 != null && dragInfo2.from(OtherType.ADD_ITEM)) {
                    i0Var6.q1(dragEvent);
                }
                DragInfo dragInfo3 = i0Var6.X;
                if (dragInfo3 != null && (i0Var6.P0() || !dragInfo3.from(OtherType.QUICK_OPTION))) {
                    LogTagBuildersKt.info(this, "drag dropped dragInfo: " + dragInfo3 + " " + i0Var6.d0());
                    Job job2 = this.f6787h;
                    if (job2 != null) {
                        Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
                    }
                    this.f6787h = null;
                    int iF3 = f(dragEvent);
                    if (dragInfo3.getDragItems().get(0).getItem() instanceof PendingItem) {
                        i0Var6.s(iF3);
                    } else {
                        LogTagBuildersKt.info(this, "drag dropped dragRank: " + iF3 + " " + i0Var6.d0());
                        i0Var6.l1(iF3, false);
                        Integer num = iVar5.f3695j;
                        int iG = num != null ? i0Var6.g(iF3, num.intValue()) : iF3;
                        i0Var6.r(iG, dragInfo3.getDragItems());
                        int[] iArr = new int[2];
                        getLocationOnScreen(iArr);
                        c(dragInfo3, iG, dragEvent.getX() + iArr[0], dragEvent.getY() + iArr[1], true);
                        DragInfo dragInfo4 = i0Var6.X;
                        if (dragInfo4 != null && !dragInfo4.from(OtherType.ADD_ITEM)) {
                            z2 = true;
                        }
                        if (z2) {
                            dragInfo3.getDropCallback().invoke(k.d(i0Var6.O, HomeScreen.Normal.INSTANCE) ? DropTarget.HomeFolder.INSTANCE : DropTarget.AppsFolder.INSTANCE, dragInfo3);
                        }
                    }
                }
            }
            if (getAccessibilityUtils().isScreenReaderEnabled() && (dragAnnouncer3 = this.f6794o) != null) {
                dragAnnouncer3.resetDescription();
            }
            return true;
        }
        if (numValueOf != null && numValueOf.intValue() == 5) {
            i iVar6 = this.f6790k;
            if (iVar6 != null && (i0Var5 = iVar6.f3693h) != null) {
                strD0 = i0Var5.d0();
            }
            LogTagBuildersKt.info(this, "drag entered: " + strD0);
            d(false);
            this.f6793n.mo181invoke();
            return true;
        }
        if (numValueOf != null && numValueOf.intValue() == 6) {
            i iVar7 = this.f6790k;
            if (iVar7 != null && (i0Var4 = iVar7.f3693h) != null) {
                strD0 = i0Var4.d0();
            }
            LogTagBuildersKt.info(this, "drag exited: " + strD0);
            this.f6788i = -1;
            if (getAccessibilityUtils().isScreenReaderEnabled() && (dragAnnouncer2 = this.f6794o) != null) {
                dragAnnouncer2.resetDescription();
            }
            return true;
        }
        if (numValueOf == null || numValueOf.intValue() != 4) {
            return false;
        }
        boolean result = dragEvent.getResult();
        i iVar8 = this.f6790k;
        LogTagBuildersKt.info(this, "drag ended: " + result + " " + ((iVar8 == null || (i0Var3 = iVar8.f3693h) == null) ? null : i0Var3.d0()));
        if (!dragEvent.getResult() && (iVar = this.f6790k) != null && (i0Var2 = iVar.f3693h) != null) {
            i0Var2.W0(dragEvent, this, false);
        }
        i iVar9 = this.f6790k;
        if (iVar9 != null && (i0Var = iVar9.f3693h) != null) {
            i0Var.t();
        }
        CellLayout.setEditGuideVisible$default(this, 4, false, 2, null);
        getDragOutlineProvider().clearDragOutline();
        if (getAccessibilityUtils().isScreenReaderEnabled() && (dragAnnouncer = this.f6794o) != null) {
            dragAnnouncer.resetDescription();
        }
        return true;
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        i0 i0Var;
        ViewParent parent = getParent();
        String strD0 = null;
        FastRecyclerView fastRecyclerView = parent instanceof FastRecyclerView ? (FastRecyclerView) parent : null;
        boolean zIsScrolling = fastRecyclerView != null ? fastRecyclerView.isScrolling() : false;
        if (zIsScrolling) {
            i iVar = this.f6790k;
            if (iVar != null && (i0Var = iVar.f3693h) != null) {
                strD0 = i0Var.d0();
            }
            LogTagBuildersKt.info(this, "block touch " + strD0);
        }
        if (zIsScrolling) {
            return true;
        }
        return super.onInterceptTouchEvent(motionEvent);
    }

    public final void setCancelCloseFolderOperation(a aVar) {
        k.m(aVar, "operation");
        this.f6793n = aVar;
    }
}
