package androidx.recyclerview.widget;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public abstract class x extends u1 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int[] f3499d = {R.attr.listDivider};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Drawable f3500a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3501b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Rect f3502c = new Rect();

    public x(Context context) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(f3499d);
        Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(0);
        this.f3500a = drawable;
        if (drawable == null) {
            Log.w("DividerItem", "@android:attr/listDivider was not set in the theme used for this DividerItemDecoration. Please set that attribute all call setDrawable()");
        }
        typedArrayObtainStyledAttributes.recycle();
        this.f3501b = 1;
    }

    @Override // androidx.recyclerview.widget.u1
    public final void g(Canvas canvas, RecyclerView recyclerView) {
        int height;
        int paddingTop;
        int width;
        int paddingLeft;
        if (recyclerView.getLayoutManager() == null || this.f3500a == null) {
            return;
        }
        int i6 = this.f3501b;
        Rect rect = this.f3502c;
        int i10 = 0;
        if (i6 == 1) {
            canvas.save();
            if (recyclerView.getClipToPadding()) {
                paddingLeft = recyclerView.getPaddingLeft();
                width = recyclerView.getWidth() - recyclerView.getPaddingRight();
                canvas.clipRect(paddingLeft, recyclerView.getPaddingTop(), width, recyclerView.getHeight() - recyclerView.getPaddingBottom());
            } else {
                width = recyclerView.getWidth();
                paddingLeft = 0;
            }
            int childCount = recyclerView.getChildCount() - 1;
            while (i10 < childCount) {
                View childAt = recyclerView.getChildAt(i10);
                recyclerView.getDecoratedBoundsWithMargins(childAt, rect);
                int iRound = Math.round(childAt.getTranslationY()) + rect.bottom;
                this.f3500a.setBounds(paddingLeft, iRound - this.f3500a.getIntrinsicHeight(), width, iRound);
                this.f3500a.draw(canvas);
                i10++;
            }
            canvas.restore();
            return;
        }
        canvas.save();
        if (recyclerView.getClipToPadding()) {
            paddingTop = recyclerView.getPaddingTop();
            height = recyclerView.getHeight() - recyclerView.getPaddingBottom();
            canvas.clipRect(recyclerView.getPaddingLeft(), paddingTop, recyclerView.getWidth() - recyclerView.getPaddingRight(), height);
        } else {
            height = recyclerView.getHeight();
            paddingTop = 0;
        }
        int childCount2 = recyclerView.getChildCount();
        while (i10 < childCount2) {
            View childAt2 = recyclerView.getChildAt(i10);
            recyclerView.getLayoutManager().getClass();
            RecyclerView.getDecoratedBoundsWithMarginsInt(childAt2, rect);
            int iRound2 = Math.round(childAt2.getTranslationX()) + rect.right;
            this.f3500a.setBounds(iRound2 - this.f3500a.getIntrinsicWidth(), paddingTop, iRound2, height);
            this.f3500a.draw(canvas);
            i10++;
        }
        canvas.restore();
    }
}
