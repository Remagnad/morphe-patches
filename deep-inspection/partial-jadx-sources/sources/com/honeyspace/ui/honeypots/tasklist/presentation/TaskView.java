package com.honeyspace.ui.honeypots.tasklist.presentation;

import android.R;
import android.animation.Animator;
import android.animation.AnimatorSet;
import android.content.ClipData;
import android.content.ClipDescription;
import android.content.Context;
import android.content.Intent;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.util.AttributeSet;
import android.view.ContextThemeWrapper;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import android.widget.Toast;
import androidx.lifecycle.ViewModelKt;
import androidx.recyclerview.widget.k1;
import com.android.systemui.shared.launcher.ClipDescriptionCompat;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.ui.common.taskScene.SceneStateInfo;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import com.honeyspace.ui.common.taskScene.TaskSceneView;
import com.honeyspace.ui.common.util.CoordinateSystem;
import com.honeyspace.ui.common.util.SplitBounds;
import com.honeyspace.ui.common.util.SplitBoundsKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import e2.a;
import ge.b;
import gi.k;
import ie.f0;
import ie.k0;
import ie.s1;
import ie.t1;
import ie.u0;
import ie.u1;
import ie.v0;
import ie.w0;
import ie.x0;
import java.util.ArrayList;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import mm.f;
import mm.n;
import nm.m;
import oe.c;
import qe.l;
import qe.p;
import tf.d;
import ue.m1;

/* JADX INFO: loaded from: classes2.dex */
public class TaskView extends FrameLayout implements LogTag, l {

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final /* synthetic */ int f7292v = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7293e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public TaskSceneView f7294h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public TaskIconView f7295i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public List f7296j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public SplitBounds f7297k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public TaskViewModel f7298l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public c f7299m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f7300n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f7301o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f7302p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f7303q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public float f7304r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f7305s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public float f7306t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public f f7307u;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TaskView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        k.m(context, "context");
        this.f7293e = "TaskView";
        ViewConfiguration viewConfiguration = ViewConfiguration.get(getContext());
        k.l(viewConfiguration, "get(context)");
        this.f7305s = viewConfiguration.getScaledTouchSlop() * viewConfiguration.getScaledTouchSlop();
        Float fValueOf = Float.valueOf(1.0f);
        this.f7306t = 1.0f;
        this.f7307u = new f(fValueOf, fValueOf);
        setOnClickListener(new a(22, this));
        setOnLongClickListener(new s1(this, 0));
        setOnTouchListener(new t1(this, 0));
    }

    public static void a(TaskView taskView, MotionEvent motionEvent) {
        taskView.getClass();
        if (motionEvent.getAction() == 0) {
            taskView.f7301o = motionEvent.getX();
            taskView.f7302p = motionEvent.getY();
        }
        taskView.f7303q = motionEvent.getX();
        taskView.f7304r = motionEvent.getY();
    }

    public static void c(TaskView taskView, boolean z2, boolean z3, Runnable runnable, AnimatorSet animatorSet, int i6) {
        int i10;
        n nVar;
        AnimatorSet enteringAnimatorSet;
        boolean z9 = (i6 & 1) != 0 ? true : z2;
        boolean z10 = (i6 & 2) != 0 ? false : z3;
        Runnable runnable2 = (i6 & 4) != 0 ? null : runnable;
        AnimatorSet animatorSet2 = (i6 & 8) != 0 ? null : animatorSet;
        LogTagBuildersKt.info(taskView, "launchTask : " + taskView.getTasks().size() + ", vm: " + taskView.f7298l);
        if (taskView.f7298l == null) {
            return;
        }
        ie.f recentsView = taskView.getRecentsView();
        if (((recentsView == null || (enteringAnimatorSet = recentsView.getEnteringAnimatorSet()) == null || !enteringAnimatorSet.isRunning()) ? false : true) && TaskSceneExtensionKt.isRunningFreeForm(TaskSceneExtensionKt.getWindowingMode(taskView.getTasks()), taskView.f7300n)) {
            LogTagBuildersKt.info(taskView, "launchTask freeForm animRunning return");
            return;
        }
        SceneStateInfo sceneStateInfo = taskView.getTaskSceneView().getSceneStateInfo();
        float fFloatValue = ((Number) sceneStateInfo.getShrinkCornerRadius().mo181invoke()).floatValue();
        List<RectF> launchSrcBounds = sceneStateInfo.getLaunchSrcBounds();
        SplitBounds splitBounds = taskView.getSplitBounds();
        k.m(launchSrcBounds, "<this>");
        k.m(splitBounds, "splitBounds");
        if (launchSrcBounds.size() >= 3) {
            if (SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 24)) {
                launchSrcBounds = splitBounds.getAppsStackedVertically() ? uh.a.P(launchSrcBounds.get(1), launchSrcBounds.get(2), launchSrcBounds.get(0)) : uh.a.P(launchSrcBounds.get(2), launchSrcBounds.get(1), launchSrcBounds.get(0));
            } else if (SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 48)) {
                launchSrcBounds = uh.a.P(launchSrcBounds.get(0), launchSrcBounds.get(2), launchSrcBounds.get(1));
            } else if (SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 96)) {
                launchSrcBounds = splitBounds.getAppsStackedVertically() ? uh.a.P(launchSrcBounds.get(0), launchSrcBounds.get(2), launchSrcBounds.get(1)) : uh.a.P(launchSrcBounds.get(0), launchSrcBounds.get(1), launchSrcBounds.get(2));
            } else {
                launchSrcBounds = SplitBoundsKt.hasPosition(splitBounds.getCellPosition(), 72) ? uh.a.P(launchSrcBounds.get(0), launchSrcBounds.get(1), launchSrcBounds.get(2)) : m.W0(launchSrcBounds);
            }
        }
        ArrayList arrayList = new ArrayList(cn.n.u0(launchSrcBounds, 10));
        for (RectF rectF : launchSrcBounds) {
            TaskSceneView taskSceneView = taskView.getTaskSceneView();
            View rootView = taskView.getRootView();
            k.l(rootView, "rootView");
            k.m(rectF, "<this>");
            k.m(taskSceneView, "targetView");
            arrayList.add(CoordinateSystem.Companion.getDescendantRectRelativeToSelf(taskSceneView, new float[]{rectF.left, rectF.top, rectF.right, rectF.bottom}, rootView));
        }
        ShellTransition.TaskInfo sideLaunchAnimator = new ShellTransition.TaskInfo().setTargetView((View) taskView).setAnimate(z9).setType(ShellTransition.Type.TASK_LAUNCH).setTask(taskView.getTasks()).setCornerRadius(fFloatValue).setProgressCallback(taskView.getFullscreenProgressHandler()).setThumbnailRect(arrayList).setFreezeTaskList(z10).setEndCallBack(new u1(taskView)).setIsRealSnapshot(!taskView.getTaskViewDelegate().h() || taskView.getTaskSceneView().isRealSnapshot().isEmpty() || taskView.getTaskSceneView().isRealSnapshot().get(0).booleanValue()).setSideLaunchAnimator((Animator) animatorSet2);
        if (TaskSceneExtensionKt.isRunningFreeForm(TaskSceneExtensionKt.getWindowingMode(taskView.getTasks()), taskView.f7300n)) {
            i10 = 1;
            sideLaunchAnimator.setNeedContentsAnimation(true);
        } else {
            i10 = 1;
        }
        if (taskView.getTasks().size() != i10) {
            sideLaunchAnimator = sideLaunchAnimator.setSplitPosition(0).setSplitRatio(taskView.getSplitBounds().getSplitRatio()).setCellPosition(taskView.getSplitBounds().getCellPosition()).setCellRatio(taskView.getSplitBounds().getCellRatio()).setStackedVertically(taskView.getSplitBounds().getAppsStackedVertically());
        }
        TaskViewModel taskViewModel = taskView.f7298l;
        if (taskViewModel != null) {
            if (runnable2 != null) {
                taskViewModel.d(sideLaunchAnimator, runnable2);
                nVar = n.f17980a;
            } else {
                nVar = null;
            }
            if (nVar == null) {
                taskViewModel.d(sideLaunchAnimator, new androidx.emoji2.text.l(sideLaunchAnimator, taskView, 5, taskViewModel));
            }
        }
    }

    private final um.c getFullscreenProgressHandler() {
        TaskViewModel taskViewModel = this.f7298l;
        k.j(taskViewModel);
        taskViewModel.f7364o.updateFullscreenProgress(taskViewModel.f7363n);
        if (!getTaskViewDelegate().h() || TaskSceneExtensionKt.isRunningFreeForm(TaskSceneExtensionKt.getWindowingMode(getTasks()), this.f7300n)) {
            return new f0(3, taskViewModel);
        }
        ie.f recentsView = getRecentsView();
        if (recentsView != null) {
            recentsView.a(this);
        }
        return new f0(2, this);
    }

    public final void b(List list, SplitBounds splitBounds, c cVar, TaskViewModel taskViewModel, boolean z2, List list2) {
        k.m(list, "tasks");
        k.m(splitBounds, "splitBounds");
        k.m(cVar, "taskViewDelegate");
        k.m(taskViewModel, "taskViewModel");
        k.m(list2, "isCoverLauncherTask");
        LogTagBuildersKt.info(this, "bindTaskView, tasks = " + list + ", view: " + this);
        setTasks(list);
        setSplitBounds(splitBounds);
        setTaskViewDelegate(cVar);
        this.f7298l = taskViewModel;
        this.f7300n = z2;
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(taskViewModel), taskViewModel.f7361l, null, new m1(list, taskViewModel, new f0(1, this), null), 2, null);
        getTaskSceneView().bind(list, splitBounds, z2, list2);
        getIconView().setImportantForAccessibility(list.size() > 1 ? 2 : 1);
    }

    /* JADX WARN: Code duplicated, block: B:14:0x002e  */
    /* JADX WARN: Code duplicated, block: B:19:0x0047  */
    /* JADX WARN: Code duplicated, block: B:41:0x00e5  */
    public final boolean d(View view) {
        boolean z2;
        boolean z3;
        boolean z9;
        k.m(view, "view");
        ViewParent parent = getParent();
        k.k(parent, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.ScrollListener");
        int i6 = 2;
        if (((ie.f) ((k0) parent)).f14352n) {
            z2 = false;
        } else {
            ie.f recentsView = getRecentsView();
            if (recentsView == null) {
                z9 = false;
            } else {
                p pVar = recentsView.f14350l;
                if (pVar != null && pVar.f20924r == 2) {
                    z9 = false;
                } else {
                    z9 = true;
                }
            }
            if (z9) {
                float f10 = this.f7301o - this.f7303q;
                float f11 = this.f7302p - this.f7304r;
                if ((f11 * f11) + (f10 * f10) <= this.f7305s) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            } else {
                z2 = false;
            }
        }
        if (!z2) {
            return false;
        }
        if (getTasks().size() > 1) {
            Toast.makeText(new ContextThemeWrapper(getContext(), R.style.Theme.DeviceDefault.Light), getContext().getResources().getString(com.sec.android.app.launcher.R.string.cant_use_an_app_pair_to_create_a_multi_window_view_tpop), 0).show();
            return false;
        }
        ie.f recentsView2 = getRecentsView();
        if (recentsView2 != null) {
            TaskIconView iconView = getIconView();
            Task task = getTasks().get(0);
            k.m(iconView, "iconView");
            k.m(task, "task");
            x0 x0Var = recentsView2.f14354p;
            x0Var.getClass();
            w0 w0Var = new w0(0, x0Var);
            Context context = x0Var.f14517e;
            if (b.d(task, context, w0Var)) {
                v0 v0Var = x0Var.f14518h;
                ie.f fVar = (ie.f) v0Var;
                fVar.getClass();
                if (fVar.getRunningTaskId() == -1 || k.d(fVar.getRunningTaskView(), this)) {
                    z3 = false;
                } else {
                    k1 adapter = fVar.getAdapter();
                    k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskAdapter");
                    if (((ee.b) ((u0) adapter).f14494o.get(0)).f9705a.size() > 1) {
                        z3 = false;
                    } else {
                        z3 = true;
                    }
                }
                Intent intent = new Intent();
                if (z3) {
                    intent.putExtra(ClipDescriptionCompat.EXTRA_DND_RECENT_TOP_TASK_ID, fVar.getRunningTaskId());
                } else {
                    intent.setComponent(task.getTopComponent());
                }
                intent.putExtra(ClipDescriptionCompat.EXTRA_TASK_ID, task.key.f4893id);
                intent.putExtra("android.intent.extra.USER", UserHandleWrapper.INSTANCE.getUserHandle(task.key.userId));
                if (iconView.startDragAndDrop(new ClipData(new ClipDescription(task.titleDescription, new String[]{ClipDescriptionCompat.MIMETYPE_APPLICATION_TASK}), new ClipData.Item(intent)), new ob.a(iconView, i6), null, 3146496)) {
                    v0Var.c(z3);
                    LogTagBuildersKt.info(x0Var, "TaskView drag started : " + task.topActivity + ", canLaunchRunningTask: " + z3);
                    d dVar = new d(context);
                    tf.a aVar = new tf.a();
                    aVar.f23049a = "Long press and Make MW";
                    d.a(dVar, aVar);
                }
            }
        }
        return false;
    }

    public final TaskIconView getIconView() {
        TaskIconView taskIconView = this.f7295i;
        if (taskIconView != null) {
            return taskIconView;
        }
        k.Z("iconView");
        throw null;
    }

    public final f getLaunchScale() {
        return this.f7307u;
    }

    public final ie.f getRecentsView() {
        ViewParent parent = getParent();
        if (parent instanceof ie.f) {
            return (ie.f) parent;
        }
        return null;
    }

    public float getScrollScale() {
        return this.f7306t;
    }

    public final SplitBounds getSplitBounds() {
        SplitBounds splitBounds = this.f7297k;
        if (splitBounds != null) {
            return splitBounds;
        }
        k.Z("splitBounds");
        throw null;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7293e;
    }

    public final c getTaskViewDelegate() {
        c cVar = this.f7299m;
        if (cVar != null) {
            return cVar;
        }
        k.Z("taskViewDelegate");
        throw null;
    }

    public final List<Task> getTasks() {
        List<Task> list = this.f7296j;
        if (list != null) {
            return list;
        }
        k.Z("tasks");
        throw null;
    }

    public final TaskViewModel getViewModel() {
        return this.f7298l;
    }

    @Override // android.view.View
    public final boolean hasOverlappingRendering() {
        return false;
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        View viewFindViewById = findViewById(com.sec.android.app.launcher.R.id.task_scene);
        k.l(viewFindViewById, "findViewById(R.id.task_scene)");
        setTaskSceneView((TaskSceneView) viewFindViewById);
        View viewFindViewById2 = findViewById(com.sec.android.app.launcher.R.id.icon);
        k.l(viewFindViewById2, "findViewById(R.id.icon)");
        setIconView((TaskIconView) viewFindViewById2);
        getIconView().setOnLongClickListener(new s1(this, 1));
        getIconView().setOnTouchListener(new t1(this, 1));
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        if (accessibilityNodeInfo != null) {
            accessibilityNodeInfo.addAction(new AccessibilityNodeInfo.AccessibilityAction(com.sec.android.app.launcher.R.string.accessibility_close, getContext().getText(com.sec.android.app.launcher.R.string.accessibility_close)));
        }
    }

    @Override // android.view.View
    public final boolean performAccessibilityAction(int i6, Bundle bundle) {
        if (i6 != com.sec.android.app.launcher.R.string.accessibility_close || !(!getTasks().isEmpty())) {
            return super.performAccessibilityAction(i6, bundle);
        }
        ie.f recentsView = getRecentsView();
        if (recentsView != null) {
            recentsView.i(this, getTasks().get(0).key.f4893id, true);
        }
        return true;
    }

    public final void setIconData(Drawable drawable) {
        k.m(drawable, ParserConstants.ATTR_ICON);
        getIconView().setIconData(drawable);
    }

    public final void setIconView(TaskIconView taskIconView) {
        k.m(taskIconView, "<set-?>");
        this.f7295i = taskIconView;
    }

    public final void setLaunchScale(f fVar) {
        k.m(fVar, "value");
        this.f7307u = fVar;
        setScaleX(((Number) fVar.f17966e).floatValue() * getScrollScale());
        setScaleY(((Number) fVar.f17967h).floatValue() * getScrollScale());
        getTaskSceneView().invalidate();
    }

    public void setScrollScale(float f10) {
        this.f7306t = f10;
        setScaleX(((Number) this.f7307u.f17966e).floatValue() * f10);
        setScaleY(((Number) this.f7307u.f17967h).floatValue() * f10);
    }

    public final void setSizeLayoutParams(RectF rectF) {
        k.m(rectF, "taskViewSize");
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (layoutParams != null) {
            layoutParams.width = (int) rectF.width();
            layoutParams.height = (int) rectF.height();
            setLayoutParams(layoutParams);
        }
    }

    public final void setSplitBounds(SplitBounds splitBounds) {
        k.m(splitBounds, "<set-?>");
        this.f7297k = splitBounds;
    }

    public void setTaskSceneView(TaskSceneView taskSceneView) {
        k.m(taskSceneView, "<set-?>");
        this.f7294h = taskSceneView;
    }

    public final void setTaskViewDelegate(c cVar) {
        k.m(cVar, "<set-?>");
        this.f7299m = cVar;
    }

    public final void setTasks(List<? extends Task> list) {
        k.m(list, "<set-?>");
        this.f7296j = list;
    }

    public final void setViewModel(TaskViewModel taskViewModel) {
        this.f7298l = taskViewModel;
    }

    @Override // android.view.View
    public final String toString() {
        String hexString = Integer.toHexString(System.identityHashCode(this));
        k.l(hexString, "toHexString(System.identityHashCode(this))");
        return hexString;
    }

    public TaskSceneView getTaskSceneView() {
        TaskSceneView taskSceneView = this.f7294h;
        if (taskSceneView != null) {
            return taskSceneView;
        }
        k.Z("taskSceneView");
        throw null;
    }
}
