package androidx.appcompat.widget;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class AlertDialogLayout extends q1 {
    public AlertDialogLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
    }

    public static int l(View view) {
        WeakHashMap weakHashMap = y0.y0.f25901a;
        int iD = y0.k0.d(view);
        if (iD > 0) {
            return iD;
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            if (viewGroup.getChildCount() == 1) {
                return l(viewGroup.getChildAt(0));
            }
        }
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:31:0x009f  */
    @Override // androidx.appcompat.widget.q1, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        int i13;
        int i14;
        int i15;
        int paddingLeft = getPaddingLeft();
        int i16 = i11 - i6;
        int paddingRight = i16 - getPaddingRight();
        int paddingRight2 = (i16 - paddingLeft) - getPaddingRight();
        int measuredHeight = getMeasuredHeight();
        int childCount = getChildCount();
        int gravity = getGravity();
        int i17 = gravity & 112;
        int i18 = gravity & 8388615;
        int paddingTop = i17 != 16 ? i17 != 80 ? getPaddingTop() : ((getPaddingTop() + i12) - i10) - measuredHeight : (((i12 - i10) - measuredHeight) / 2) + getPaddingTop();
        Drawable dividerDrawable = getDividerDrawable();
        int intrinsicHeight = dividerDrawable == null ? 0 : dividerDrawable.getIntrinsicHeight();
        for (int i19 = 0; i19 < childCount; i19++) {
            View childAt = getChildAt(i19);
            if (childAt != null && childAt.getVisibility() != 8) {
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight2 = childAt.getMeasuredHeight();
                p1 p1Var = (p1) childAt.getLayoutParams();
                int i20 = ((LinearLayout.LayoutParams) p1Var).gravity;
                if (i20 < 0) {
                    i20 = i18;
                }
                WeakHashMap weakHashMap = y0.y0.f25901a;
                int absoluteGravity = Gravity.getAbsoluteGravity(i20, y0.l0.d(this)) & 7;
                if (absoluteGravity != 1) {
                    if (absoluteGravity != 5) {
                        i15 = ((LinearLayout.LayoutParams) p1Var).leftMargin + paddingLeft;
                    } else {
                        i13 = paddingRight - measuredWidth;
                        i14 = ((LinearLayout.LayoutParams) p1Var).rightMargin;
                    }
                    if (k(i19)) {
                        paddingTop += intrinsicHeight;
                    }
                    int i21 = paddingTop + ((LinearLayout.LayoutParams) p1Var).topMargin;
                    childAt.layout(i15, i21, measuredWidth + i15, measuredHeight2 + i21);
                    paddingTop = measuredHeight2 + ((LinearLayout.LayoutParams) p1Var).bottomMargin + i21;
                } else {
                    i13 = ((paddingRight2 - measuredWidth) / 2) + paddingLeft + ((LinearLayout.LayoutParams) p1Var).leftMargin;
                    i14 = ((LinearLayout.LayoutParams) p1Var).rightMargin;
                }
                i15 = i13 - i14;
                if (k(i19)) {
                    paddingTop += intrinsicHeight;
                }
                int i22 = paddingTop + ((LinearLayout.LayoutParams) p1Var).topMargin;
                childAt.layout(i15, i22, measuredWidth + i15, measuredHeight2 + i22);
                paddingTop = measuredHeight2 + ((LinearLayout.LayoutParams) p1Var).bottomMargin + i22;
            }
        }
    }

    @Override // androidx.appcompat.widget.q1, android.view.View
    public final void onMeasure(int i6, int i10) {
        int iCombineMeasuredStates;
        int iL;
        int measuredHeight;
        int measuredHeight2;
        int childCount = getChildCount();
        View view = null;
        boolean z2 = false;
        View view2 = null;
        View view3 = null;
        int i11 = 0;
        while (true) {
            if (i11 >= childCount) {
                int mode = View.MeasureSpec.getMode(i10);
                int size = View.MeasureSpec.getSize(i10);
                int mode2 = View.MeasureSpec.getMode(i6);
                int paddingBottom = getPaddingBottom() + getPaddingTop();
                if (view != null) {
                    view.measure(i6, 0);
                    paddingBottom += view.getMeasuredHeight();
                    iCombineMeasuredStates = View.combineMeasuredStates(0, view.getMeasuredState());
                } else {
                    iCombineMeasuredStates = 0;
                }
                if (view2 != null) {
                    view2.measure(i6, 0);
                    iL = l(view2);
                    measuredHeight = view2.getMeasuredHeight() - iL;
                    paddingBottom += iL;
                    iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, view2.getMeasuredState());
                } else {
                    iL = 0;
                    measuredHeight = 0;
                }
                if (view3 != null) {
                    view3.measure(i6, mode == 0 ? 0 : View.MeasureSpec.makeMeasureSpec(Math.max(0, size - paddingBottom), mode));
                    measuredHeight2 = view3.getMeasuredHeight();
                    paddingBottom += measuredHeight2;
                    iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, view3.getMeasuredState());
                } else {
                    measuredHeight2 = 0;
                }
                int i12 = size - paddingBottom;
                if (view2 != null) {
                    int i13 = paddingBottom - iL;
                    int iMin = Math.min(i12, measuredHeight);
                    if (iMin > 0) {
                        i12 -= iMin;
                        iL += iMin;
                    }
                    view2.measure(i6, View.MeasureSpec.makeMeasureSpec(iL, 1073741824));
                    paddingBottom = i13 + view2.getMeasuredHeight();
                    iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, view2.getMeasuredState());
                }
                if (view3 != null && i12 > 0) {
                    view3.measure(i6, View.MeasureSpec.makeMeasureSpec(measuredHeight2 + i12, mode));
                    paddingBottom = (paddingBottom - measuredHeight2) + view3.getMeasuredHeight();
                    iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, view3.getMeasuredState());
                }
                int iMax = 0;
                for (int i14 = 0; i14 < childCount; i14++) {
                    View childAt = getChildAt(i14);
                    if (childAt.getVisibility() != 8) {
                        iMax = Math.max(iMax, childAt.getMeasuredWidth());
                    }
                }
                setMeasuredDimension(View.resolveSizeAndState(getPaddingRight() + getPaddingLeft() + iMax, i6, iCombineMeasuredStates), View.resolveSizeAndState(paddingBottom, i10, 0));
                if (mode2 != 1073741824) {
                    int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824);
                    for (int i15 = 0; i15 < childCount; i15++) {
                        View childAt2 = getChildAt(i15);
                        if (childAt2.getVisibility() != 8) {
                            p1 p1Var = (p1) childAt2.getLayoutParams();
                            if (((LinearLayout.LayoutParams) p1Var).width == -1) {
                                int i16 = ((LinearLayout.LayoutParams) p1Var).height;
                                ((LinearLayout.LayoutParams) p1Var).height = childAt2.getMeasuredHeight();
                                measureChildWithMargins(childAt2, iMakeMeasureSpec, 0, i10, 0);
                                ((LinearLayout.LayoutParams) p1Var).height = i16;
                            }
                        }
                    }
                }
                z2 = true;
                break;
            }
            View childAt3 = getChildAt(i11);
            if (childAt3.getVisibility() != 8) {
                int id2 = childAt3.getId();
                if (id2 == R.id.topPanel) {
                    view = childAt3;
                } else if (id2 == R.id.buttonPanel) {
                    view2 = childAt3;
                } else if ((id2 != R.id.contentPanel && id2 != R.id.customPanel) || view3 != null) {
                    break;
                } else {
                    view3 = childAt3;
                }
            }
            i11++;
        }
        if (z2) {
            return;
        }
        super.onMeasure(i6, i10);
    }
}
