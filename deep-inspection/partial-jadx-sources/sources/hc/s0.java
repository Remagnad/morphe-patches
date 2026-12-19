package hc;

import android.view.DragEvent;
import android.view.View;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.MutableLiveData;
import androidx.viewpager2.widget.ViewPager2;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DropTarget;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetEditContainer;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetEditTabLayout;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import com.samsung.app.honeyspace.edge.controller.drag.DragContainer;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class s0 implements View.OnDragListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13473e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f13474h;

    public /* synthetic */ s0(int i6, Object obj) {
        this.f13473e = i6;
        this.f13474h = obj;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:149:0x03e4  */
    /* JADX WARN: Code duplicated, block: B:165:0x0447  */
    /* JADX WARN: Code duplicated, block: B:166:0x0449  */
    /* JADX WARN: Code duplicated, block: B:201:0x04d7  */
    /* JADX WARN: Code duplicated, block: B:202:0x04d9  */
    @Override // android.view.View.OnDragListener
    public final boolean onDrag(View view, DragEvent dragEvent) {
        boolean z2;
        boolean z3;
        boolean z9;
        View view2;
        View view3;
        int i6;
        int i10;
        int i11;
        View view4;
        int i12 = this.f13473e;
        boolean z10 = false;
        Object obj = this.f13474h;
        switch (i12) {
            case 0:
                q1 q1Var = (q1) obj;
                gi.k.m(q1Var, "this$0");
                if (dragEvent.getAction() == 4 && q1Var.k().X) {
                    HotseatCellLayout hotseatCellLayout = q1Var.D;
                    if (hotseatCellLayout == null) {
                        gi.k.Z("hotseatCellLayout");
                        throw null;
                    }
                    Iterator it = k9.a.B(hotseatCellLayout).iterator();
                    while (it.hasNext()) {
                        ((View) it.next()).setAlpha(1.0f);
                    }
                }
                ic.a aVar = q1Var.f13249i;
                if (aVar != null) {
                    return aVar.a(dragEvent);
                }
                return false;
            case 1:
                fd.y yVar = (fd.y) obj;
                gi.k.m(yVar, "$editDragOperator");
                gi.k.l(dragEvent, "event");
                if (dragEvent.getLocalState() instanceof DragInfo) {
                    Object localState = dragEvent.getLocalState();
                    gi.k.k(localState, "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo");
                    DragInfo dragInfo = (DragInfo) localState;
                    int action = dragEvent.getAction();
                    StackedWidgetEditTabLayout stackedWidgetEditTabLayout = yVar.f11161i;
                    ViewPager2 viewPager2 = yVar.f11160h;
                    StackedWidgetViewModel stackedWidgetViewModel = yVar.f11165m;
                    switch (action) {
                        case 1:
                            LogTagBuildersKt.info(yVar, "ACTION_DRAG_STARTED");
                            break;
                        case 2:
                            Job job = yVar.f11171s;
                            if ((job != null && job.isCompleted()) && (dragEvent.getLocalState() instanceof DragInfo)) {
                                Object localState2 = dragEvent.getLocalState();
                                gi.k.k(localState2, "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo");
                                DragInfo dragInfo2 = (DragInfo) localState2;
                                float y2 = dragEvent.getY();
                                StackedWidgetEditContainer stackedWidgetEditContainer = yVar.f11159e;
                                bd.e eVar = (bd.e) DataBindingUtil.getBinding(stackedWidgetEditContainer);
                                if (eVar != null) {
                                    ViewPager2 viewPager3 = eVar.f3765j;
                                    if (viewPager3.getTop() > y2 || viewPager3.getBottom() < y2) {
                                        z2 = true;
                                    } else {
                                        z2 = false;
                                    }
                                } else {
                                    z2 = false;
                                }
                                if (z2) {
                                    yVar.a();
                                    yVar.b();
                                    if (yVar.f11172t == null && (view2 = dragInfo2.getDragItems().get(0).getView()) != null) {
                                        yVar.f11172t = BuildersKt__Builders_commonKt.launch$default(yVar.f11162j, null, null, new fd.r(view2, yVar, null), 3, null);
                                    }
                                } else {
                                    float x2 = dragEvent.getX();
                                    bd.e eVar2 = (bd.e) DataBindingUtil.getBinding(stackedWidgetEditContainer);
                                    boolean z11 = yVar.f11166n;
                                    if (eVar2 != null) {
                                        ViewPager2 viewPager4 = eVar2.f3765j;
                                        if (z11) {
                                            if (viewPager4.getRight() - (stackedWidgetViewModel.o() / 2) < x2) {
                                                z3 = true;
                                            } else {
                                                z3 = false;
                                            }
                                        } else if ((stackedWidgetViewModel.o() / 2) + viewPager4.getLeft() > x2) {
                                            z3 = true;
                                        } else {
                                            z3 = false;
                                        }
                                    } else {
                                        z3 = false;
                                    }
                                    if (z3) {
                                        Job job2 = yVar.f11172t;
                                        if (job2 != null) {
                                            Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
                                        }
                                        yVar.f11172t = null;
                                        yVar.b();
                                        int currentItem = viewPager2.getCurrentItem() - 1;
                                        Job job3 = yVar.f11173u;
                                        if (!(job3 != null && job3.isActive())) {
                                            Job job4 = yVar.f11170r;
                                            if (job4 != null && job4.isActive()) {
                                                z10 = true;
                                            }
                                            if (!z10 && currentItem >= 0 && !viewPager2.f3611t.f24624b.f24649m && !yVar.d() && viewPager2.getScrollState() == 0) {
                                                yVar.f11173u = BuildersKt__Builders_commonKt.launch$default(yVar.f11162j, null, null, new fd.s(yVar, viewPager2.getCurrentItem(), currentItem, null), 3, null);
                                            }
                                        }
                                    } else {
                                        float x10 = dragEvent.getX();
                                        bd.e eVar3 = (bd.e) DataBindingUtil.getBinding(stackedWidgetEditContainer);
                                        if (eVar3 != null) {
                                            ViewPager2 viewPager5 = eVar3.f3765j;
                                            if (z11) {
                                                if ((stackedWidgetViewModel.o() / 2) + viewPager5.getLeft() > x10) {
                                                    z9 = true;
                                                } else {
                                                    z9 = false;
                                                }
                                            } else if (viewPager5.getRight() - (stackedWidgetViewModel.o() / 2) < x10) {
                                                z9 = true;
                                            } else {
                                                z9 = false;
                                            }
                                        } else {
                                            z9 = false;
                                        }
                                        if (z9) {
                                            Job job5 = yVar.f11172t;
                                            if (job5 != null) {
                                                Job.DefaultImpls.cancel$default(job5, (CancellationException) null, 1, (Object) null);
                                            }
                                            yVar.f11172t = null;
                                            yVar.a();
                                            int currentItem2 = viewPager2.getCurrentItem() + 1;
                                            Job job6 = yVar.f11174v;
                                            if (!(job6 != null && job6.isActive())) {
                                                Job job7 = yVar.f11170r;
                                                if (job7 != null && job7.isActive()) {
                                                    z10 = true;
                                                }
                                                if (!z10) {
                                                    fd.d dVar = yVar.w;
                                                    if (dVar == null) {
                                                        gi.k.Z("stackedWidgetDragCallback");
                                                        throw null;
                                                    }
                                                    if (currentItem2 < ((fd.h) dVar).f11065o.size() - 1 && !viewPager2.f3611t.f24624b.f24649m && viewPager2.getScrollState() == 0) {
                                                        yVar.f11174v = BuildersKt__Builders_commonKt.launch$default(yVar.f11162j, null, null, new fd.s(yVar, viewPager2.getCurrentItem(), currentItem2, null), 3, null);
                                                    }
                                                }
                                            }
                                        } else {
                                            yVar.a();
                                            yVar.b();
                                            Job job8 = yVar.f11172t;
                                            if (job8 != null) {
                                                Job.DefaultImpls.cancel$default(job8, (CancellationException) null, 1, (Object) null);
                                            }
                                            yVar.f11172t = null;
                                            Job job9 = yVar.f11170r;
                                            if (job9 != null) {
                                                Job.DefaultImpls.cancel$default(job9, (CancellationException) null, 1, (Object) null);
                                            }
                                            yVar.f11170r = null;
                                        }
                                    }
                                }
                            }
                            break;
                        case 3:
                            LogTagBuildersKt.info(yVar, "Id=" + stackedWidgetViewModel.f7145r + " ACTION_DROP - from: " + dragInfo.getFromType().getFromState() + ", id: " + dragInfo.getFromType().getFromId());
                            if (yVar.f11172t != null) {
                                Object localState3 = dragEvent.getLocalState();
                                DragInfo dragInfo3 = localState3 instanceof DragInfo ? (DragInfo) localState3 : null;
                                if (dragInfo3 != null) {
                                    BuildersKt__Builders_commonKt.launch$default(yVar.f11162j, null, null, new fd.o(yVar, dragInfo3, null), 3, null);
                                }
                            } else {
                                BaseItem item = dragInfo.getDragItems().get(0).getItem();
                                gi.k.m(item, "tempItem");
                                for (cd.e eVar4 : stackedWidgetViewModel.f7150x) {
                                    cd.f fVar = eVar4.f4532a;
                                    if (fVar.f4543o && fVar.f4535e == item.getId()) {
                                        StringBuilder sbF = androidx.appcompat.widget.b3.f("Id=", stackedWidgetViewModel.f7145r, " updateTempChild - ");
                                        cd.f fVar2 = eVar4.f4532a;
                                        sbF.append(fVar2);
                                        LogTagBuildersKt.info(stackedWidgetViewModel, sbF.toString());
                                        ((ad.e) stackedWidgetViewModel.f7129h).c(fVar2, stackedWidgetViewModel.f7145r);
                                        View view5 = eVar4.f4533b;
                                        if (view5 != null) {
                                            view5.setOnLongClickListener(null);
                                        }
                                        fVar2.f4543o = false;
                                    }
                                }
                                Object localState4 = dragEvent.getLocalState();
                                DragInfo dragInfo4 = localState4 instanceof DragInfo ? (DragInfo) localState4 : null;
                                if (dragInfo4 != null && (view3 = dragInfo4.getDragItems().get(0).getView()) != null) {
                                    BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(viewPager2), null, null, new fd.n(dragInfo4, view3, dragEvent, null), 3, null);
                                }
                            }
                            if (dragInfo.getFromType().from(HomeScreen.StackedWidgetEdit.INSTANCE) && !dragInfo.getFromType().from(stackedWidgetViewModel.f7145r)) {
                                dragInfo.getDropCallback().invoke(DropTarget.StackedWidgetEdit.INSTANCE, dragInfo);
                            }
                            break;
                        case 4:
                            LogTagBuildersKt.info(yVar, "ACTION_DRAG_ENDED");
                            stackedWidgetEditTabLayout.setIndicatorClickable(true);
                            if (yVar.f11172t == null && yVar.c() && !yVar.d() && (i6 = yVar.f11175x) != -1) {
                                fd.d dVar2 = yVar.w;
                                if (dVar2 == null) {
                                    gi.k.Z("stackedWidgetDragCallback");
                                    throw null;
                                }
                                int currentItem3 = viewPager2.getCurrentItem();
                                fd.h hVar = (fd.h) dVar2;
                                if (i6 != currentItem3 && currentItem3 != hVar.f11065o.size() - 1) {
                                    LogTagBuildersKt.info(hVar, "onItemChangeFinished from=" + i6 + " to=" + currentItem3);
                                    StackedWidgetViewModel stackedWidgetViewModel2 = hVar.f11061k;
                                    if (i6 != currentItem3) {
                                        ArrayList arrayList = stackedWidgetViewModel2.w;
                                        if (i6 < arrayList.size() && currentItem3 < arrayList.size()) {
                                            LogTagBuildersKt.info(stackedWidgetViewModel2, "changeWidget from=" + i6 + " to=" + currentItem3);
                                            if (i6 > currentItem3) {
                                                i11 = i6;
                                                i10 = currentItem3;
                                            } else {
                                                i10 = i6;
                                                i11 = currentItem3;
                                            }
                                            Object obj2 = arrayList.get(i6);
                                            gi.k.l(obj2, "_childItems[fromPosition]");
                                            MutableLiveData mutableLiveData = stackedWidgetViewModel2.W;
                                            mutableLiveData.setValue(Boolean.TRUE);
                                            arrayList.remove(i6);
                                            arrayList.add(currentItem3, (cd.e) obj2);
                                            if (i10 <= i11) {
                                                while (true) {
                                                    ((cd.e) arrayList.get(i10)).f4532a.f4541m = i10;
                                                    ((ad.e) stackedWidgetViewModel2.f7129h).c(((cd.e) arrayList.get(i10)).f4532a, stackedWidgetViewModel2.f7145r);
                                                    if (i10 != i11) {
                                                        i10++;
                                                    }
                                                }
                                            }
                                            mutableLiveData.setValue(Boolean.FALSE);
                                            SALogging.insertEventLog$default(stackedWidgetViewModel2.f7139m, stackedWidgetViewModel2.f7126e, SALogging.Constants.Screen.EDIT_STACKED_WIDGETS, SALogging.Constants.Event.STACKED_WIDGET_REORDERING, 0L, null, null, 56, null);
                                        }
                                    } else {
                                        stackedWidgetViewModel2.getClass();
                                    }
                                }
                            }
                            Job job10 = yVar.f11171s;
                            if (job10 != null) {
                                Job.DefaultImpls.cancel$default(job10, (CancellationException) null, 1, (Object) null);
                            }
                            yVar.f11171s = null;
                            yVar.a();
                            yVar.b();
                            Job job11 = yVar.f11172t;
                            if (job11 != null) {
                                Job.DefaultImpls.cancel$default(job11, (CancellationException) null, 1, (Object) null);
                            }
                            yVar.f11172t = null;
                            Job job12 = yVar.f11170r;
                            if (job12 != null) {
                                Job.DefaultImpls.cancel$default(job12, (CancellationException) null, 1, (Object) null);
                            }
                            yVar.f11170r = null;
                            View view6 = dragInfo.getDragItems().get(0).getView();
                            if (view6 != null) {
                                view6.setVisibility(0);
                            }
                            fd.d dVar3 = yVar.w;
                            if (dVar3 == null) {
                                gi.k.Z("stackedWidgetDragCallback");
                                throw null;
                            }
                            StackedWidgetViewModel stackedWidgetViewModel3 = ((fd.h) dVar3).f11061k;
                            stackedWidgetViewModel3.f0 = false;
                            stackedWidgetViewModel3.d(true);
                            stackedWidgetViewModel3.f7140m0 = null;
                            stackedWidgetViewModel3.f7128g0 = false;
                            yVar.f11175x = -1;
                            break;
                            break;
                        case 5:
                            LogTagBuildersKt.info(yVar, "ACTION_DRAG_ENTERED");
                            stackedWidgetEditTabLayout.setIndicatorClickable(false);
                            fd.d dVar4 = yVar.w;
                            if (dVar4 == null) {
                                gi.k.Z("stackedWidgetDragCallback");
                                throw null;
                            }
                            StackedWidgetViewModel stackedWidgetViewModel4 = ((fd.h) dVar4).f11061k;
                            stackedWidgetViewModel4.f0 = true;
                            stackedWidgetViewModel4.d(false);
                            if (dragEvent.getLocalState() instanceof DragInfo) {
                                Object localState5 = dragEvent.getLocalState();
                                gi.k.k(localState5, "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo");
                                DragInfo dragInfo5 = (DragInfo) localState5;
                                if (yVar.f11175x == -1) {
                                    int currentItem4 = viewPager2.getCurrentItem() + 1;
                                    yVar.f11175x = currentItem4;
                                    LogTagBuildersKt.info(yVar, "Drag entered at " + currentItem4);
                                    View view7 = dragInfo5.getDragItems().get(0).getView();
                                    if (view7 != null) {
                                        view7.setVisibility(4);
                                    }
                                    fd.d dVar5 = yVar.w;
                                    if (dVar5 == null) {
                                        gi.k.Z("stackedWidgetDragCallback");
                                        throw null;
                                    }
                                    ((fd.h) dVar5).f11061k.f7128g0 = true;
                                } else {
                                    yVar.f11171s = BuildersKt__Builders_commonKt.launch$default(yVar.f11162j, null, null, new fd.p(yVar, null), 3, null);
                                }
                            }
                            break;
                            break;
                        case 6:
                            LogTagBuildersKt.info(yVar, "ACTION_DRAG_EXITED");
                            stackedWidgetEditTabLayout.setIndicatorClickable(true);
                            fd.d dVar6 = yVar.w;
                            if (dVar6 == null) {
                                gi.k.Z("stackedWidgetDragCallback");
                                throw null;
                            }
                            StackedWidgetViewModel stackedWidgetViewModel5 = ((fd.h) dVar6).f11061k;
                            stackedWidgetViewModel5.f0 = false;
                            stackedWidgetViewModel5.f7128g0 = false;
                            LogTagBuildersKt.info(yVar, "Id=" + stackedWidgetViewModel.f7145r + ", item removed position=" + yVar.f11175x);
                            fd.d dVar7 = yVar.w;
                            if (dVar7 == null) {
                                gi.k.Z("stackedWidgetDragCallback");
                                throw null;
                            }
                            int i13 = yVar.f11175x;
                            StackedWidgetViewModel stackedWidgetViewModel6 = ((fd.h) dVar7).f11061k;
                            stackedWidgetViewModel6.getClass();
                            LogTagBuildersKt.info(stackedWidgetViewModel6, "onItemDragOut - rank: " + i13);
                            if (gi.k.d(stackedWidgetViewModel6.f7147t, HomeScreen.StackedWidgetEdit.INSTANCE)) {
                                LogTagBuildersKt.info(stackedWidgetViewModel6, "fail Item Drag out. currentState is StackedWidgetEdit");
                            } else {
                                MutableLiveData mutableLiveData2 = stackedWidgetViewModel6.C;
                                mutableLiveData2.setValue(Boolean.FALSE);
                                stackedWidgetViewModel6.t(i13);
                                mutableLiveData2.setValue(Boolean.TRUE);
                                SALogging.insertEventLog$default(stackedWidgetViewModel6.f7139m, stackedWidgetViewModel6.f7126e, SALogging.Constants.Screen.EDIT_STACKED_WIDGETS, SALogging.Constants.Event.STACKED_WIDGET_DELETEWIDGET, 0L, "2", null, 40, null);
                            }
                            if (dragInfo.from(HomeScreen.Normal.INSTANCE) && (view4 = dragInfo.getDragItems().get(0).getView()) != null) {
                                ViewExtensionKt.removeFromParent(view4);
                            }
                            break;
                            break;
                    }
                }
                return true;
            default:
                return ((DragContainer) obj).lambda$new$0(view, dragEvent);
        }
    }
}
