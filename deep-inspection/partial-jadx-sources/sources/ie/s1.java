package ie;

import android.view.View;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class s1 implements View.OnLongClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14468e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskView f14469h;

    public /* synthetic */ s1(TaskView taskView, int i6) {
        this.f14468e = i6;
        this.f14469h = taskView;
    }

    @Override // android.view.View.OnLongClickListener
    public final boolean onLongClick(View view) {
        int i6 = this.f14468e;
        TaskView taskView = this.f14469h;
        switch (i6) {
            case 0:
                taskView.d(view);
                break;
            default:
                taskView.d(view);
                break;
        }
        return false;
    }
}
