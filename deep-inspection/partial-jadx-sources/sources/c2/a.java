package c2;

import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.p2;
import androidx.recyclerview.widget.u1;
import androidx.recyclerview.widget.x1;
import com.sec.android.app.launcher.R;
import v1.k;

/* JADX INFO: loaded from: classes.dex */
public final class a extends u1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3949a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f3950b;

    public /* synthetic */ a(int i6, int i10) {
        this.f3949a = i10;
        this.f3950b = i6;
    }

    @Override // androidx.recyclerview.widget.u1
    public final void f(Rect rect, View view, RecyclerView recyclerView, p2 p2Var) {
        int i6 = this.f3949a;
        int i10 = this.f3950b;
        switch (i6) {
            case 0:
                int childAdapterPosition = recyclerView.getChildAdapterPosition(view);
                if (childAdapterPosition != -1 && recyclerView.getAdapter() != null && !(recyclerView.getChildViewHolder(view) instanceof k)) {
                    x1 layoutManager = recyclerView.getLayoutManager();
                    if (layoutManager instanceof GridLayoutManager) {
                        int i11 = ((GridLayoutManager) layoutManager).M;
                        int i12 = childAdapterPosition % i11;
                        rect.left = i10 - ((i12 * i10) / i11);
                        rect.right = ((i12 + 1) * i10) / i11;
                        int i13 = i10 / 2;
                        rect.top = i13;
                        rect.bottom = i13;
                        break;
                    }
                }
                break;
            default:
                super.f(rect, view, recyclerView, p2Var);
                int childAdapterPosition2 = recyclerView.getChildAdapterPosition(view);
                if (childAdapterPosition2 != -1 && recyclerView.getAdapter() != null) {
                    x1 layoutManager2 = recyclerView.getLayoutManager();
                    if (layoutManager2 instanceof GridLayoutManager) {
                        int i14 = ((GridLayoutManager) layoutManager2).M;
                        int i15 = i10 / 2;
                        rect.top = i15;
                        rect.bottom = i15;
                        int dimensionPixelOffset = view.getContext().getResources().getDimensionPixelOffset(R.dimen.picker_app_selected_layout_horizontal_interval) / 2;
                        int i16 = childAdapterPosition2 % i14;
                        rect.left = i16 == 0 ? 0 : dimensionPixelOffset;
                        if (i16 == i14 - 1) {
                            dimensionPixelOffset = 0;
                        }
                        rect.right = dimensionPixelOffset;
                        view.findViewById(R.id.item).getLayoutParams().width = -1;
                        break;
                    }
                }
                break;
        }
    }
}
