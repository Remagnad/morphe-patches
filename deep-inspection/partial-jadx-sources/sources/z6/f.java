package z6;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.view.View;
import android.widget.LinearLayout;
import com.google.android.material.tabs.TabLayout;

/* JADX INFO: loaded from: classes.dex */
public final class f extends LinearLayout {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final /* synthetic */ int f26217h = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ TabLayout f26218e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(TabLayout tabLayout, Context context) {
        super(context);
        this.f26218e = tabLayout;
        setWillNotDraw(false);
    }

    public final void a(int i6) {
        TabLayout tabLayout = this.f26218e;
        Rect bounds = tabLayout.f5273s.getBounds();
        tabLayout.f5273s.setBounds(bounds.left, 0, bounds.right, i6);
        requestLayout();
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        super.draw(canvas);
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10);
        if (View.MeasureSpec.getMode(i6) != 1073741824) {
            return;
        }
        TabLayout tabLayout = this.f26218e;
        int i11 = tabLayout.D;
        int i12 = 0;
        boolean z2 = true;
        if (i11 == 11 || i11 == 12) {
            tabLayout.i();
            int size = tabLayout.f5251g0 ? tabLayout.f5253h0 : View.MeasureSpec.getSize(i6);
            int childCount = getChildCount();
            int[] iArr = new int[childCount];
            int i13 = 0;
            for (int i14 = 0; i14 < childCount; i14++) {
                View childAt = getChildAt(i14);
                if (childAt.getVisibility() == 0) {
                    childAt.measure(View.MeasureSpec.makeMeasureSpec(tabLayout.f5277x, 0), i10);
                    int measuredWidth = (tabLayout.f0 * 2) + childAt.getMeasuredWidth();
                    iArr[i14] = measuredWidth;
                    i13 += measuredWidth;
                }
            }
            int i15 = size / childCount;
            if (i13 > size) {
                while (i12 < childCount) {
                    ((LinearLayout.LayoutParams) getChildAt(i12).getLayoutParams()).width = iArr[i12];
                    i12++;
                }
            } else {
                if (tabLayout.D == 11) {
                    int i16 = 0;
                    while (true) {
                        if (i16 >= childCount) {
                            z2 = false;
                            break;
                        } else if (iArr[i16] > i15) {
                            break;
                        } else {
                            i16++;
                        }
                    }
                }
                if (z2) {
                    int i17 = (size - i13) / childCount;
                    while (i12 < childCount) {
                        ((LinearLayout.LayoutParams) getChildAt(i12).getLayoutParams()).width = iArr[i12] + i17;
                        i12++;
                    }
                } else {
                    while (i12 < childCount) {
                        ((LinearLayout.LayoutParams) getChildAt(i12).getLayoutParams()).width = i15;
                        i12++;
                    }
                }
            }
            if (i13 > size) {
                size = i13;
            }
            super.onMeasure(View.MeasureSpec.makeMeasureSpec(size, 1073741824), i10);
            return;
        }
        if (tabLayout.A == 1 || i11 == 2 || tabLayout.f5247c0 == 1) {
            int childCount2 = getChildCount();
            if (tabLayout.A == 0 && tabLayout.f5247c0 == 1) {
                for (int i18 = 0; i18 < childCount2; i18++) {
                    View childAt2 = getChildAt(i18);
                    LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) childAt2.getLayoutParams();
                    layoutParams.width = -2;
                    layoutParams.weight = 0.0f;
                    childAt2.measure(View.MeasureSpec.makeMeasureSpec(0, 0), i10);
                }
            }
            int iMax = 0;
            for (int i19 = 0; i19 < childCount2; i19++) {
                View childAt3 = getChildAt(i19);
                if (childAt3.getVisibility() == 0) {
                    iMax = Math.max(iMax, childAt3.getMeasuredWidth());
                }
            }
            if (iMax <= 0) {
                return;
            }
            if (iMax * childCount2 <= getMeasuredWidth() - (((int) k9.a.v(getContext(), 16)) * 2)) {
                boolean z3 = false;
                while (i12 < childCount2) {
                    LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) getChildAt(i12).getLayoutParams();
                    if (layoutParams2.width != iMax || layoutParams2.weight != 0.0f) {
                        layoutParams2.width = iMax;
                        layoutParams2.weight = 0.0f;
                        z3 = true;
                    }
                    i12++;
                }
                if (tabLayout.A == 0 && tabLayout.f5247c0 == 1) {
                    tabLayout.A = 1;
                }
                z2 = z3;
            } else {
                tabLayout.A = 0;
                tabLayout.y(false);
            }
            if (z2) {
                super.onMeasure(i6, i10);
            }
        }
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onRtlPropertiesChanged(int i6) {
        super.onRtlPropertiesChanged(i6);
    }
}
