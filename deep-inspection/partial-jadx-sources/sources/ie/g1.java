package ie;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.util.TypedValue;
import android.view.animation.LinearInterpolator;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.recyclerview.widget.t2;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.util.SplitBounds;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class g1 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14364e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q1 f14365h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g1(q1 q1Var, int i6) {
        super(1);
        this.f14364e = i6;
        this.f14365h = q1Var;
    }

    public final void a(Boolean bool) {
        int i6 = this.f14364e;
        float f10 = 0.0f;
        q1 q1Var = this.f14365h;
        switch (i6) {
            case 0:
                TaskListViewModel taskListViewModelG = q1Var.g();
                Context context = q1Var.getContext();
                taskListViewModelG.getClass();
                gi.k.m(context, "context");
                Resources resources = context.getResources();
                if (gi.k.d(taskListViewModelG.f7338q0.getValue(), Boolean.TRUE)) {
                    TypedValue typedValue = new TypedValue();
                    resources.getValue(R.integer.mini_mode_top_margin, typedValue, true);
                    f10 = typedValue.getFloat();
                }
                MutableLiveData mutableLiveData = taskListViewModelG.f7344t0;
                TypedValue typedValue2 = new TypedValue();
                resources.getValue(R.integer.empty_message_top_margin, typedValue2, true);
                mutableLiveData.setValue(Float.valueOf(typedValue2.getFloat() + f10));
                return;
            case 3:
                LogTagBuildersKt.info(q1Var, "emptyMessageEnabled : " + bool + " " + q1Var.g().f7312a0);
                if (q1Var.g().f7312a0 == 3) {
                    q1.b(q1Var);
                }
                gi.k.l(bool, "it");
                if (bool.booleanValue() && q1Var.g().f7312a0 == 0) {
                    q1Var.d().c();
                    return;
                }
                return;
            default:
                f fVar = q1Var.B;
                if (fVar == null) {
                    gi.k.Z("recentsView");
                    throw null;
                }
                boolean z2 = !bool.booleanValue();
                LogTagBuildersKt.info(fVar, "startPropertyOnTaskAnimation, needAnim = " + z2);
                if (!z2) {
                    fVar.getTaskListViewModel().v(0.0f);
                    return;
                }
                ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(1.0f, 0.0f);
                valueAnimatorOfFloat.addUpdateListener(new a7.g(10, fVar));
                valueAnimatorOfFloat.addListener(new m6.s(13, fVar));
                valueAnimatorOfFloat.setDuration(120L);
                valueAnimatorOfFloat.setInterpolator(new LinearInterpolator());
                valueAnimatorOfFloat.start();
                return;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        Task task;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f14364e;
        int i10 = 0;
        q1 q1Var = this.f14365h;
        switch (i6) {
            case 0:
                a((Boolean) obj);
                return nVar;
            case 1:
                Integer num = (Integer) obj;
                f fVar = q1Var.B;
                if (fVar == null) {
                    gi.k.Z("recentsView");
                    throw null;
                }
                gi.k.l(num, "it");
                int iIntValue = num.intValue();
                androidx.recyclerview.widget.k1 adapter = fVar.getAdapter();
                gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskAdapter");
                u0 u0Var = (u0) adapter;
                int iA = u0Var.a(iIntValue);
                if (iA == -1) {
                    LogTagBuildersKt.info(fVar, "INVALID_TASK_POSITION " + iIntValue);
                } else {
                    TaskView taskViewM = fVar.m(iIntValue);
                    if (taskViewM == null) {
                        LogTagBuildersKt.warn(fVar, "no targetView to remove " + iIntValue);
                    } else {
                        ArrayList arrayList = u0Var.f14494o;
                        if (((ee.b) arrayList.get(iA)).f9705a.size() > 1) {
                            LogTagBuildersKt.info(fVar, "removeTaskOnSplit " + iIntValue);
                            t2 childViewHolder = fVar.getChildViewHolder(taskViewM);
                            gi.k.k(childViewHolder, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.viewholder.TaskViewHolder");
                            se.r rVar = (se.r) childViewHolder;
                            LogTagBuildersKt.info(u0Var, "removeTaskOnSplit: " + iA);
                            ee.b bVar = (ee.b) arrayList.get(iA);
                            ArrayList arrayList2 = new ArrayList();
                            List list = bVar.f9705a;
                            ArrayList arrayList3 = new ArrayList();
                            for (Object obj2 : list) {
                                if (!(((Task) obj2).key.f4893id == iIntValue)) {
                                    arrayList3.add(obj2);
                                }
                            }
                            arrayList2.addAll(arrayList3);
                            arrayList.set(iA, new ee.b(arrayList2, new SplitBounds(0, 1, null), bVar.f9707c, bVar.f9708d, bVar.f9709e));
                            ee.b bVar2 = (ee.b) arrayList.get(iA);
                            TaskListViewModel taskListViewModel = u0Var.f14487h;
                            taskListViewModel.getClass();
                            gi.k.m(bVar2, "taskData");
                            taskListViewModel.x(((Task) bVar2.f9705a.get(0)).key.f4893id);
                            taskListViewModel.F.set(iA, bVar2);
                            List list2 = (List) taskListViewModel.f7341s.getValue();
                            if (list2 != null) {
                                list2.set(iA, bVar2);
                            }
                            taskListViewModel.y();
                            u0Var.onViewDetachedFromWindow(rVar);
                            u0Var.onViewAttachedToWindow(rVar);
                            rVar.itemView.requestLayout();
                        } else {
                            LogTagBuildersKt.info(fVar, "onTaskRemoved " + iIntValue);
                            TaskListViewModel taskListViewModel2 = fVar.getTaskListViewModel();
                            List list3 = (List) taskListViewModel2.f().getValue();
                            if (list3 != null) {
                                Iterator it = list3.iterator();
                                while (true) {
                                    if (it.hasNext()) {
                                        Iterator it2 = ((ee.b) it.next()).f9705a.iterator();
                                        while (true) {
                                            if (it2.hasNext()) {
                                                task = (Task) it2.next();
                                                if (task.key.f4893id == iIntValue) {
                                                }
                                            }
                                        }
                                    } else {
                                        LogTagBuildersKt.info(taskListViewModel2, "Can't get task by taskId: " + iIntValue);
                                        task = null;
                                    }
                                }
                            } else {
                                LogTagBuildersKt.info(taskListViewModel2, "Can't get task by taskId: " + iIntValue);
                                task = null;
                            }
                            if (task != null) {
                                TaskListViewModel taskListViewModel3 = fVar.getTaskListViewModel();
                                Task.TaskKey taskKey = task.key;
                                gi.k.l(taskKey, "task.key");
                                a aVar = new a(fVar, taskViewM, iIntValue, i10);
                                taskListViewModel3.getClass();
                                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(taskListViewModel3), taskListViewModel3.f7331n, null, new ue.e0(taskKey, taskListViewModel3, aVar, null), 2, null);
                            }
                        }
                    }
                }
                return nVar;
            case 2:
                List list4 = (List) obj;
                gi.k.l(list4, "taskData");
                ArrayList arrayListD = q1Var.g().d(list4);
                LogTagBuildersKt.info(q1Var, "applyLoadPlans() => tasks: " + list4.size() + " / " + arrayListD.size());
                u0 u0VarF = q1Var.f();
                u0VarF.getClass();
                ArrayList arrayList4 = u0VarF.f14494o;
                arrayList4.clear();
                arrayList4.addAll(arrayListD);
                q1Var.f().notifyDataSetChanged();
                if (q1Var.f().f14486e == 2) {
                    androidx.recyclerview.widget.x1 x1Var = q1Var.D;
                    if (x1Var == null) {
                        gi.k.Z("layoutManager");
                        throw null;
                    }
                    x1Var.w0(0);
                }
                if (list4.isEmpty() && q1Var.g().f7312a0 == 1 && gi.k.d(q1Var.g().W.getValue(), Boolean.TRUE)) {
                    q1.c(q1Var);
                }
                u0 u0VarF2 = q1Var.f();
                f fVar2 = q1Var.B;
                if (fVar2 == null) {
                    gi.k.Z("recentsView");
                    throw null;
                }
                int enterAnimPrepareTaskCount = fVar2.getEnterAnimPrepareTaskCount();
                f fVar3 = q1Var.B;
                if (fVar3 == null) {
                    gi.k.Z("recentsView");
                    throw null;
                }
                int firstBindingCompleteTaskCount = fVar3.getFirstBindingCompleteTaskCount();
                w0 w0Var = new w0(1, q1Var);
                w0 w0Var2 = new w0(2, q1Var);
                u0VarF2.getClass();
                u0VarF2.f14498s = enterAnimPrepareTaskCount;
                u0VarF2.f14499t = firstBindingCompleteTaskCount;
                u0VarF2.f14500u = w0Var;
                u0VarF2.f14501v = w0Var2;
                return nVar;
            case 3:
                a((Boolean) obj);
                return nVar;
            default:
                a((Boolean) obj);
                return nVar;
        }
    }
}
