package r3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import hc.s2;
import ie.u0;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import ue.n0;
import ue.o0;
import ue.v0;

/* JADX INFO: loaded from: classes.dex */
public final class o extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21150e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f21151h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f21152i;

    public /* synthetic */ o(int i6, Object obj, Object obj2) {
        this.f21150e = i6;
        this.f21152i = obj;
        this.f21151h = obj2;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f21150e) {
            case 5:
                super.onAnimationCancel(animator);
                break;
            default:
                super.onAnimationCancel(animator);
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f21150e;
        Object obj = this.f21152i;
        Object obj2 = this.f21151h;
        switch (i6) {
            case 0:
                ((androidx.collection.b) obj2).remove(animator);
                ((r) obj).f21170s.remove(animator);
                break;
            case 1:
            default:
                super.onAnimationEnd(animator);
                ((View) obj2).setVisibility(4);
                break;
            case 2:
                gi.k.m(animator, "animation");
                ((s2) obj2).d((t2) obj);
                break;
            case 3:
                gi.k.m(animator, "animation");
                ((um.a) obj2).mo181invoke();
                break;
            case 4:
                gi.k.m(animator, "animation");
                u0 u0Var = (u0) obj2;
                TaskListViewModel taskListViewModel = u0Var.f14487h;
                taskListViewModel.getClass();
                LogTagBuildersKt.info(taskListViewModel, "removeAllTask");
                ArrayList arrayList = taskListViewModel.F;
                v0 v0Var = taskListViewModel.U;
                if (v0Var.f(arrayList) == 0) {
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(taskListViewModel), taskListViewModel.f7331n, null, new n0(taskListViewModel, null), 2, null);
                } else {
                    MutableLiveData mutableLiveData = taskListViewModel.f7341s;
                    List list = (List) mutableLiveData.getValue();
                    if (list != null) {
                        Iterator it = list.iterator();
                        while (it.hasNext()) {
                            List list2 = ((ee.b) it.next()).f9705a;
                            if (!v0Var.a(list2)) {
                                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(taskListViewModel), taskListViewModel.f7331n, null, new o0(list2, taskListViewModel, null), 2, null);
                            }
                        }
                    }
                    List list3 = (List) mutableLiveData.getValue();
                    if (list3 != null) {
                        list3.removeIf(new com.honeyspace.ui.common.widget.d(28, jc.c0.A));
                        taskListViewModel.u(list3, false);
                    }
                }
                u0Var.f14494o.clear();
                u0Var.notifyDataSetChanged();
                ((um.a) obj).mo181invoke();
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        int i6 = this.f21150e;
        Object obj = this.f21152i;
        switch (i6) {
            case 0:
                ((r) obj).f21170s.add(animator);
                break;
            case 1:
            default:
                super.onAnimationStart(animator);
                break;
            case 2:
                gi.k.m(animator, "animation");
                break;
            case 3:
                gi.k.m(animator, "animation");
                ie.n0 n0Var = (ie.n0) obj;
                LogTagBuildersKt.info(n0Var, "enteringAnimator start");
                n0Var.setAlpha(1.0f);
                break;
        }
    }

    public /* synthetic */ o(Object obj, Object obj2, int i6) {
        this.f21150e = i6;
        this.f21151h = obj;
        this.f21152i = obj2;
    }
}
