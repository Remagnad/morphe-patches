package ie;

import android.graphics.PointF;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14470e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskView f14471h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ t(TaskView taskView, int i6) {
        super(0);
        this.f14470e = i6;
        this.f14471h = taskView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f14470e;
        TaskView taskView = this.f14471h;
        switch (i6) {
            case 0:
                return Float.valueOf(((Number) taskView.getLaunchScale().f17966e).floatValue() / ((Number) taskView.getLaunchScale().f17967h).floatValue());
            default:
                return new PointF(((Number) taskView.getLaunchScale().f17966e).floatValue(), ((Number) taskView.getLaunchScale().f17967h).floatValue());
        }
    }
}
