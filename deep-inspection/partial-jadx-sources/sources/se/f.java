package se;

import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class f extends kotlin.jvm.internal.a implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22483e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(int i6, TaskView taskView) {
        super(3, taskView, TaskView.class, "launchTask", "launchTask(ZZLjava/lang/Runnable;Landroid/animation/Animator;)V", 0);
        this.f22483e = i6;
        if (i6 == 1) {
            super(3, taskView, TaskView.class, "launchTask", "launchTask(ZZLjava/lang/Runnable;Landroid/animation/Animator;)V", 0);
            return;
        }
        if (i6 == 2) {
            super(3, taskView, TaskView.class, "launchTask", "launchTask(ZZLjava/lang/Runnable;Landroid/animation/Animator;)V", 0);
            return;
        }
        if (i6 == 3) {
            super(3, taskView, TaskView.class, "launchTask", "launchTask(ZZLjava/lang/Runnable;Landroid/animation/Animator;)V", 0);
        } else if (i6 != 4) {
        } else {
            super(3, taskView, TaskView.class, "launchTask", "launchTask(ZZLjava/lang/Runnable;Landroid/animation/Animator;)V", 0);
        }
    }

    public final void a(boolean z2, boolean z3, Runnable runnable) {
        switch (this.f22483e) {
            case 0:
                TaskView.c((TaskView) this.receiver, z2, z3, runnable, null, 8);
                break;
            case 1:
                TaskView.c((TaskView) this.receiver, z2, z3, runnable, null, 8);
                break;
            case 2:
                TaskView.c((TaskView) this.receiver, z2, z3, runnable, null, 8);
                break;
            case 3:
                TaskView.c((TaskView) this.receiver, z2, z3, runnable, null, 8);
                break;
            default:
                TaskView.c((TaskView) this.receiver, z2, z3, runnable, null, 8);
                break;
        }
    }

    @Override // um.f
    public final /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f22483e) {
            case 0:
                a(((Boolean) obj).booleanValue(), ((Boolean) obj2).booleanValue(), (Runnable) obj3);
                break;
            case 1:
                a(((Boolean) obj).booleanValue(), ((Boolean) obj2).booleanValue(), (Runnable) obj3);
                break;
            case 2:
                a(((Boolean) obj).booleanValue(), ((Boolean) obj2).booleanValue(), (Runnable) obj3);
                break;
            case 3:
                a(((Boolean) obj).booleanValue(), ((Boolean) obj2).booleanValue(), (Runnable) obj3);
                break;
            default:
                a(((Boolean) obj).booleanValue(), ((Boolean) obj2).booleanValue(), (Runnable) obj3);
                break;
        }
        return nVar;
    }
}
