package m6;

import android.content.Context;
import android.view.View;
import android.widget.ImageView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class v extends ImageView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f17533e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f17534h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f17535i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final u f17536j;

    public v(Context context) {
        super(context, null, -1);
        this.f17535i = false;
        setElevation(getResources().getDimension(R.dimen.expansion_button_elevation));
        long integer = context.getResources().getInteger(R.integer.expansion_button_duration);
        this.f17536j = new u(this, integer, integer);
    }

    @Override // android.widget.ImageView, android.view.View
    public final int[] onCreateDrawableState(int i6) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i6 + 2);
        if (this.f17533e) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, new int[]{R.attr.state_expansion_button_expanded});
        }
        if (this.f17534h) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, new int[]{R.attr.state_expansion_button_floated});
        }
        return iArrOnCreateDrawableState;
    }

    public void setAutomaticDisappear(boolean z2) {
        this.f17535i = z2;
        if (z2) {
            return;
        }
        this.f17536j.cancel();
    }

    public void setExpanded(boolean z2) {
        this.f17533e = z2;
        refreshDrawableState();
    }

    public void setFloated(boolean z2) {
        this.f17534h = z2;
        refreshDrawableState();
    }

    @Override // android.widget.ImageView, android.view.View
    public void setVisibility(int i6) {
        super.setVisibility(i6);
        if (i6 == 0) {
            u uVar = this.f17536j;
            uVar.cancel();
            uVar.start();
        }
    }
}
