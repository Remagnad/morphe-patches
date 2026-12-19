package androidx.picker.widget;

import android.content.res.Resources;
import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.p2;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class n extends androidx.recyclerview.widget.u1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2675a;

    @Override // androidx.recyclerview.widget.u1
    public final void f(Rect rect, View view, RecyclerView recyclerView, p2 p2Var) {
        switch (this.f2675a) {
            case 0:
                super.f(rect, view, recyclerView, p2Var);
                androidx.recyclerview.widget.k1 adapter = recyclerView.getAdapter();
                if (adapter != null) {
                    int childAdapterPosition = recyclerView.getChildAdapterPosition(view);
                    Resources resources = recyclerView.getContext().getResources();
                    int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.picker_app_selected_item_view_interval_horizontal_on_port);
                    rect.left = childAdapterPosition == 0 ? 0 : dimensionPixelSize;
                    rect.right = childAdapterPosition != adapter.getItemCount() + (-1) ? dimensionPixelSize : 0;
                    rect.top = resources.getDimensionPixelSize(R.dimen.picker_app_grid_item_view_item_top_padding);
                    rect.bottom = resources.getDimensionPixelSize(R.dimen.picker_app_grid_item_view_item_bottom_padding);
                    View viewFindViewById = view.findViewById(R.id.item);
                    viewFindViewById.getLayoutParams().width = resources.getDimensionPixelOffset(R.dimen.picker_app_grid_item_view_title_width);
                    viewFindViewById.getLayoutParams().height = (int) Math.ceil(((resources.getDimension(R.dimen.picker_app_grid_icon_title_size) * 2.0f) + (resources.getDimension(R.dimen.picker_app_grid_item_view_icon_layout_margin_bottom) + (resources.getDimension(R.dimen.picker_app_grid_item_view_icon_layout_margin_top) + resources.getDimension(R.dimen.picker_app_grid_icon_size)))) - resources.getDimension(R.dimen.picker_app_grid_item_view_remove_icon_layout_margin));
                    break;
                }
                break;
            case 1:
                gi.k.m(rect, "outRect");
                gi.k.m(view, "view");
                gi.k.m(recyclerView, "parent");
                gi.k.m(p2Var, "state");
                super.f(rect, view, recyclerView, p2Var);
                int dimensionPixelSize2 = view.getResources().getDimensionPixelSize(R.dimen.hot_word_grid_view_margin_top);
                rect.right = view.getResources().getDimensionPixelOffset(R.dimen.hot_word_grid_view_margin_end);
                rect.left = 0;
                rect.top = dimensionPixelSize2;
                rect.bottom = dimensionPixelSize2;
                break;
            default:
                gi.k.m(rect, "outRect");
                gi.k.m(view, "view");
                gi.k.m(recyclerView, "parent");
                gi.k.m(p2Var, "state");
                super.f(rect, view, recyclerView, p2Var);
                int childAdapterPosition2 = recyclerView.getChildAdapterPosition(view);
                int iB = p2Var.b();
                if (childAdapterPosition2 == 0) {
                    rect.right = view.getResources().getDimensionPixelOffset(R.dimen.history_item_spacing);
                    rect.left = view.getResources().getDimensionPixelOffset(R.dimen.common_card_inner_horizontal_padding);
                } else if (childAdapterPosition2 != iB - 1) {
                    rect.right = view.getResources().getDimensionPixelOffset(R.dimen.history_item_spacing);
                    rect.left = 0;
                } else {
                    rect.right = view.getResources().getDimensionPixelOffset(R.dimen.common_card_inner_horizontal_padding);
                    rect.left = 0;
                }
                break;
        }
    }
}
