package ke;

import android.content.Context;
import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.p2;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends d {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ int f16465f;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(Context context, int i6) {
        super(context);
        this.f16465f = i6;
        if (i6 == 1) {
            super(context);
        } else if (i6 != 2) {
        } else {
            super(context);
        }
    }

    @Override // androidx.recyclerview.widget.u1
    public final void f(Rect rect, View view, RecyclerView recyclerView, p2 p2Var) {
        switch (this.f16465f) {
            case 0:
                k.m(rect, "outRect");
                k.m(view, "view");
                k.m(recyclerView, "parent");
                k.m(p2Var, "state");
                rect.set(0, 0, 0, view.getResources().getDimensionPixelSize(R.dimen.vertical_list_page_spacing));
                break;
            case 1:
                k.m(rect, "outRect");
                k.m(view, "view");
                k.m(recyclerView, "parent");
                k.m(p2Var, "state");
                rect.set(0, (int) view.getResources().getFraction(R.fraction.task_scene_top_margin, recyclerView.getMeasuredHeight(), 1), 0, 0);
                break;
            default:
                k.m(rect, "outRect");
                k.m(view, "view");
                k.m(recyclerView, "parent");
                k.m(p2Var, "state");
                rect.set(0, 0, 0, view.getResources().getDimensionPixelSize(R.dimen.vertical_list_page_spacing));
                break;
        }
    }
}
