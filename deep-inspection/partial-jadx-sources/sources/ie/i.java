package ie;

import android.content.Context;
import android.view.View;
import androidx.lifecycle.ViewModelKt;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BooleanExtensionKt;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.GestureEvent;
import com.honeyspace.sdk.source.entity.GestureTaskListViewAppeared;
import com.honeyspace.sdk.source.entity.InitBeforeEnter;
import com.honeyspace.sdk.source.entity.InitEnterWithGesture;
import com.honeyspace.sdk.source.entity.RecentsAnimationCanceled;
import com.honeyspace.sdk.source.entity.RecentsAnimationFinished;
import com.honeyspace.sdk.source.entity.RequestTaskViewPositions;
import com.honeyspace.sdk.source.entity.ScreenshotTask;
import com.honeyspace.sdk.source.entity.ToggleHomeToRecents;
import com.honeyspace.ui.common.wrapper.RoleManagerWrapper;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ n f14375e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f14376h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f14377i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ o f14378j;

    public i(n nVar, TaskListViewModel taskListViewModel, TaskViewModel taskViewModel, o oVar) {
        this.f14375e = nVar;
        this.f14376h = taskListViewModel;
        this.f14377i = taskViewModel;
        this.f14378j = oVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final Object emit(GestureEvent gestureEvent, Continuation continuation) {
        h hVar;
        if (continuation instanceof h) {
            hVar = (h) continuation;
            int i6 = hVar.f14369j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                hVar.f14369j = i6 - Integer.MIN_VALUE;
            } else {
                hVar = new h(this, continuation);
            }
        } else {
            hVar = new h(this, continuation);
        }
        Object obj = hVar.f14367h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = hVar.f14369j;
        mm.n nVar = mm.n.f17980a;
        boolean z2 = false;
        int i11 = 0;
        z2 = false;
        if (i10 == 0) {
            uh.a.l0(obj);
            boolean z3 = gestureEvent instanceof ToggleHomeToRecents;
            n nVar2 = this.f14375e;
            if (z3) {
                LogTagBuildersKt.info(nVar2, "send OverviewToggleOnHomeTop");
                MutableSharedFlow event = HoneySharedDataKt.getEvent(nVar2.a().getHoneySharedData(), "OverviewToggleOnHomeTop");
                if (event != null) {
                    hVar.f14366e = this;
                    hVar.f14369j = 1;
                    if (event.emit(nVar, hVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                boolean z9 = gestureEvent instanceof ScreenshotTask;
                TaskViewModel taskViewModel = this.f14377i;
                o oVar = this.f14378j;
                if (z9) {
                    ScreenshotTask screenshotTask = (ScreenshotTask) gestureEvent;
                    if (screenshotTask.isPreloadData()) {
                        taskViewModel.f7372x.add(gestureEvent);
                        ((u) oVar).i(screenshotTask.getThumbnailDataList(), screenshotTask.getTaskIdList(), f9.y1.D);
                    } else {
                        ((u) oVar).i(screenshotTask.getThumbnailDataList(), screenshotTask.getTaskIdList(), new hc.c(19, nVar2));
                    }
                } else {
                    boolean z10 = gestureEvent instanceof InitBeforeEnter;
                    TaskListViewModel taskListViewModel = this.f14376h;
                    if (z10) {
                        InitBeforeEnter initBeforeEnter = (InitBeforeEnter) gestureEvent;
                        boolean homeIsOnTop = initBeforeEnter.getHomeIsOnTop();
                        taskListViewModel.getClass();
                        LogTagBuildersKt.info(taskListViewModel, "updateHomeIsOnTop: " + homeIsOnTop);
                        taskListViewModel.V.setValue(Boolean.valueOf(homeIsOnTop));
                        List<Object> taskList = initBeforeEnter.getTaskList();
                        u uVar = (u) oVar;
                        f fVar = uVar.f14482m;
                        if (fVar == null) {
                            gi.k.Z("rv");
                            throw null;
                        }
                        LogTagBuildersKt.info(uVar, "loadTaskList() childCount: " + fVar.getChildCount());
                        f fVar2 = uVar.f14482m;
                        if (fVar2 == null) {
                            gi.k.Z("rv");
                            throw null;
                        }
                        if (fVar2.getChildCount() > 0) {
                            f fVar3 = uVar.f14482m;
                            if (fVar3 == null) {
                                gi.k.Z("rv");
                                throw null;
                            }
                            fVar3.scrollToPosition(0);
                        }
                        f fVar4 = uVar.f14482m;
                        if (fVar4 == null) {
                            gi.k.Z("rv");
                            throw null;
                        }
                        fVar4.b(0.0f);
                        TaskListViewModel taskListViewModel2 = uVar.f14483n;
                        if (taskListViewModel2 == null) {
                            gi.k.Z("viewModel");
                            throw null;
                        }
                        TaskListViewModel.l(taskListViewModel2, taskList, 0, 2);
                        boolean requestFocus = initBeforeEnter.getRequestFocus();
                        TaskListViewModel taskListViewModel3 = uVar.f14483n;
                        if (taskListViewModel3 == null) {
                            gi.k.Z("viewModel");
                            throw null;
                        }
                        taskListViewModel3.f7317e0 = requestFocus;
                        if (initBeforeEnter.isEnterFromHomeQuickSwitch()) {
                            uVar.e();
                        }
                        if (!initBeforeEnter.getFromSettings()) {
                            i11 = initBeforeEnter.isToggle() ? 1 : initBeforeEnter.isEnterFromHomeQuickSwitch() ? 3 : 2;
                        }
                        uVar.h(i11);
                        TaskListViewModel taskListViewModel4 = uVar.f14483n;
                        if (taskListViewModel4 == null) {
                            gi.k.Z("viewModel");
                            throw null;
                        }
                        taskListViewModel4.f7348v0 = -1;
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(taskListViewModel4), taskListViewModel4.f7331n, null, new ue.m0(taskListViewModel4, null), 2, null);
                    } else if (gestureEvent instanceof InitEnterWithGesture) {
                        u uVar2 = (u) oVar;
                        uVar2.h(2);
                        LogTagBuildersKt.info(nVar2, "Set enter with Gesture " + uVar2.b());
                    } else if (gestureEvent instanceof GestureTaskListViewAppeared) {
                        GestureTaskListViewAppeared gestureTaskListViewAppeared = (GestureTaskListViewAppeared) gestureEvent;
                        if (gestureTaskListViewAppeared.isAppear() && !gestureTaskListViewAppeared.getHomeIsOnTop()) {
                            z2 = true;
                        }
                        taskViewModel.w = z2;
                    } else if (gestureEvent instanceof RequestTaskViewPositions) {
                        RequestTaskViewPositions requestTaskViewPositions = (RequestTaskViewPositions) gestureEvent;
                        int targetTaskAdapterPosition = requestTaskViewPositions.getTargetTaskAdapterPosition();
                        u uVar3 = (u) oVar;
                        f fVar5 = uVar3.f14482m;
                        if (fVar5 == null) {
                            gi.k.Z("rv");
                            throw null;
                        }
                        if (fVar5 instanceof y1) {
                            TaskListViewModel taskListViewModel5 = uVar3.f14483n;
                            if (taskListViewModel5 == null) {
                                gi.k.Z("viewModel");
                                throw null;
                            }
                            taskListViewModel5.f7313b0 = 0;
                        } else {
                            if (uVar3.d() != targetTaskAdapterPosition) {
                                LogTagBuildersKt.info(uVar3, "updateTargetPosition, position has changed " + uVar3.d() + " to " + targetTaskAdapterPosition);
                                uVar3.c().setValue(Boolean.FALSE);
                            }
                            TaskListViewModel taskListViewModel6 = uVar3.f14483n;
                            if (taskListViewModel6 == null) {
                                gi.k.Z("viewModel");
                                throw null;
                            }
                            taskListViewModel6.f7313b0 = targetTaskAdapterPosition;
                        }
                        boolean zIsToggle = requestTaskViewPositions.isToggle();
                        nVar2.getClass();
                        LogTagBuildersKt.info(nVar2, "gotoRecents : " + zIsToggle);
                        if (nVar2.f14416k == null) {
                            gi.k.Z("taskListViewModel");
                            throw null;
                        }
                        TaskListViewModel.h(nVar2.f14412e);
                        o oVar2 = nVar2.f14415j;
                        if (oVar2 == null) {
                            gi.k.Z("recentViewController");
                            throw null;
                        }
                        u uVar4 = (u) oVar2;
                        if (uVar4.b() != 3) {
                            uVar4.f14484o = nVar2.b();
                            uVar4.h(zIsToggle ? 1 : 2);
                        }
                        nVar2.d();
                    } else if (gestureEvent instanceof RecentsAnimationCanceled) {
                        u uVar5 = (u) oVar;
                        LogTagBuildersKt.info(nVar2, "RecentsAnimation has canceled. " + uVar5.b());
                        uVar5.g();
                        taskViewModel.w = false;
                        taskViewModel.f7372x.clear();
                    } else if (gestureEvent instanceof RecentsAnimationFinished) {
                        LogTagBuildersKt.info(nVar2, "RecentsAnimationFinished.");
                        taskViewModel.w = false;
                        taskViewModel.f7372x.clear();
                        if (((List) taskListViewModel.f().getValue()) != null) {
                            u uVar6 = (u) oVar;
                            f fVar6 = uVar6.f14482m;
                            if (fVar6 == null) {
                                gi.k.Z("rv");
                                throw null;
                            }
                            for (View view : k9.a.B(fVar6)) {
                                f fVar7 = uVar6.f14482m;
                                if (fVar7 == null) {
                                    gi.k.Z("rv");
                                    throw null;
                                }
                                t2 childViewHolder = fVar7.getChildViewHolder(view);
                                se.r rVar = childViewHolder instanceof se.r ? (se.r) childViewHolder : null;
                                if (rVar != null) {
                                    BooleanExtensionKt.m62else(rVar.w(), new hc.c(20, rVar));
                                }
                            }
                        }
                    }
                }
            }
            return nVar;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        this = hVar.f14366e;
        uh.a.l0(obj);
        this.f14376h.p(false);
        TaskListViewModel taskListViewModel7 = this.f14376h;
        taskListViewModel7.getClass();
        LogTagBuildersKt.info(taskListViewModel7, "updateHomeIsOnTop: true");
        taskListViewModel7.V.setValue(Boolean.TRUE);
        n nVar3 = this.f14375e;
        nVar3.getClass();
        LogTagBuildersKt.info(nVar3, "prepareToggleRecentsView");
        o oVar3 = nVar3.f14415j;
        if (oVar3 == null) {
            gi.k.Z("recentViewController");
            throw null;
        }
        u uVar7 = (u) oVar3;
        uVar7.h(1);
        uVar7.f14484o = nVar3.b();
        f fVar8 = uVar7.f14482m;
        if (fVar8 == null) {
            gi.k.Z("rv");
            throw null;
        }
        ne.a aVar = fVar8.f14345e;
        if (aVar != null) {
            aVar.e();
        }
        f fVar9 = uVar7.f14482m;
        if (fVar9 == null) {
            gi.k.Z("rv");
            throw null;
        }
        fVar9.scrollToPosition(0);
        uVar7.a(0.0f);
        Context context = nVar3.f14412e;
        TaskListViewModel.h(context);
        taskListViewModel7.m();
        Object[] objArr = new Object[1];
        objArr[0] = RoleManagerWrapper.INSTANCE.isDefaultHome(context) ? "OneUIHome" : "OtherLaunchers";
        gi.k.m(context, "context");
        tf.d dVar = new tf.d(context);
        tf.a aVar2 = new tf.a();
        aVar2.f23049a = "Enter recents";
        aVar2.f23050b = objArr;
        tf.d.a(dVar, aVar2);
        return nVar;
    }
}
