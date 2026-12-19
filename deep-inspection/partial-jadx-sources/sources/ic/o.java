package ic;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.view.DragEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.Toast;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.ui.common.accessibility.DragAnnouncer;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.drag.DropTarget;
import com.honeyspace.ui.common.drag.OtherType;
import com.honeyspace.ui.common.iconview.FolderIconSupplier;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.samsung.android.gtscell.data.FieldName;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public abstract class o implements a, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f14262e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HotseatCellLayout f14263h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ClipDataHelper f14264i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f14265j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f14266k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f14267l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f14268m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f14269n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f14270o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Job f14271p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Job f14272q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public DragInfo f14273r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public DragInfo f14274s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public DragEvent f14275t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f14276u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final AccessibilityUtils f14277v;
    public d w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final mm.j f14278x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final mm.j f14279y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final Job f14280z;

    public o(Context context, HotseatCellLayout hotseatCellLayout, ClipDataHelper clipDataHelper) {
        gi.k.m(context, "context");
        this.f14262e = context;
        this.f14263h = hotseatCellLayout;
        this.f14264i = clipDataHelper;
        this.f14267l = -1;
        this.f14268m = -1;
        this.f14269n = -1;
        this.f14277v = hotseatCellLayout.getAccessibilityUtils();
        this.f14278x = gi.k.G(new l(this, 1));
        this.f14279y = gi.k.G(new l(this, 0));
        this.f14280z = FlowKt.launchIn(FlowKt.onEach(hotseatCellLayout.getDataUpdateEnd(), new c(this, null)), ViewExtensionKt.getViewScope(hotseatCellLayout));
    }

    public static ArrayList i(List list) {
        gi.k.m(list, FieldName.ITEMS);
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((DragItem) it.next()).getItem());
        }
        return arrayList;
    }

    public static i l(View view, ArrayList arrayList) {
        gi.k.m(view, "view");
        return new i(view, arrayList);
    }

    public static boolean p(DragType dragType) {
        return dragType.from(OtherType.QUICK_OPTION) || dragType.from(OtherType.ADD_ITEM) || dragType.from(HoneyType.APPLIST) || dragType.from(AppScreen.OpenFolder.INSTANCE) || dragType.from(HoneyType.WIDGETLIST) || dragType.from(HoneyType.RUNNINGTASKS);
    }

    public final void c(int i6) {
        DragAnnouncer dragAnnouncer;
        int i10;
        boolean z2 = this.f14265j;
        AccessibilityUtils accessibilityUtils = this.f14277v;
        HotseatCellLayout hotseatCellLayout = this.f14263h;
        if (!z2) {
            if (this.f14266k) {
                hotseatCellLayout.getDragOutlineProvider().hideCurrentOutline(false);
                hotseatCellLayout.d(new Point(i6, 0));
                r(this.f14268m);
                if (accessibilityUtils.isScreenReaderEnabled() && hotseatCellLayout.getEmptyCellPosition().x == i6 && accessibilityUtils.isScreenReaderEnabled() && (dragAnnouncer = hotseatCellLayout.getDragAnnouncer()) != null) {
                    dragAnnouncer.announce(0, true);
                }
                int i11 = this.f14268m;
                int i12 = this.f14267l;
                if (i11 != i12) {
                    r(i12);
                }
                this.f14268m = -1;
                this.f14267l = -1;
                return;
            }
            return;
        }
        int i13 = HotseatCellLayout.w;
        hotseatCellLayout.getDragOutlineProvider().hideCurrentOutline(true);
        if (this.f14266k && (i10 = this.f14267l) != this.f14268m) {
            r(i10);
            return;
        }
        View childWithRank = hotseatCellLayout.getChildWithRank(this.f14268m);
        LogTagBuildersKt.info(this, "showFolderRing position: " + this.f14268m + " isFolderRing: " + this.f14266k);
        if (this.f14268m < 0 || this.f14266k) {
            return;
        }
        if (accessibilityUtils.isScreenReaderEnabled()) {
            DragAnnouncer dragAnnouncer2 = hotseatCellLayout.getDragAnnouncer();
            if (dragAnnouncer2 != null) {
                dragAnnouncer2.enterNewCell(new Point(this.f14268m % hotseatCellLayout.getCellX(), this.f14268m / hotseatCellLayout.getCellX()));
            }
            DragAnnouncer dragAnnouncer3 = hotseatCellLayout.getDragAnnouncer();
            if (dragAnnouncer3 != null) {
                dragAnnouncer3.announce(1, true);
            }
        }
        if (childWithRank instanceof FolderIconView) {
            ((FolderIconView) childWithRank).setFolderBackground((Drawable) new BitmapDrawable(hotseatCellLayout.getContext().getResources(), n()), true);
            this.f14266k = true;
        } else if (childWithRank instanceof IconView) {
            ((IconView) childWithRank).setFolderBackground((Drawable) new BitmapDrawable(hotseatCellLayout.getContext().getResources(), n()), true);
            this.f14266k = true;
        }
    }

    public final boolean d(DragEvent dragEvent) {
        gi.k.m(dragEvent, "event");
        DragInfo dragInfo = this.f14264i.getDragInfo(dragEvent);
        if (dragInfo != null) {
            Iterator<T> it = dragInfo.getDragItems().iterator();
            while (it.hasNext()) {
                BaseItem item = ((DragItem) it.next()).getItem();
                IconItem iconItem = item instanceof IconItem ? (IconItem) item : null;
                if (iconItem != null && (iconItem instanceof AppItem)) {
                    AppItem appItem = (AppItem) iconItem;
                    HotseatCellLayout hotseatCellLayout = this.f14263h;
                    hotseatCellLayout.getClass();
                    HotseatViewModel hotseatViewModel = hotseatCellLayout.f6964n;
                    if (hotseatViewModel == null) {
                        gi.k.Z("viewModel");
                        throw null;
                    }
                    boolean z2 = !appItem.isGameLauncherApp(hotseatViewModel.f6994l, appItem.getComponent().getComponentName());
                    if (!z2) {
                        ArrayList arrayList = hotseatViewModel.P;
                        ArrayList arrayList2 = new ArrayList();
                        for (Object obj : arrayList) {
                            IconItem iconItemB = ((fc.i) obj).b();
                            if (iconItemB instanceof AppItem ? gi.k.d(((AppItem) iconItemB).getComponent(), appItem.getComponent()) : false) {
                                arrayList2.add(obj);
                            }
                        }
                        Iterator it2 = arrayList2.iterator();
                        while (it2.hasNext()) {
                            arrayList.remove((fc.i) it2.next());
                            HotseatViewModel.j0(hotseatViewModel, true, false, null, true, null, false, 54);
                        }
                    }
                    if (!z2) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public final void e() {
        Job job = this.f14272q;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.f14272q = null;
    }

    public void f() {
    }

    /* JADX WARN: Code duplicated, block: B:36:0x0153  */
    /* JADX WARN: Code duplicated, block: B:37:0x0187  */
    /* JADX WARN: Code duplicated, block: B:39:0x018a  */
    /* JADX WARN: Code duplicated, block: B:42:0x0194 A[LOOP:1: B:40:0x018e->B:42:0x0194, LOOP_END] */
    /* JADX WARN: Instruction removed from duplicated block: B:36:0x0153, please report this as an issue */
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
    public final void g(IconView iconView, ArrayList arrayList, List list, boolean z2) {
        int i6;
        int iU;
        FolderIconView folderIconViewN;
        mm.n nVar;
        Iterator it;
        Object tag = iconView.getTag();
        gi.k.k(tag, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.hotseat.domain.model.HotseatItem");
        fc.i iVar = (fc.i) tag;
        this.f14266k = false;
        DragInfo dragInfo = this.f14273r;
        HotseatCellLayout hotseatCellLayout = this.f14263h;
        if (dragInfo != null) {
            List<DragItem> dragItems = dragInfo.getDragItems();
            ArrayList arrayList2 = new ArrayList(cn.n.u0(dragItems, 10));
            Iterator<T> it2 = dragItems.iterator();
            while (it2.hasNext()) {
                arrayList2.add(Integer.valueOf(((DragItem) it2.next()).getItem().getId()));
            }
            hotseatCellLayout.h(arrayList2);
        }
        LogTagBuildersKt.info(this, "dropFolder : " + iVar);
        if (arrayList.isEmpty()) {
            LogTagBuildersKt.warn(this, "There is no item to create folder.");
            hotseatCellLayout.f6967q = true;
            HotseatViewModel hotseatViewModel = hotseatCellLayout.f6964n;
            if (hotseatViewModel != null) {
                hotseatViewModel.X();
                return;
            } else {
                gi.k.Z("viewModel");
                throw null;
            }
        }
        if (iconView instanceof FolderIconView) {
            LogTagBuildersKt.info(this, "dropToExistFolder targetView=" + iconView);
            ValueAnimator iconDropAnim = iconView.getIconDropAnim(list);
            int itemId = iconView.getItemId();
            hotseatCellLayout.c(itemId, arrayList, false, z2);
            iconDropAnim.addListener(new h(this, itemId, list, iconView, 0));
            iconDropAnim.start();
            return;
        }
        hotseatCellLayout.getClass();
        HotseatViewModel hotseatViewModel2 = hotseatCellLayout.f6964n;
        if (hotseatViewModel2 == null) {
            gi.k.Z("viewModel");
            throw null;
        }
        if (!arrayList.isEmpty()) {
            ArrayList arrayList3 = new ArrayList(arrayList);
            if (iVar instanceof fc.f) {
                iU = hotseatViewModel2.u(((fc.f) iVar).f10981j.getId(), arrayList3, false, z2);
                i6 = iU;
            } else {
                fc.i iVarG = hotseatViewModel2.G(iVar.b().getId());
                if (iVarG != null) {
                    int iC = iVarG.c();
                    arrayList3.add(0, ((fc.i) hotseatViewModel2.P.remove(iC)).b());
                    int newHoneyId = hotseatViewModel2.f6994l.getNewHoneyId();
                    fc.f fVarN = hotseatViewModel2.N(newHoneyId, iC);
                    LogTagBuildersKt.info(hotseatViewModel2, "addToCreatedFolder target: " + iVar + "  folderId: " + newHoneyId);
                    ((dc.m) hotseatViewModel2.f6992k).p(iVar, fVarN.f10981j.getId(), 0, ContainerType.FOLDER);
                    hotseatViewModel2.t(iC, fVarN);
                    hotseatViewModel2.A0.b(fVarN, iVar);
                    i6 = newHoneyId;
                } else {
                    LogTagBuildersKt.warn(hotseatViewModel2, "Failed to find " + iVar);
                }
            }
            folderIconViewN = hotseatCellLayout.n(i6);
            if (folderIconViewN != null) {
                folderIconViewN.setVisibility(4);
                ValueAnimator iconDropAnim2 = iconView.getIconDropAnim(list);
                LogTagBuildersKt.info(hotseatCellLayout, "dropToCreateFolder " + folderIconViewN);
                hotseatCellLayout.c(i6, arrayList, true, z2);
                iconDropAnim2.addListener(new g(hotseatCellLayout, folderIconViewN, list, iconView, iVar, i6, this));
                iconDropAnim2.start();
                nVar = mm.n.f17980a;
            } else {
                nVar = null;
            }
            if (nVar == null) {
                it = list.iterator();
                while (it.hasNext()) {
                    ViewExtensionKt.removeFromParent((View) it.next());
                }
                iconView.setFolderBackground(false, (um.a) null);
                hotseatCellLayout.B(null);
                LogTagBuildersKt.info(hotseatCellLayout, "dropToCreateFolder folder view is not existed");
            }
            if ((iVar.b() instanceof AppItem) || !iVar.f10988h) {
            }
            IconItem iconItemB = iVar.b();
            gi.k.m(iconItemB, ParserConstants.TAG_ITEM);
            HotseatViewModel hotseatViewModel3 = hotseatCellLayout.f6964n;
            if (hotseatViewModel3 != null) {
                hotseatViewModel3.c0(iconItemB);
                return;
            } else {
                gi.k.Z("viewModel");
                throw null;
            }
        }
        LogTagBuildersKt.warn(hotseatViewModel2, "There is no item to create folder.");
        iU = -1;
        i6 = iU;
        folderIconViewN = hotseatCellLayout.n(i6);
        if (folderIconViewN != null) {
            folderIconViewN.setVisibility(4);
            ValueAnimator iconDropAnim3 = iconView.getIconDropAnim(list);
            LogTagBuildersKt.info(hotseatCellLayout, "dropToCreateFolder " + folderIconViewN);
            hotseatCellLayout.c(i6, arrayList, true, z2);
            iconDropAnim3.addListener(new g(hotseatCellLayout, folderIconViewN, list, iconView, iVar, i6, this));
            iconDropAnim3.start();
            nVar = mm.n.f17980a;
        } else {
            nVar = null;
        }
        if (nVar == null) {
            it = list.iterator();
            while (it.hasNext()) {
                ViewExtensionKt.removeFromParent((View) it.next());
            }
            iconView.setFolderBackground(false, (um.a) null);
            hotseatCellLayout.B(null);
            LogTagBuildersKt.info(hotseatCellLayout, "dropToCreateFolder folder view is not existed");
        }
        if (iVar.b() instanceof AppItem) {
        }
    }

    /* JADX WARN: Code duplicated, block: B:29:0x008b  */
    /* JADX WARN: Code duplicated, block: B:77:0x015d  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r14v13 */
    /* JADX WARN: Type inference failed for: r14v3 */
    /* JADX WARN: Type inference failed for: r14v4 */
    /* JADX WARN: Type inference failed for: r1v16 */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r5v11 */
    /* JADX WARN: Type inference failed for: r5v12 */
    /* JADX WARN: Type inference failed for: r5v15 */
    /* JADX WARN: Type inference failed for: r5v6 */
    /* JADX WARN: Type inference failed for: r5v7 */
    /* JADX WARN: Type inference failed for: r5v8 */
    /* JADX WARN: Type inference failed for: r7v19 */
    /* JADX WARN: Type inference failed for: r7v6 */
    /* JADX WARN: Type inference failed for: r7v7 */
    public final int h(DragEvent dragEvent) {
        float x2;
        int cellWidth;
        ?? r10;
        Rect rect;
        Rect rect2;
        List<DragItem> dragItems;
        DragItem dragItem;
        MutableLiveData<IconStyle> style;
        IconStyle value;
        gi.k.m(dragEvent, "event");
        this.f14265j = false;
        this.f14267l = this.f14268m;
        ?? r11 = android.support.v4.media.e.i(this.f14262e) == 1;
        int x10 = (int) dragEvent.getX();
        HotseatCellLayout hotseatCellLayout = this.f14263h;
        int iAbs = Math.abs(x10 - hotseatCellLayout.getStart()) / hotseatCellLayout.getCellWidth();
        int getIconSize = hotseatCellLayout.getGetIconSize();
        if (r11 == true) {
            x2 = hotseatCellLayout.getRight() - dragEvent.getX();
            cellWidth = hotseatCellLayout.getCellWidth();
        } else {
            x2 = dragEvent.getX() - hotseatCellLayout.getLeft();
            cellWidth = hotseatCellLayout.getCellWidth();
        }
        int i6 = (int) (x2 % cellWidth);
        DragInfo dragInfo = this.f14273r;
        if (dragInfo == null || (dragItems = dragInfo.getDragItems()) == null || (dragItem = (DragItem) nm.m.J0(0, dragItems)) == null) {
            r10 = true;
        } else {
            BaseItem item = dragItem.getItem();
            IconItem iconItem = item instanceof IconItem ? (IconItem) item : null;
            if (iconItem == null || (style = iconItem.getStyle()) == null || (value = style.getValue()) == null || value.getOrientation() != 0) {
                r10 = false;
            } else {
                r10 = true;
            }
        }
        if (r10 == true || hotseatCellLayout.getCellX() == 1) {
            rect = new Rect((hotseatCellLayout.getCellWidth() - getIconSize) / 2, 0, (hotseatCellLayout.getCellWidth() - getIconSize) / 2, 0);
        } else {
            View childAt = hotseatCellLayout.getChildAt(0);
            int paddingLeft = childAt != null ? childAt.getPaddingLeft() : 0;
            View childAt2 = hotseatCellLayout.getChildAt(0);
            rect = new Rect(paddingLeft + hotseatCellLayout.getGetIconPadding().x, 0, (childAt2 != null ? childAt2.getPaddingRight() : 0) + hotseatCellLayout.getGetIconPadding().x, 0);
        }
        if (r10 == true || !r11 == true) {
            int i10 = rect.left;
            rect2 = new Rect(i10, 0, getIconSize + i10, hotseatCellLayout.getCellHeight());
        } else {
            rect2 = new Rect((hotseatCellLayout.getCellWidth() - rect.right) - getIconSize, 0, hotseatCellLayout.getCellWidth() - rect.right, hotseatCellLayout.getCellHeight());
        }
        if (hotseatCellLayout.f()) {
            int i11 = this.f14269n;
            if (iAbs != i11 && i11 != -1) {
                if ((i6 <= rect2.right && rect2.left <= i6) != false) {
                    this.f14265j = j(dragEvent);
                    this.f14268m = iAbs;
                }
                int i12 = this.f14269n;
                if (iAbs > i12 && i6 < rect2.left) {
                    iAbs--;
                } else if (iAbs < i12 && i6 > rect2.right) {
                    iAbs++;
                }
            }
        } else {
            int i13 = rect2.left;
            int i14 = rect2.right;
            if ((i6 <= i14 && i13 <= i6) == true) {
                this.f14265j = j(dragEvent);
                this.f14268m = iAbs;
            } else if (i6 > i14) {
                iAbs++;
            }
        }
        Object localState = dragEvent.getLocalState();
        DragInfo dragInfo2 = localState instanceof DragInfo ? (DragInfo) localState : null;
        if (dragInfo2 != null && (dragInfo2.getDragItems().get(0).getItem() instanceof FolderItem)) {
            this.f14265j = false;
            this.f14268m = -1;
            e();
        }
        if ((hotseatCellLayout.getChildCount() == 0) != false) {
            this.f14265j = false;
            this.f14268m = -1;
            e();
        }
        if (iAbs < 0) {
            iAbs = 0;
        }
        if (iAbs > hotseatCellLayout.getChildCount()) {
            LogTagBuildersKt.warn(this, "position is larger than hotseat count");
            iAbs = hotseatCellLayout.getChildCount();
        }
        if (iAbs >= o()) {
            LogTagBuildersKt.warn(this, "position is larger than hotseat max count: " + iAbs);
            iAbs = o() + (-1);
        }
        int i15 = hotseatCellLayout.i();
        if (!(i15 >= 0 && i15 <= iAbs)) {
            return iAbs;
        }
        int i16 = i15 - (hotseatCellLayout.f() ? 1 : 0);
        this.f14265j = false;
        e();
        LogTagBuildersKt.info(this, "position adjusted. " + iAbs + " -> " + i16);
        return i16;
    }

    public final boolean j(DragEvent dragEvent) {
        List<DragItem> dragItems;
        DragInfo dragInfo = this.f14264i.getDragInfo(dragEvent);
        if (dragInfo == null || (dragItems = dragInfo.getDragItems()) == null) {
            return false;
        }
        ArrayList arrayList = new ArrayList(cn.n.u0(dragItems, 10));
        Iterator<T> it = dragItems.iterator();
        while (it.hasNext()) {
            arrayList.add(((DragItem) it.next()).getView());
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (obj instanceof FolderIconView) {
                arrayList2.add(obj);
            }
        }
        return arrayList2.isEmpty();
    }

    public final Context k() {
        return this.f14262e;
    }

    public final ArrayList m(List list, DragEvent dragEvent, int i6) {
        ArrayList arrayList = new ArrayList();
        int[] iArr = new int[2];
        HotseatCellLayout hotseatCellLayout = this.f14263h;
        Object parent = hotseatCellLayout.getParent();
        gi.k.k(parent, "null cannot be cast to non-null type android.view.View");
        ((View) parent).getLocationOnScreen(iArr);
        if (i6 < 1) {
            i6 = 1;
        }
        for (DragItem dragItem : nm.m.S0(list, i6)) {
            if (dragItem.getView() instanceof IconView) {
                View view = dragItem.getView();
                gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                IconView iconView = (IconView) view;
                int iconSize = iconView.getIconStyle().getIconSize();
                ImageView imageViewCreateDropView = hotseatCellLayout.createDropView(iconView.getIcon(), dragEvent, iconSize, iArr);
                View rootView = hotseatCellLayout.getRootView();
                gi.k.l(rootView, "hotseatCellLayout.rootView");
                ViewExtensionKt.addView(rootView, imageViewCreateDropView, new ViewGroup.LayoutParams(iconSize, iconSize));
                arrayList.add(imageViewCreateDropView);
            } else if (dragItem.getView() instanceof ImageView) {
                View view2 = dragItem.getView();
                gi.k.k(view2, "null cannot be cast to non-null type android.widget.ImageView");
                arrayList.add((ImageView) view2);
            }
        }
        return arrayList;
    }

    public final Bitmap n() {
        HotseatCellLayout hotseatCellLayout = this.f14263h;
        FolderStyle folderStyle = hotseatCellLayout.getFolderStyle();
        if (folderStyle == null) {
            return null;
        }
        FolderIconSupplier.Companion companion = FolderIconSupplier.Companion;
        Context context = hotseatCellLayout.getContext();
        gi.k.l(context, "hotseatCellLayout.context");
        return FolderIconSupplier.Companion.createBackgroundBitmap$default(companion, context, hotseatCellLayout.getGetIconSize(), FolderStyle.getColoredBg$default(folderStyle, this.f14262e, 0, 2, null), ((OpenThemeDataSource) this.f14278x.getValue()).isDefaultTheme(), folderStyle.getColor(0), false, 32, null);
    }

    public final int o() {
        return this.f14263h.getHotseatMaxCount();
    }

    public final boolean q(DragEvent dragEvent, boolean z2) {
        ArrayList arrayListM;
        gi.k.m(dragEvent, "event");
        boolean zD = d(dragEvent);
        Context context = this.f14262e;
        if (zD) {
            r(this.f14268m);
            Toast.makeText(context, R.string.drop_game_app_not_possible, 0).show();
            LogTagBuildersKt.info(this, "handleDrop drop not possible for game launcher apps");
            return false;
        }
        boolean z3 = this.f14266k;
        ClipDataHelper clipDataHelper = this.f14264i;
        HotseatCellLayout hotseatCellLayout = this.f14263h;
        if (!z3) {
            if (!((hotseatCellLayout.f() ? hotseatCellLayout.getChildCount() - 1 : hotseatCellLayout.getChildCount()) < o())) {
                LogTagBuildersKt.info(this, "handleDrop show maxCount toast");
                Toast.makeText(context, R.string.exceed_hotseat_max_count, 0).show();
                return false;
            }
            LogTagBuildersKt.info(this, "handleDrop canAddMoreItem");
            int iH = h(dragEvent);
            ArrayList arrayList = new ArrayList();
            kotlin.jvm.internal.v vVar = new kotlin.jvm.internal.v();
            DragInfo dragInfo = clipDataHelper.getDragInfo(dragEvent);
            if (dragInfo != null) {
                int i6 = 0;
                for (DragItem dragItem : dragInfo.getDragItems()) {
                    if ((o() - hotseatCellLayout.getChildCount()) - arrayList.size() > 0) {
                        i6++;
                    }
                    arrayList.add(dragItem.getItem());
                }
                vVar.f16615e = p(dragInfo.getFromType());
                this.w = new d(arrayList, i6, iH, dragEvent.getX(), dragEvent.getY());
                hotseatCellLayout.setDropAnimationRunning(true);
            }
            LogTagBuildersKt.info(this, "drop position : " + iH + ", " + arrayList);
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(hotseatCellLayout), null, null, new f(this, dragEvent, z2, arrayList, iH, vVar, null), 3, null);
            return true;
        }
        LogTagBuildersKt.info(this, "handleDrop requestDropFolder");
        if (hotseatCellLayout.getRootView() == null) {
            return false;
        }
        int iH2 = h(dragEvent);
        if (hotseatCellLayout.getChildWithRank(iH2) == null) {
            LogTagBuildersKt.info(this, "requestDropFolder return false position : " + iH2);
            return false;
        }
        View childWithRank = hotseatCellLayout.getChildWithRank(iH2);
        gi.k.k(childWithRank, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
        IconView iconView = (IconView) childWithRank;
        DragInfo dragInfo2 = clipDataHelper.getDragInfo(dragEvent);
        if (dragInfo2 != null) {
            int maxCountInPreview = FolderIconSupplier.Companion.getMaxCountInPreview();
            if (iconView instanceof FolderIconView) {
                x0.h iconSupplier = iconView.getIconSupplier();
                gi.k.k(iconSupplier, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier");
                arrayListM = m(dragInfo2.getDragItems(), dragEvent, maxCountInPreview - ((FolderIconSupplier) iconSupplier).getDrawIconCount());
            } else {
                arrayListM = m(dragInfo2.getDragItems(), dragEvent, maxCountInPreview - 1);
            }
            DragItem dragItem2 = dragInfo2.getDragItems().get(0);
            if (dragItem2.getItem() instanceof PendingItem) {
                BaseItem item = dragItem2.getItem();
                gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem");
                PendingItem pendingItem = (PendingItem) item;
                pendingItem.setFolderTargetView(iconView);
                this.f14275t = dragEvent;
                this.f14274s = dragInfo2;
                hotseatCellLayout.setUpShortcutFolderDropRunnable(new m(0, this));
                HotseatViewModel hotseatViewModel = hotseatCellLayout.f6964n;
                if (hotseatViewModel == null) {
                    gi.k.Z("viewModel");
                    throw null;
                }
                hotseatViewModel.f0(pendingItem);
            } else {
                List<DragItem> dragItems = dragInfo2.getDragItems();
                ArrayList arrayList2 = new ArrayList(cn.n.u0(dragItems, 10));
                Iterator<T> it = dragItems.iterator();
                while (it.hasNext()) {
                    arrayList2.add(((DragItem) it.next()).getItem());
                }
                g(iconView, arrayList2, arrayListM, p(dragInfo2.getFromType()));
            }
        } else {
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(hotseatCellLayout), null, null, new n(dragEvent, this, iconView, null), 3, null);
        }
        return true;
    }

    public final void r(int i6) {
        LogTagBuildersKt.info(this, "hideFolderRing position: " + i6 + " isFolderRing: " + this.f14266k);
        if (i6 < 0 || !this.f14266k) {
            return;
        }
        HotseatCellLayout hotseatCellLayout = this.f14263h;
        View childAt = hotseatCellLayout.getChildAt(i6, 0);
        IconView iconView = childAt instanceof IconView ? (IconView) childAt : null;
        if (iconView != null) {
            iconView.setFolderBackground((Drawable) new BitmapDrawable(hotseatCellLayout.getContext().getResources(), n()), false);
        }
        this.f14266k = false;
    }

    public final void s(boolean z2) {
        DragInfo dragInfo;
        LogTagBuildersKt.info(this, "onCancel " + z2);
        r(this.f14268m);
        if (!z2 && (dragInfo = this.f14273r) != null && dragInfo.from(HoneyType.HOTSEAT)) {
            int i6 = 0;
            int i10 = 0;
            for (Object obj : dragInfo.getDragItems()) {
                int i11 = i6 + 1;
                if (i6 < 0) {
                    uh.a.k0();
                    throw null;
                }
                DragItem dragItem = (DragItem) obj;
                Point point = dragItem.getPoint();
                if (point != null) {
                    i10 = point.x;
                }
                int i12 = i6 + i10;
                BaseItem item = dragItem.getItem();
                HotseatCellLayout hotseatCellLayout = this.f14263h;
                HotseatViewModel hotseatViewModel = hotseatCellLayout.f6964n;
                if (hotseatViewModel == null) {
                    gi.k.Z("viewModel");
                    throw null;
                }
                hotseatViewModel.h0(i12, item, true, true);
                hotseatCellLayout.t(i(dragInfo.getDragItems()), false);
                i6 = i11;
            }
        }
        this.f14276u = true;
        this.f14273r = null;
    }

    public final void t(DropTarget dropTarget, DragInfo dragInfo) {
        gi.k.m(dropTarget, "dropTarget");
        gi.k.m(dragInfo, "dragInfo");
        LogTagBuildersKt.info(this, "onDrop() dropTarget = " + dropTarget + ", dragInfo = " + dragInfo + ", isEntered = " + this.f14270o);
        HotseatCellLayout.w(this.f14263h, null, 3);
        this.f14276u = false;
    }

    public final void u() {
        this.f14266k = false;
    }

    public final void v(int i6) {
        this.f14269n = i6;
    }
}
