package t9;

import android.content.Context;
import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.p2;
import androidx.recyclerview.widget.u1;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class c extends u1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f22906a;

    public c(int i6) {
        this.f22906a = i6;
    }

    @Override // androidx.recyclerview.widget.u1
    public final void f(Rect rect, View view, RecyclerView recyclerView, p2 p2Var) {
        gi.k.m(rect, "outRect");
        gi.k.m(view, "view");
        gi.k.m(recyclerView, "parent");
        gi.k.m(p2Var, "state");
        super.f(rect, view, recyclerView, p2Var);
        Context context = view.getContext();
        boolean z2 = android.support.v4.media.e.i(context) == 1;
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.result_view_grid_gallery_vertical_spacing);
        int dimensionPixelSize2 = context.getResources().getDimensionPixelSize(R.dimen.result_view_grid_gallery_horizontal_spacing);
        int childAdapterPosition = recyclerView.getChildAdapterPosition(view);
        int i6 = this.f22906a;
        int i10 = childAdapterPosition % i6;
        if (z2) {
            rect.right = (i10 * dimensionPixelSize2) / i6;
            rect.left = dimensionPixelSize2 - (((i10 + 1) * dimensionPixelSize2) / i6);
        } else {
            rect.left = (i10 * dimensionPixelSize2) / i6;
            rect.right = dimensionPixelSize2 - (((i10 + 1) * dimensionPixelSize2) / i6);
        }
        if (childAdapterPosition >= i6) {
            rect.top = dimensionPixelSize;
        }
    }
}
