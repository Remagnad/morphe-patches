package k;

import android.view.CollapsibleActionView;
import android.view.View;
import android.widget.FrameLayout;

/* JADX INFO: loaded from: classes.dex */
public final class q extends FrameLayout implements j.d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CollapsibleActionView f15974e;

    /* JADX WARN: Multi-variable type inference failed */
    public q(View view) {
        super(view.getContext());
        this.f15974e = (CollapsibleActionView) view;
        addView(view);
    }

    @Override // j.d
    public final void b() {
        this.f15974e.onActionViewExpanded();
    }

    @Override // j.d
    public final void e() {
        this.f15974e.onActionViewCollapsed();
    }
}
