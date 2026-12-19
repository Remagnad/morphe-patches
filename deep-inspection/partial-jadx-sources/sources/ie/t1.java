package ie;

import android.view.MotionEvent;
import android.view.View;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class t1 implements View.OnTouchListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14474e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskView f14475h;

    public /* synthetic */ t1(TaskView taskView, int i6) {
        this.f14474e = i6;
        this.f14475h = taskView;
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        int i6 = this.f14474e;
        TaskView taskView = this.f14475h;
        switch (i6) {
            case 0:
                TaskView.a(taskView, motionEvent);
                break;
            default:
                TaskView.a(taskView, motionEvent);
                break;
        }
        return false;
    }
}
