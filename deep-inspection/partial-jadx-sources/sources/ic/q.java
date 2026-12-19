package ic;

import android.content.ClipData;
import android.content.ClipDescription;
import android.content.Context;
import android.content.Intent;
import android.graphics.Point;
import android.graphics.PointF;
import android.os.Process;
import android.view.DragEvent;
import android.view.View;
import android.widget.Toast;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.reflection.ViewReflection;
import com.honeyspace.common.reflection.ViewRootImplReflection;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragShadowBuilderWrapper;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.drag.DropTarget;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends o {
    public final HotseatCellLayout A;
    public final HotseatViewModel B;
    public final ClipDataHelper C;
    public final String D;
    public int E;
    public IconItem F;
    public DragAnimationOperator G;
    public final mm.j H;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(HotseatCellLayout hotseatCellLayout, HotseatViewModel hotseatViewModel, Context context, ClipDataHelper clipDataHelper) {
        super(context, hotseatCellLayout, clipDataHelper);
        gi.k.m(hotseatViewModel, "viewModel");
        gi.k.m(context, "context");
        this.A = hotseatCellLayout;
        this.B = hotseatViewModel;
        this.C = clipDataHelper;
        this.D = "HotseatOnDockedTaskbarDragOperator";
        this.E = -1;
        this.H = i4.e.n(context, 25);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:134:0x023a  */
    @Override // ic.a
    public final boolean a(DragEvent dragEvent) {
        View childAt;
        DragInfo dragInfo;
        DragInfo dragInfo2;
        DragInfo dragInfo3;
        DragInfo dragInfo4;
        View view;
        gi.k.m(dragEvent, "event");
        int action = dragEvent.getAction();
        HotseatCellLayout hotseatCellLayout = this.f14263h;
        HotseatViewModel hotseatViewModel = this.B;
        ClipDataHelper clipDataHelper = this.C;
        HotseatCellLayout hotseatCellLayout2 = this.A;
        boolean z2 = false;
        switch (action) {
            case 1:
                HoneyType honeyType = HoneyType.HOTSEAT;
                if (clipDataHelper.isInterestingData(dragEvent, honeyType)) {
                    DragInfo dragInfo5 = clipDataHelper.getDragInfo(dragEvent);
                    this.f14273r = dragInfo5;
                    if (dragInfo5 != null) {
                        hotseatCellLayout2.t(o.i(dragInfo5.getDragItems()), true);
                        if (dragInfo5.from(honeyType)) {
                            ViewRootImplReflection viewRootImplReflection = new ViewRootImplReflection();
                            ViewReflection viewReflection = new ViewReflection();
                            Object parent = hotseatCellLayout2.getParent();
                            Object viewRootImpl = viewReflection.getViewRootImpl(parent instanceof View ? (View) parent : null);
                            Object parent2 = hotseatCellLayout2.getParent();
                            viewRootImplReflection.setDragFocus(viewRootImpl, parent2 instanceof View ? (View) parent2 : null, dragEvent);
                        }
                    }
                    return true;
                }
                return false;
            case 2:
                if (this.f14270o) {
                    int iH = h(dragEvent);
                    int i6 = hotseatCellLayout.getChildCount() <= iH ? iH : -1;
                    if (this.f14268m == hotseatCellLayout.getChildCount() - 1) {
                        View childAt2 = hotseatCellLayout.getChildAt(this.f14268m, 0);
                        if (childAt2 != null ? childAt2.getTag() instanceof fc.d : false) {
                            z2 = true;
                        } else if (i6 != -1) {
                            z2 = childAt.getTag() instanceof fc.d;
                        }
                    } else if (i6 != -1 && (childAt = hotseatCellLayout.getChildAt(i6, 0)) != null) {
                        z2 = childAt.getTag() instanceof fc.d;
                    }
                    if (z2) {
                        LogTagBuildersKt.info(this, "isAppsButtonPosition " + iH);
                        return true;
                    }
                    c(iH);
                    if (iH >= 0 && this.f14269n != iH && !this.f14265j) {
                        Job job = this.f14271p;
                        if (job != null) {
                            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                        }
                        Job jobLaunch$default = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(hotseatCellLayout), null, null, new k(this, iH, null), 3, null);
                        this.f14271p = jobLaunch$default;
                        if (jobLaunch$default != null) {
                            jobLaunch$default.invokeOnCompletion(new androidx.compose.ui.platform.e(29, this));
                        }
                    }
                }
                return true;
            case 3:
                DragInfo dragInfo6 = clipDataHelper.getDragInfo(dragEvent);
                this.f14273r = dragInfo6;
                if (dragInfo6 != null) {
                    HoneyType honeyType2 = HoneyType.FOLDER;
                    if (dragInfo6.from(honeyType2) && dragInfo6.getDragItems().size() > 1) {
                        if (hotseatViewModel.P.size() + dragInfo6.getDragItems().size() > o()) {
                            this.f14270o = false;
                            int iH2 = h(dragEvent);
                            if (!d(dragEvent) && !this.f14266k && hotseatCellLayout2.getChildWithRank(iH2) != null) {
                                if (((hotseatCellLayout.f() ? hotseatCellLayout.getChildCount() - 1 : hotseatCellLayout.getChildCount()) < o()) && (dragInfo3 = this.f14273r) != null && !dragInfo3.from(HoneyType.HOTSEAT)) {
                                    dragInfo3.getDropCallback().invoke(DropTarget.Hotseat.INSTANCE, dragInfo3);
                                }
                            }
                            boolean zQ = q(dragEvent, hotseatViewModel.Q());
                            if (!zQ) {
                                DragInfo dragInfo7 = this.f14273r;
                                if ((dragInfo7 != null && dragInfo7.from(honeyType2)) && (dragInfo2 = this.f14273r) != null) {
                                    dragInfo2.getCancelCallback().invoke(Boolean.FALSE);
                                }
                            }
                            DragAnimationOperator dragAnimationOperator = this.G;
                            if (dragAnimationOperator != null) {
                                dragAnimationOperator.finish();
                            }
                            LogTagBuildersKt.info(this, "ACTION_DROP handled: " + zQ);
                            return zQ;
                        }
                    }
                    this.f14270o = false;
                    boolean zQ2 = q(dragEvent, false);
                    if (zQ2) {
                        DragInfo dragInfo8 = this.f14273r;
                        if (dragInfo8 != null && !dragInfo8.from(HoneyType.HOTSEAT)) {
                            dragInfo8.getDropCallback().invoke(DropTarget.Hotseat.INSTANCE, dragInfo8);
                        }
                    } else {
                        DragInfo dragInfo9 = this.f14273r;
                        if ((dragInfo9 != null && dragInfo9.from(honeyType2)) && (dragInfo = this.f14273r) != null) {
                            dragInfo.getCancelCallback().invoke(Boolean.FALSE);
                        }
                    }
                    DragAnimationOperator dragAnimationOperator2 = this.G;
                    if (dragAnimationOperator2 != null) {
                        dragAnimationOperator2.finish();
                    }
                    LogTagBuildersKt.info(this, "ACTION_DROP handled: " + zQ2);
                    return zQ2;
                }
                return false;
            case 4:
                if (this.f14270o && this.F != null && !dragEvent.getResult()) {
                    hotseatViewModel.h0(this.E, this.F, false, false);
                    ArrayList arrayList = new ArrayList();
                    IconItem iconItem = this.F;
                    if (iconItem != null) {
                        arrayList.add(iconItem);
                    }
                    hotseatCellLayout2.t(arrayList, false);
                    HotseatViewModel.j0(this.B, false, false, null, false, null, false, 63);
                }
                if (dragEvent.getResult()) {
                    IconItem iconItem2 = this.F;
                    if (iconItem2 != null) {
                        hotseatViewModel.c0(iconItem2);
                    }
                } else {
                    DragInfo dragInfo10 = this.f14273r;
                    if ((dragInfo10 != null && dragInfo10.from(HoneyType.FOLDER)) && (dragInfo4 = this.f14273r) != null) {
                        dragInfo4.getCancelCallback().invoke(Boolean.FALSE);
                    }
                }
                hotseatCellLayout2.getDragOutlineProvider().clearDragOutline();
                clipDataHelper.clearDragItem(HoneyType.HOTSEAT);
                HotseatCellLayout.w(hotseatCellLayout2, null, 3);
                this.f14265j = false;
                this.F = null;
                this.f14270o = false;
                this.f14273r = null;
                dragEvent.getResult();
                return true;
            case 5:
                HotseatViewModel hotseatViewModel2 = hotseatCellLayout2.f6964n;
                if (hotseatViewModel2 == null) {
                    gi.k.Z("viewModel");
                    throw null;
                }
                if (!hotseatViewModel2.A()) {
                    LogTagBuildersKt.info(this, "action drag entered show maxCount toast");
                    Toast.makeText(this.f14262e, R.string.exceed_hotseat_max_count, 0).show();
                    return false;
                }
                this.f14270o = true;
                hotseatCellLayout2.A(true);
                if (hotseatViewModel.P.size() < 1) {
                    hotseatCellLayout2.p(0);
                }
                DragInfo dragInfo11 = clipDataHelper.getDragInfo(dragEvent);
                this.f14273r = dragInfo11;
                if (dragInfo11 != null && (view = dragInfo11.getDragItems().get(0).getView()) != null) {
                    hotseatCellLayout2.g(view);
                    if (this.f14269n != -1) {
                        hotseatCellLayout2.d(new Point(this.f14269n, 0));
                    }
                }
                return true;
            case 6:
                this.f14269n = -1;
                r(this.f14268m);
                hotseatCellLayout2.getDragOutlineProvider().clearDragOutline();
                HotseatCellLayout.s(hotseatCellLayout2, 0, null, 15);
                return true;
            default:
                return false;
        }
    }

    @Override // ic.a
    public final boolean b(View view, int i6, PointF pointF) {
        gi.k.m(view, "view");
        if (((CommonSettingsDataSource) this.H.getValue()).getWorkspaceLock().getValue().booleanValue()) {
            String string = k().getResources().getString(R.string.home_screen_layout_is_locked);
            gi.k.l(string, "context.resources.getStr…_screen_layout_is_locked)");
            Toast.makeText(k(), string, 0).show();
            return false;
        }
        Object tag = view.getTag();
        fc.i iVar = tag instanceof fc.i ? (fc.i) tag : null;
        IconItem iconItemB = iVar != null ? iVar.b() : null;
        if (iconItemB == null) {
            return false;
        }
        if (this.G == null) {
            this.G = DragAnimationOperator.Companion.getDragAnimationOperator(view);
        }
        ClipDescription clipDescription = new ClipDescription(ClipDataHelper.ADD_ICON_LABEL, new String[]{"text/vnd.android.intent"});
        Intent intent = new Intent();
        intent.putExtra("android.intent.extra.USER", Process.myUserHandle());
        ClipData clipData = new ClipData(clipDescription, new ClipData.Item(intent));
        ClipDataHelper clipDataHelper = this.C;
        clipDataHelper.setClipDataView(view);
        HotseatCellLayout hotseatCellLayout = this.A;
        ArrayList arrayListL = hotseatCellLayout.l(i6, view, iconItemB);
        Object tag2 = view.getTag();
        gi.k.k(tag2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.hotseat.domain.model.HotseatItem");
        List listO = uh.a.O(new DragItem(view, ((fc.i) tag2).b(), null, null, 0, 28, null));
        HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
        HoneyType honeyType = HoneyType.HOTSEAT;
        DragInfo dragInfo = new DragInfo(listO, new DragType(normal, honeyType, null, 0, null, 28, null), null, null, 12, null);
        clipDataHelper.setDragInfo(dragInfo);
        i iVarL = o.l(view, arrayListL);
        DragShadowBuilderWrapper dragShadowBuilderWrapper = DragShadowBuilderWrapper.INSTANCE;
        View.DragShadowBuilder dragShadowBuilderCreateDragShadowBuilder = dragShadowBuilderWrapper.createDragShadowBuilder(view, iVarL, arrayListL, false);
        View.DragShadowBuilder dragShadowBuilderCreateDragShadowBuilder$default = DragShadowBuilderWrapper.createDragShadowBuilder$default(dragShadowBuilderWrapper, view, iVarL, arrayListL, false, 8, null);
        if (pointF != null) {
            dragShadowBuilderCreateDragShadowBuilder$default.semSetLastTouchPoint(pointF.x, pointF.y);
        }
        hotseatCellLayout.t(o.i(arrayListL), true);
        DragAnimationOperator dragAnimationOperator = this.G;
        if (dragAnimationOperator != null) {
            if (!view.startDragAndDrop(clipData, dragShadowBuilderCreateDragShadowBuilder, new DragInfo(arrayListL, new DragType(normal, honeyType, null, 0, null, 28, null), new p(0, this), new la.f(4, dragAnimationOperator, this)), 768)) {
                return false;
            }
            DragAnimationOperator.DefaultImpls.startDrag$default(dragAnimationOperator, arrayListL, 0.0f, new la.g(view, dragShadowBuilderCreateDragShadowBuilder$default, 1), 2, null);
            return true;
        }
        if (!view.startDragAndDrop(clipData, dragShadowBuilderCreateDragShadowBuilder$default, dragInfo, 768)) {
            return false;
        }
        v(i6);
        this.E = i6;
        this.F = iconItemB;
        u();
        hotseatCellLayout.removeView(view);
        this.B.Y();
        return true;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.D;
    }
}
