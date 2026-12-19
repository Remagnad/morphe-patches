package com.google.android.material.chip;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import com.sec.android.app.launcher.R;
import e2.a;
import java.util.Arrays;
import java.util.Collections;
import java.util.Locale;
import m6.q;
import m6.r;
import m6.t;
import m6.v;
import w0.k;
import w0.l;

/* JADX INFO: loaded from: classes.dex */
public class SeslExpandableContainer extends FrameLayout {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final /* synthetic */ int f5108r = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HorizontalScrollView f5109e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f5110h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final v f5111i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final View f5112j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f5113k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f5114l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final boolean f5115m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f5116n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f5117o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final boolean f5118p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final boolean f5119q;

    public SeslExpandableContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, -1, -1);
        this.f5113k = false;
        this.f5115m = true;
        this.f5116n = 0;
        this.f5118p = true;
        Locale locale = Locale.getDefault();
        int i6 = l.f24621a;
        boolean z2 = k.a(locale) == 1;
        this.f5119q = z2;
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.sesl_expandable_container, (ViewGroup) null);
        HorizontalScrollView horizontalScrollView = (HorizontalScrollView) viewInflate.findViewById(R.id.sesl_scroll_view);
        this.f5109e = horizontalScrollView;
        horizontalScrollView.setOnScrollChangeListener(new q(0, this));
        this.f5110h = (LinearLayout) viewInflate.findViewById(R.id.sesl_scrolling_chips_container);
        this.f5112j = viewInflate.findViewById(R.id.sesl_padding_view);
        addView(viewInflate);
        int iGenerateViewId = View.generateViewId();
        this.f5114l = iGenerateViewId;
        v vVar = new v(context);
        this.f5111i = vVar;
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams.setMargins(0, context.getResources().getDimensionPixelSize(R.dimen.expansion_button_margin_top), 0, 0);
        vVar.setLayoutParams(layoutParams);
        vVar.setBackground(context.getDrawable(R.drawable.sesl_expansion_button_background));
        vVar.setImageDrawable(context.getDrawable(R.drawable.sesl_expansion_button_foreground));
        vVar.setAutomaticDisappear(true);
        vVar.setExpanded(false);
        vVar.setFloated(true);
        vVar.setVisibility(8);
        RelativeLayout relativeLayout = new RelativeLayout(context);
        relativeLayout.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
        relativeLayout.setId(iGenerateViewId);
        if (z2) {
            relativeLayout.setGravity(3);
        } else {
            relativeLayout.setGravity(5);
        }
        addView(relativeLayout);
        relativeLayout.addView(vVar);
    }

    public final void a() {
        setLayoutTransition(null);
        boolean z2 = this.f5113k;
        View view = this.f5112j;
        boolean z3 = this.f5119q;
        v vVar = this.f5111i;
        HorizontalScrollView horizontalScrollView = this.f5109e;
        LinearLayout linearLayout = this.f5110h;
        int i6 = 1;
        if (z2) {
            if (linearLayout.getChildCount() > 0) {
                vVar.setAutomaticDisappear(false);
                this.f5116n = horizontalScrollView.getScrollX();
                int childCount = linearLayout.getChildCount();
                View[] viewArr = new View[childCount];
                for (int i10 = 0; i10 < linearLayout.getChildCount(); i10++) {
                    viewArr[i10] = linearLayout.getChildAt(i10);
                }
                if (z3) {
                    Collections.reverse(Arrays.asList(viewArr));
                }
                int height = 0;
                for (int i11 = 0; i11 < childCount; i11++) {
                    View view2 = viewArr[i11];
                    if (!this.f5115m || view2.getId() != view.getId()) {
                        linearLayout.removeView(view2);
                        addView(view2, i6);
                        height += view2.getHeight();
                        i6++;
                    }
                }
                horizontalScrollView.setVisibility(8);
                if (vVar.getVisibility() == 0 || height <= 0) {
                    return;
                }
                vVar.setVisibility(0);
                return;
            }
            return;
        }
        if (getChildCount() > 2) {
            vVar.setAutomaticDisappear(true);
            horizontalScrollView.setVisibility(0);
            int childCount2 = getChildCount();
            View[] viewArr2 = new View[childCount2];
            for (int i12 = 0; i12 < getChildCount(); i12++) {
                viewArr2[i12] = getChildAt(i12);
            }
            if (z3) {
                Collections.reverse(Arrays.asList(viewArr2));
            }
            int i13 = 0;
            for (int i14 = 0; i14 < childCount2; i14++) {
                View view3 = viewArr2[i14];
                if (!this.f5117o && (view3 instanceof SeslChipGroup)) {
                    ((SeslChipGroup) view3).setMaxChipWidth(getWidth());
                    this.f5117o = true;
                }
                int id2 = view3.getId();
                if (id2 != horizontalScrollView.getId() && id2 != this.f5114l && id2 != view.getId()) {
                    removeView(view3);
                    linearLayout.addView(view3, i13);
                    i13++;
                }
            }
            horizontalScrollView.scrollTo(this.f5116n, 0);
            b();
        }
    }

    public final void b() {
        int scrollContentsWidth = getScrollContentsWidth();
        int width = getWidth() + 10;
        View view = this.f5112j;
        int width2 = view.getWidth();
        v vVar = this.f5111i;
        boolean z2 = this.f5115m;
        if (z2) {
            if ((view.getVisibility() == 0 && scrollContentsWidth - width2 > width) || (view.getVisibility() == 8 && scrollContentsWidth > width)) {
                if (vVar.getVisibility() != 0) {
                    vVar.setVisibility(0);
                }
                vVar.setOnClickListener(new a(5, this));
            } else if (vVar.getVisibility() == 0) {
                vVar.setVisibility(4);
            }
        } else if (scrollContentsWidth > width) {
            if (vVar.getVisibility() != 0) {
                vVar.setVisibility(0);
            }
            vVar.setOnClickListener(new a(5, this));
        } else if (vVar.getVisibility() == 0) {
            vVar.setVisibility(4);
        }
        if (this.f5118p) {
            HorizontalScrollView horizontalScrollView = this.f5109e;
            if (horizontalScrollView.getVisibility() == 0) {
                if (z2) {
                    boolean z3 = this.f5119q;
                    if (!((z3 && horizontalScrollView.getScrollX() > getPaddingView().getWidth() / 2) || (!z3 && horizontalScrollView.getScrollX() < getScrollContentsWidth() - getWidth()))) {
                        vVar.setFloated(false);
                        return;
                    }
                }
                vVar.setFloated(true);
            }
        }
    }

    public v getExpansionButton() {
        return this.f5111i;
    }

    public View getPaddingView() {
        return this.f5112j;
    }

    public int getScrollContentsWidth() {
        int i6 = 0;
        if (this.f5113k) {
            return 0;
        }
        int totalWidth = 0;
        while (true) {
            LinearLayout linearLayout = this.f5110h;
            if (i6 >= linearLayout.getChildCount()) {
                return totalWidth;
            }
            View childAt = linearLayout.getChildAt(i6);
            if (childAt.getVisibility() == 0) {
                totalWidth = (childAt instanceof SeslChipGroup ? ((SeslChipGroup) childAt).getTotalWidth() : childAt.getWidth()) + totalWidth;
            }
            i6++;
        }
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        a();
    }

    public void setExpanded(boolean z2) {
        this.f5113k = z2;
        a();
        post(new r(this, 0));
        Log.i("SeslExpandableContainer", "expansion state: " + z2);
    }

    public void setExpansionBackGroundImage(Drawable drawable) {
        this.f5111i.setBackground(drawable);
        Log.i("SeslExpandableContainer", "expansion button background changed");
    }

    public void setExpansionImageDrawable(Drawable drawable) {
        this.f5111i.setImageDrawable(drawable);
        Log.i("SeslExpandableContainer", "expansion button image changed");
    }

    public void setOnExpansionButtonClickedListener(t tVar) {
    }
}
