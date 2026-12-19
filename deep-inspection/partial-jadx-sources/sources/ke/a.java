package ke;

import android.content.Context;
import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.p2;
import androidx.recyclerview.widget.x1;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends d {
    public a(Context context) {
        super(context);
    }

    @Override // androidx.recyclerview.widget.u1
    public final void f(Rect rect, View view, RecyclerView recyclerView, p2 p2Var) {
        k.m(rect, "outRect");
        k.m(view, "view");
        k.m(recyclerView, "parent");
        k.m(p2Var, "state");
        int childAdapterPosition = recyclerView.getChildAdapterPosition(view);
        x1 layoutManager = recyclerView.getLayoutManager();
        k.k(layoutManager, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager");
        int i6 = ((GridLayoutManager) layoutManager).M;
        x1 layoutManager2 = recyclerView.getLayoutManager();
        k.k(layoutManager2, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager");
        int iD = ((GridLayoutManager) layoutManager2).D();
        boolean z2 = view.getResources().getConfiguration().getLayoutDirection() == 1;
        RecentStyler.RecentStyleData value = ((RecentStyler) this.f16466e.getValue()).getRecent().getValue();
        int pageSideMargin = childAdapterPosition >= (iD % i6) + (iD - i6) ? value.getPageSideMargin() : value.getPageSpacing() / 2;
        int pageSideMargin2 = childAdapterPosition < i6 ? value.getPageSideMargin() : value.getPageSpacing() / 2;
        int i10 = z2 ? pageSideMargin2 : pageSideMargin;
        if (!z2) {
            pageSideMargin = pageSideMargin2;
        }
        rect.set(i10, 0, pageSideMargin, 0);
    }
}
