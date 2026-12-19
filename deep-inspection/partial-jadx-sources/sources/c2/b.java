package c2;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.p2;
import androidx.recyclerview.widget.t2;
import androidx.recyclerview.widget.u1;
import androidx.recyclerview.widget.y1;
import cn.m;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class b extends u1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Drawable f3951a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f3952b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f3953c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f3954d;

    public b(Context context) {
        k.m(context, "context");
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(new int[]{R.attr.listDivider});
        k.l(typedArrayObtainStyledAttributes, "context.obtainStyledAttr…roid.R.attr.listDivider))");
        Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(0);
        typedArrayObtainStyledAttributes.recycle();
        this.f3951a = drawable;
        Rect rect = new Rect();
        if (drawable != null) {
            drawable.getPadding(rect);
        }
        this.f3954d = tm.a.X(context) ? rect.right : rect.left;
        this.f3952b = (int) context.getResources().getDimension(com.sec.android.app.launcher.R.dimen.picker_app_list_icon_frame_width);
        this.f3953c = (int) context.getResources().getDimension(com.sec.android.app.launcher.R.dimen.picker_app_list_left_frame_width);
    }

    @Override // androidx.recyclerview.widget.u1
    public final void i(Canvas canvas, RecyclerView recyclerView, p2 p2Var) {
        int paddingStart;
        k.m(canvas, "c");
        k.m(recyclerView, "parent");
        k.m(p2Var, "state");
        Drawable drawable = this.f3951a;
        if (drawable == null) {
            return;
        }
        int i6 = 0;
        for (Object obj : m.H0(k9.a.B(recyclerView)).subList(0, Math.max(recyclerView.getChildCount() - 1, 0))) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            View view = (View) obj;
            t2 childViewHolder = recyclerView.getChildViewHolder(view);
            if (!(childViewHolder instanceof v1.c) && !(childViewHolder instanceof v1.k)) {
                if (childViewHolder instanceof v1.b) {
                    v1.b bVar = (v1.b) childViewHolder;
                    paddingStart = ((view.getPaddingStart() + (bVar.f24190i.a() != null ? this.f3953c : 0)) + (bVar.f24190i.c() != null ? this.f3952b : 0)) - this.f3954d;
                } else {
                    paddingStart = 0;
                }
                int i11 = paddingStart + 0;
                int left = view.getLeft();
                int right = recyclerView.getRight();
                ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
                y1 y1Var = layoutParams instanceof y1 ? (y1) layoutParams : null;
                int iM0 = tm.a.m0(view.getTranslationY()) + view.getBottom() + (y1Var != null ? ((ViewGroup.MarginLayoutParams) y1Var).bottomMargin : 0);
                int intrinsicHeight = drawable.getIntrinsicHeight() + iM0;
                Context context = view.getContext();
                k.l(context, "child.context");
                if (tm.a.X(context)) {
                    drawable.setBounds(left, iM0, right - i11, intrinsicHeight);
                } else {
                    drawable.setBounds(left + i11, iM0, right, intrinsicHeight);
                }
                drawable.draw(canvas);
            }
            i6 = i10;
        }
    }
}
