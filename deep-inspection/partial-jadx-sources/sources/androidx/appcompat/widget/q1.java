package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.LinearLayout;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class q1 extends ViewGroup {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f1234e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f1235h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f1236i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f1237j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f1238k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f1239l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f1240m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f1241n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int[] f1242o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int[] f1243p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Drawable f1244q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f1245r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f1246s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f1247t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f1248u;

    public q1(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        this.f1234e = true;
        this.f1235h = -1;
        this.f1236i = 0;
        this.f1238k = 8388659;
        int[] iArr = d.a.f8218n;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr, i6, 0);
        x2 x2Var = new x2(context, typedArrayObtainStyledAttributes);
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.v0.c(this, context, iArr, attributeSet, typedArrayObtainStyledAttributes, i6, 0);
        int iH = x2Var.h(1, -1);
        if (iH >= 0) {
            setOrientation(iH);
        }
        int iH2 = x2Var.h(0, -1);
        if (iH2 >= 0) {
            setGravity(iH2);
        }
        boolean zA = x2Var.a(2, true);
        if (!zA) {
            setBaselineAligned(zA);
        }
        this.f1240m = typedArrayObtainStyledAttributes.getFloat(4, -1.0f);
        this.f1235h = x2Var.h(3, -1);
        this.f1241n = x2Var.a(7, false);
        setDividerDrawable(x2Var.e(5));
        this.f1247t = x2Var.h(8, 0);
        this.f1248u = x2Var.d(6, 0);
        x2Var.n();
    }

    @Override // android.view.ViewGroup
    public boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof p1;
    }

    public final void f(Canvas canvas, int i6) {
        this.f1244q.setBounds(getPaddingLeft() + this.f1248u, i6, (getWidth() - getPaddingRight()) - this.f1248u, this.f1246s + i6);
        this.f1244q.draw(canvas);
    }

    public final void g(Canvas canvas, int i6) {
        this.f1244q.setBounds(i6, getPaddingTop() + this.f1248u, this.f1245r + i6, (getHeight() - getPaddingBottom()) - this.f1248u);
        this.f1244q.draw(canvas);
    }

    @Override // android.view.View
    public int getBaseline() {
        int i6;
        if (this.f1235h < 0) {
            return super.getBaseline();
        }
        int childCount = getChildCount();
        int i10 = this.f1235h;
        if (childCount <= i10) {
            throw new RuntimeException("mBaselineAlignedChildIndex of LinearLayout set to an index that is out of bounds.");
        }
        View childAt = getChildAt(i10);
        int baseline = childAt.getBaseline();
        if (baseline == -1) {
            if (this.f1235h == 0) {
                return -1;
            }
            throw new RuntimeException("mBaselineAlignedChildIndex of LinearLayout points to a View that doesn't know how to get its baseline.");
        }
        int bottom = this.f1236i;
        if (this.f1237j == 1 && (i6 = this.f1238k & 112) != 48) {
            if (i6 == 16) {
                bottom += ((((getBottom() - getTop()) - getPaddingTop()) - getPaddingBottom()) - this.f1239l) / 2;
            } else if (i6 == 80) {
                bottom = ((getBottom() - getTop()) - getPaddingBottom()) - this.f1239l;
            }
        }
        return bottom + ((LinearLayout.LayoutParams) ((p1) childAt.getLayoutParams())).topMargin + baseline;
    }

    public int getBaselineAlignedChildIndex() {
        return this.f1235h;
    }

    public Drawable getDividerDrawable() {
        return this.f1244q;
    }

    public int getDividerPadding() {
        return this.f1248u;
    }

    public int getDividerWidth() {
        return this.f1245r;
    }

    public int getGravity() {
        return this.f1238k;
    }

    public int getOrientation() {
        return this.f1237j;
    }

    public int getShowDividers() {
        return this.f1247t;
    }

    public int getVirtualChildCount() {
        return getChildCount();
    }

    public float getWeightSum() {
        return this.f1240m;
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: h, reason: merged with bridge method [inline-methods] */
    public p1 generateDefaultLayoutParams() {
        int i6 = this.f1237j;
        if (i6 == 0) {
            return new p1(-2);
        }
        if (i6 == 1) {
            return new p1(-1);
        }
        return null;
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: i, reason: merged with bridge method [inline-methods] */
    public p1 generateLayoutParams(AttributeSet attributeSet) {
        return new p1(getContext(), attributeSet);
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: j, reason: merged with bridge method [inline-methods] */
    public p1 generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new p1(layoutParams);
    }

    public final boolean k(int i6) {
        if (i6 == 0) {
            return (this.f1247t & 1) != 0;
        }
        if (i6 == getChildCount()) {
            return (this.f1247t & 4) != 0;
        }
        if ((this.f1247t & 2) == 0) {
            return false;
        }
        for (int i10 = i6 - 1; i10 >= 0; i10--) {
            if (getChildAt(i10).getVisibility() != 8) {
                return true;
            }
        }
        return false;
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        int right;
        int left;
        int i6;
        int bottom;
        if (this.f1244q == null) {
            return;
        }
        int i10 = 0;
        if (this.f1237j == 1) {
            int virtualChildCount = getVirtualChildCount();
            while (i10 < virtualChildCount) {
                View childAt = getChildAt(i10);
                if (childAt != null && childAt.getVisibility() != 8 && k(i10)) {
                    f(canvas, (childAt.getTop() - ((LinearLayout.LayoutParams) ((p1) childAt.getLayoutParams())).topMargin) - this.f1246s);
                }
                i10++;
            }
            if (k(virtualChildCount)) {
                View childAt2 = getChildAt(virtualChildCount - 1);
                if (childAt2 == null) {
                    bottom = (getHeight() - getPaddingBottom()) - this.f1246s;
                } else {
                    bottom = childAt2.getBottom() + ((LinearLayout.LayoutParams) ((p1) childAt2.getLayoutParams())).bottomMargin;
                }
                f(canvas, bottom);
                return;
            }
            return;
        }
        int virtualChildCount2 = getVirtualChildCount();
        boolean zA = y4.a(this);
        while (i10 < virtualChildCount2) {
            View childAt3 = getChildAt(i10);
            if (childAt3 != null && childAt3.getVisibility() != 8 && k(i10)) {
                p1 p1Var = (p1) childAt3.getLayoutParams();
                g(canvas, zA ? childAt3.getRight() + ((LinearLayout.LayoutParams) p1Var).rightMargin : (childAt3.getLeft() - ((LinearLayout.LayoutParams) p1Var).leftMargin) - this.f1245r);
            }
            i10++;
        }
        if (k(virtualChildCount2)) {
            View childAt4 = getChildAt(virtualChildCount2 - 1);
            if (childAt4 != null) {
                p1 p1Var2 = (p1) childAt4.getLayoutParams();
                if (zA) {
                    left = childAt4.getLeft() - ((LinearLayout.LayoutParams) p1Var2).leftMargin;
                    i6 = this.f1245r;
                    right = left - i6;
                } else {
                    right = childAt4.getRight() + ((LinearLayout.LayoutParams) p1Var2).rightMargin;
                }
            } else if (zA) {
                right = getPaddingLeft();
            } else {
                left = getWidth() - getPaddingRight();
                i6 = this.f1245r;
                right = left - i6;
            }
            g(canvas, right);
        }
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.setClassName("androidx.appcompat.widget.LinearLayoutCompat");
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName("androidx.appcompat.widget.LinearLayoutCompat");
    }

    /* JADX WARN: Code duplicated, block: B:29:0x009e  */
    /* JADX WARN: Code duplicated, block: B:60:0x0160  */
    /* JADX WARN: Code duplicated, block: B:63:0x0169  */
    /* JADX WARN: Code duplicated, block: B:65:0x016d  */
    /* JADX WARN: Code duplicated, block: B:67:0x0171  */
    /* JADX WARN: Code duplicated, block: B:68:0x0174  */
    /* JADX WARN: Code duplicated, block: B:70:0x017c  */
    /* JADX WARN: Code duplicated, block: B:71:0x018a  */
    /* JADX WARN: Code duplicated, block: B:73:0x0190  */
    /* JADX WARN: Code duplicated, block: B:74:0x0199  */
    /* JADX WARN: Code duplicated, block: B:77:0x01ab  */
    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        int paddingLeft;
        int i13;
        int i14;
        int i15;
        int i16;
        int baseline;
        int i17;
        int i18;
        int measuredHeight;
        int paddingTop;
        int i19;
        int i20;
        int i21;
        int i22 = 8;
        int i23 = 5;
        if (this.f1237j == 1) {
            int paddingLeft2 = getPaddingLeft();
            int i24 = i11 - i6;
            int paddingRight = i24 - getPaddingRight();
            int paddingRight2 = (i24 - paddingLeft2) - getPaddingRight();
            int virtualChildCount = getVirtualChildCount();
            int i25 = this.f1238k;
            int i26 = i25 & 112;
            int i27 = 8388615 & i25;
            if (i26 != 16) {
                paddingTop = i26 != 80 ? getPaddingTop() : ((getPaddingTop() + i12) - i10) - this.f1239l;
            } else {
                paddingTop = getPaddingTop() + (((i12 - i10) - this.f1239l) / 2);
            }
            int i28 = 0;
            while (i28 < virtualChildCount) {
                View childAt = getChildAt(i28);
                if (childAt == null) {
                    paddingTop += 0;
                } else if (childAt.getVisibility() != i22) {
                    int measuredWidth = childAt.getMeasuredWidth();
                    int measuredHeight2 = childAt.getMeasuredHeight();
                    p1 p1Var = (p1) childAt.getLayoutParams();
                    int i29 = ((LinearLayout.LayoutParams) p1Var).gravity;
                    if (i29 < 0) {
                        i29 = i27;
                    }
                    WeakHashMap weakHashMap = y0.y0.f25901a;
                    int absoluteGravity = Gravity.getAbsoluteGravity(i29, y0.l0.d(this)) & 7;
                    if (absoluteGravity != 1) {
                        if (absoluteGravity != i23) {
                            i21 = ((LinearLayout.LayoutParams) p1Var).leftMargin + paddingLeft2;
                        } else {
                            i19 = paddingRight - measuredWidth;
                            i20 = ((LinearLayout.LayoutParams) p1Var).rightMargin;
                        }
                        if (k(i28)) {
                            paddingTop += this.f1246s;
                        }
                        int i30 = paddingTop + ((LinearLayout.LayoutParams) p1Var).topMargin;
                        int i31 = i30 + 0;
                        childAt.layout(i21, i31, measuredWidth + i21, measuredHeight2 + i31);
                        i28 += 0;
                        paddingTop = measuredHeight2 + ((LinearLayout.LayoutParams) p1Var).bottomMargin + 0 + i30;
                    } else {
                        i19 = ((paddingRight2 - measuredWidth) / 2) + paddingLeft2 + ((LinearLayout.LayoutParams) p1Var).leftMargin;
                        i20 = ((LinearLayout.LayoutParams) p1Var).rightMargin;
                    }
                    i21 = i19 - i20;
                    if (k(i28)) {
                        paddingTop += this.f1246s;
                    }
                    int i32 = paddingTop + ((LinearLayout.LayoutParams) p1Var).topMargin;
                    int i33 = i32 + 0;
                    childAt.layout(i21, i33, measuredWidth + i21, measuredHeight2 + i33);
                    i28 += 0;
                    paddingTop = measuredHeight2 + ((LinearLayout.LayoutParams) p1Var).bottomMargin + 0 + i32;
                }
                i28++;
                i22 = 8;
                i23 = 5;
            }
            return;
        }
        boolean zA = y4.a(this);
        int paddingTop2 = getPaddingTop();
        int i34 = i12 - i10;
        int paddingBottom = i34 - getPaddingBottom();
        int paddingBottom2 = (i34 - paddingTop2) - getPaddingBottom();
        int virtualChildCount2 = getVirtualChildCount();
        int i35 = this.f1238k;
        int i36 = 8388615 & i35;
        int i37 = i35 & 112;
        boolean z3 = this.f1234e;
        int[] iArr = this.f1242o;
        int[] iArr2 = this.f1243p;
        WeakHashMap weakHashMap2 = y0.y0.f25901a;
        int absoluteGravity2 = Gravity.getAbsoluteGravity(i36, y0.l0.d(this));
        if (absoluteGravity2 != 1) {
            paddingLeft = absoluteGravity2 != 5 ? getPaddingLeft() : ((getPaddingLeft() + i11) - i6) - this.f1239l;
        } else {
            paddingLeft = getPaddingLeft() + (((i11 - i6) - this.f1239l) / 2);
        }
        if (zA) {
            i14 = virtualChildCount2 - 1;
            i13 = -1;
        } else {
            i13 = 1;
            i14 = 0;
        }
        int i38 = paddingLeft;
        int i39 = 0;
        while (i39 < virtualChildCount2) {
            int i40 = (i13 * i39) + i14;
            View childAt2 = getChildAt(i40);
            if (childAt2 == null) {
                i38 += 0;
            } else {
                if (childAt2.getVisibility() != 8) {
                    int measuredWidth2 = childAt2.getMeasuredWidth();
                    int measuredHeight3 = childAt2.getMeasuredHeight();
                    p1 p1Var2 = (p1) childAt2.getLayoutParams();
                    if (z3) {
                        i15 = i14;
                        i16 = virtualChildCount2;
                        baseline = ((LinearLayout.LayoutParams) p1Var2).height != -1 ? childAt2.getBaseline() : -1;
                        i17 = ((LinearLayout.LayoutParams) p1Var2).gravity;
                        if (i17 < 0) {
                            i17 = i37;
                        }
                        i18 = i17 & 112;
                        if (i18 != 16) {
                            measuredHeight = ((((paddingBottom2 - measuredHeight3) / 2) + paddingTop2) + ((LinearLayout.LayoutParams) p1Var2).topMargin) - ((LinearLayout.LayoutParams) p1Var2).bottomMargin;
                        } else if (i18 != 48) {
                            measuredHeight = ((LinearLayout.LayoutParams) p1Var2).topMargin + paddingTop2;
                            if (baseline != -1) {
                                measuredHeight = (iArr[1] - baseline) + measuredHeight;
                            }
                        } else if (i18 != 80) {
                            measuredHeight = paddingTop2;
                        } else {
                            measuredHeight = (paddingBottom - measuredHeight3) - ((LinearLayout.LayoutParams) p1Var2).bottomMargin;
                            if (baseline != -1) {
                                measuredHeight -= iArr2[2] - (childAt2.getMeasuredHeight() - baseline);
                            }
                        }
                        if (k(i40)) {
                            i38 += this.f1245r;
                        }
                        int i41 = i38 + ((LinearLayout.LayoutParams) p1Var2).leftMargin;
                        int i42 = i41 + 0;
                        childAt2.layout(i42, measuredHeight, measuredWidth2 + i42, measuredHeight3 + measuredHeight);
                        i38 = measuredWidth2 + ((LinearLayout.LayoutParams) p1Var2).rightMargin + 0 + i41;
                        i39 += 0;
                    } else {
                        i15 = i14;
                        i16 = virtualChildCount2;
                    }
                    i17 = ((LinearLayout.LayoutParams) p1Var2).gravity;
                    if (i17 < 0) {
                        i17 = i37;
                    }
                    i18 = i17 & 112;
                    if (i18 != 16) {
                        measuredHeight = ((((paddingBottom2 - measuredHeight3) / 2) + paddingTop2) + ((LinearLayout.LayoutParams) p1Var2).topMargin) - ((LinearLayout.LayoutParams) p1Var2).bottomMargin;
                    } else if (i18 != 48) {
                        measuredHeight = ((LinearLayout.LayoutParams) p1Var2).topMargin + paddingTop2;
                        if (baseline != -1) {
                            measuredHeight = (iArr[1] - baseline) + measuredHeight;
                        }
                    } else if (i18 != 80) {
                        measuredHeight = paddingTop2;
                    } else {
                        measuredHeight = (paddingBottom - measuredHeight3) - ((LinearLayout.LayoutParams) p1Var2).bottomMargin;
                        if (baseline != -1) {
                            measuredHeight -= iArr2[2] - (childAt2.getMeasuredHeight() - baseline);
                        }
                    }
                    if (k(i40)) {
                        i38 += this.f1245r;
                    }
                    int i43 = i38 + ((LinearLayout.LayoutParams) p1Var2).leftMargin;
                    int i44 = i43 + 0;
                    childAt2.layout(i44, measuredHeight, measuredWidth2 + i44, measuredHeight3 + measuredHeight);
                    i38 = measuredWidth2 + ((LinearLayout.LayoutParams) p1Var2).rightMargin + 0 + i43;
                    i39 += 0;
                }
                i39++;
                i14 = i15;
                virtualChildCount2 = i16;
                i37 = i37;
            }
            i15 = i14;
            i16 = virtualChildCount2;
            i39++;
            i14 = i15;
            virtualChildCount2 = i16;
            i37 = i37;
        }
    }

    /* JADX WARN: Code duplicated, block: B:152:0x02f9  */
    /* JADX WARN: Code duplicated, block: B:158:0x0307  */
    /* JADX WARN: Code duplicated, block: B:219:0x049e  */
    /* JADX WARN: Code duplicated, block: B:220:0x04a3  */
    /* JADX WARN: Code duplicated, block: B:223:0x04cb  */
    /* JADX WARN: Code duplicated, block: B:224:0x04d0  */
    /* JADX WARN: Code duplicated, block: B:227:0x04d8  */
    /* JADX WARN: Code duplicated, block: B:228:0x04e6  */
    /* JADX WARN: Code duplicated, block: B:230:0x04fa  */
    /* JADX WARN: Code duplicated, block: B:236:0x050e  */
    /* JADX WARN: Code duplicated, block: B:245:0x0551  */
    /* JADX WARN: Code duplicated, block: B:251:0x0563  */
    /* JADX WARN: Code duplicated, block: B:254:0x056b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:255:0x056d  */
    /* JADX WARN: Code duplicated, block: B:257:0x0579  */
    /* JADX WARN: Code duplicated, block: B:259:0x057d  */
    /* JADX WARN: Code duplicated, block: B:286:0x060f  */
    /* JADX WARN: Code duplicated, block: B:288:0x0615  */
    /* JADX WARN: Code duplicated, block: B:289:0x061b  */
    /* JADX WARN: Code duplicated, block: B:291:0x0623  */
    /* JADX WARN: Code duplicated, block: B:292:0x0626  */
    /* JADX WARN: Code duplicated, block: B:294:0x062e  */
    /* JADX WARN: Code duplicated, block: B:295:0x063c  */
    /* JADX WARN: Code duplicated, block: B:319:0x06c4  */
    /* JADX WARN: Code duplicated, block: B:321:0x06cb  */
    /* JADX WARN: Code duplicated, block: B:324:0x06e7  */
    /* JADX WARN: Code duplicated, block: B:326:0x06ed  */
    /* JADX WARN: Code duplicated, block: B:374:0x07fc  */
    /* JADX WARN: Code duplicated, block: B:376:0x0808  */
    /* JADX WARN: Code duplicated, block: B:380:0x0837  */
    /* JADX WARN: Code duplicated, block: B:388:0x084a  */
    /* JADX WARN: Code duplicated, block: B:395:0x0881  */
    /* JADX WARN: Code duplicated, block: B:398:0x08a4  */
    /* JADX WARN: Code duplicated, block: B:400:0x08b0  */
    /* JADX WARN: Code duplicated, block: B:402:0x08bc  */
    /* JADX WARN: Code duplicated, block: B:404:0x08c8  */
    /* JADX WARN: Code duplicated, block: B:405:0x08dd  */
    /* JADX WARN: Code duplicated, block: B:443:0x08de A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:448:? A[RETURN, SYNTHETIC] */
    @Override // android.view.View
    public void onMeasure(int i6, int i10) {
        char c3;
        int iMax;
        int i11;
        float f10;
        int iCombineMeasuredStates;
        int i12;
        int i13;
        int i14;
        char c7;
        int i15;
        int iMax2;
        View childAt;
        int i16;
        int i17;
        int i18;
        int i19;
        int baseline;
        int i20;
        int iMakeMeasureSpec;
        View childAt2;
        p1 p1Var;
        int i21;
        int i22;
        View childAt3;
        p1 p1Var2;
        int i23;
        int i24;
        float f11;
        int i25;
        int i26;
        int i27;
        int i28;
        int i29;
        int i30;
        boolean z2;
        boolean z3;
        p1 p1Var3;
        int measuredWidth;
        boolean z9;
        int i31;
        boolean z10;
        int i32;
        int measuredHeight;
        boolean z11;
        int iMax3;
        int iMax4;
        int baseline2;
        int i33;
        int i34;
        boolean z12;
        boolean z13;
        int i35;
        int i36;
        boolean z14;
        p1 p1Var4;
        boolean z15;
        int i37;
        boolean z16;
        int iCombineMeasuredStates2;
        int i38 = -2;
        int i39 = Integer.MIN_VALUE;
        int i40 = 8;
        int i41 = 1073741824;
        float f12 = 0.0f;
        int i42 = 0;
        boolean z17 = true;
        if (this.f1237j == 1) {
            this.f1239l = 0;
            int virtualChildCount = getVirtualChildCount();
            int mode = View.MeasureSpec.getMode(i6);
            int mode2 = View.MeasureSpec.getMode(i10);
            int i43 = this.f1235h;
            boolean z18 = this.f1241n;
            boolean z19 = true;
            int i44 = 0;
            int iMax5 = 0;
            int i45 = 0;
            int iMax6 = 0;
            int iMax7 = 0;
            int i46 = 0;
            boolean z20 = false;
            boolean z21 = false;
            float f13 = 0.0f;
            while (i44 < virtualChildCount) {
                View childAt4 = getChildAt(i44);
                if (childAt4 == null) {
                    this.f1239l += i42;
                } else {
                    if (childAt4.getVisibility() == i40) {
                        i44 += 0;
                    } else {
                        if (k(i44)) {
                            this.f1239l += this.f1246s;
                        }
                        p1 p1Var5 = (p1) childAt4.getLayoutParams();
                        float f14 = ((LinearLayout.LayoutParams) p1Var5).weight;
                        f13 += f14;
                        if (mode2 == i41 && ((LinearLayout.LayoutParams) p1Var5).height == 0 && f14 > f12) {
                            int i47 = this.f1239l;
                            this.f1239l = Math.max(i47, ((LinearLayout.LayoutParams) p1Var5).topMargin + i47 + ((LinearLayout.LayoutParams) p1Var5).bottomMargin);
                            p1Var4 = p1Var5;
                            z15 = true;
                            z14 = true;
                        } else {
                            if (((LinearLayout.LayoutParams) p1Var5).height != 0 || f14 <= f12) {
                                i36 = i39;
                            } else {
                                ((LinearLayout.LayoutParams) p1Var5).height = i38;
                                i36 = 0;
                            }
                            int i48 = f13 == f12 ? this.f1239l : 0;
                            z14 = true;
                            p1Var4 = p1Var5;
                            measureChildWithMargins(childAt4, i6, 0, i10, i48);
                            if (i36 != i39) {
                                ((LinearLayout.LayoutParams) p1Var4).height = i36;
                            }
                            int measuredHeight2 = childAt4.getMeasuredHeight();
                            int i49 = this.f1239l;
                            this.f1239l = Math.max(i49, i49 + measuredHeight2 + ((LinearLayout.LayoutParams) p1Var4).topMargin + ((LinearLayout.LayoutParams) p1Var4).bottomMargin + 0);
                            if (z18) {
                                iMax6 = Math.max(measuredHeight2, iMax6);
                            }
                            z15 = z20;
                        }
                        if (i43 >= 0 && i43 == i44 + 1) {
                            this.f1236i = this.f1239l;
                        }
                        if (i44 < i43 && ((LinearLayout.LayoutParams) p1Var4).weight > 0.0f) {
                            throw new RuntimeException("A child of LinearLayout with index less than mBaselineAlignedChildIndex has weight > 0, which won't work.  Either remove the weight, or don't set mBaselineAlignedChildIndex.");
                        }
                        i37 = mode;
                        if (i37 == 1073741824 || ((LinearLayout.LayoutParams) p1Var4).width != -1) {
                            z16 = false;
                        } else {
                            z16 = z14;
                            z21 = z16;
                        }
                        int i50 = ((LinearLayout.LayoutParams) p1Var4).leftMargin + ((LinearLayout.LayoutParams) p1Var4).rightMargin;
                        int measuredWidth2 = childAt4.getMeasuredWidth() + i50;
                        int iMax8 = Math.max(i46, measuredWidth2);
                        iCombineMeasuredStates2 = View.combineMeasuredStates(i45, childAt4.getMeasuredState());
                        boolean z22 = (z19 && ((LinearLayout.LayoutParams) p1Var4).width == -1) ? z14 : false;
                        if (((LinearLayout.LayoutParams) p1Var4).weight > 0.0f) {
                            if (!z16) {
                                i50 = measuredWidth2;
                            }
                            iMax7 = Math.max(iMax7, i50);
                        } else {
                            int i51 = iMax7;
                            if (!z16) {
                                i50 = measuredWidth2;
                            }
                            iMax5 = Math.max(iMax5, i50);
                            iMax7 = i51;
                        }
                        i44 += 0;
                        i46 = iMax8;
                        z20 = z15;
                        z19 = z22;
                    }
                    i44++;
                    mode = i37;
                    i43 = i43;
                    i45 = iCombineMeasuredStates2;
                    z17 = z14;
                    mode2 = mode2;
                    virtualChildCount = virtualChildCount;
                    i42 = 0;
                    i38 = -2;
                    i39 = Integer.MIN_VALUE;
                    i40 = 8;
                    i41 = 1073741824;
                    f12 = 0.0f;
                }
                i43 = i43;
                mode2 = mode2;
                i37 = mode;
                virtualChildCount = virtualChildCount;
                iCombineMeasuredStates2 = i45;
                z14 = true;
                i44++;
                mode = i37;
                i43 = i43;
                i45 = iCombineMeasuredStates2;
                z17 = z14;
                mode2 = mode2;
                virtualChildCount = virtualChildCount;
                i42 = 0;
                i38 = -2;
                i39 = Integer.MIN_VALUE;
                i40 = 8;
                i41 = 1073741824;
                f12 = 0.0f;
            }
            int i52 = mode2;
            int i53 = mode;
            int i54 = virtualChildCount;
            boolean z23 = z17;
            int iMax9 = iMax5;
            int iCombineMeasuredStates3 = i45;
            int i55 = iMax6;
            int i56 = iMax7;
            int i57 = i46;
            if (this.f1239l > 0 && k(i54)) {
                this.f1239l += this.f1246s;
            }
            int i58 = i52;
            if (z18 && (i58 == Integer.MIN_VALUE || i58 == 0)) {
                int i59 = 0;
                this.f1239l = 0;
                int i60 = 0;
                while (i60 < i54) {
                    View childAt5 = getChildAt(i60);
                    if (childAt5 == null) {
                        this.f1239l += i59;
                    } else if (childAt5.getVisibility() == 8) {
                        i60 += 0;
                    } else {
                        p1 p1Var6 = (p1) childAt5.getLayoutParams();
                        int i61 = this.f1239l;
                        this.f1239l = Math.max(i61, i61 + i55 + ((LinearLayout.LayoutParams) p1Var6).topMargin + ((LinearLayout.LayoutParams) p1Var6).bottomMargin + 0);
                    }
                    i60++;
                    i59 = 0;
                }
            }
            int paddingBottom = getPaddingBottom() + getPaddingTop() + this.f1239l;
            this.f1239l = paddingBottom;
            int iResolveSizeAndState = View.resolveSizeAndState(Math.max(paddingBottom, getSuggestedMinimumHeight()), i10, 0);
            int i62 = (16777215 & iResolveSizeAndState) - this.f1239l;
            if (z20 || (i62 != 0 && f13 > 0.0f)) {
                float f15 = this.f1240m;
                if (f15 > 0.0f) {
                    f13 = f15;
                }
                this.f1239l = 0;
                int i63 = 0;
                while (i63 < i54) {
                    View childAt6 = getChildAt(i63);
                    if (childAt6.getVisibility() != 8) {
                        p1 p1Var7 = (p1) childAt6.getLayoutParams();
                        float f16 = ((LinearLayout.LayoutParams) p1Var7).weight;
                        if (f16 > 0.0f) {
                            int i64 = (int) ((i62 * f16) / f13);
                            f13 -= f16;
                            int i65 = i62 - i64;
                            int childMeasureSpec = ViewGroup.getChildMeasureSpec(i6, getPaddingRight() + getPaddingLeft() + ((LinearLayout.LayoutParams) p1Var7).leftMargin + ((LinearLayout.LayoutParams) p1Var7).rightMargin, ((LinearLayout.LayoutParams) p1Var7).width);
                            if (((LinearLayout.LayoutParams) p1Var7).height == 0) {
                                i35 = 1073741824;
                                if (i58 == 1073741824) {
                                    if (i64 <= 0) {
                                        i64 = 0;
                                    }
                                    childAt6.measure(childMeasureSpec, View.MeasureSpec.makeMeasureSpec(i64, 1073741824));
                                }
                                iCombineMeasuredStates3 = View.combineMeasuredStates(iCombineMeasuredStates3, childAt6.getMeasuredState() & (-256));
                                i62 = i65;
                            } else {
                                i35 = 1073741824;
                            }
                            int measuredHeight3 = childAt6.getMeasuredHeight() + i64;
                            if (measuredHeight3 < 0) {
                                measuredHeight3 = 0;
                            }
                            childAt6.measure(childMeasureSpec, View.MeasureSpec.makeMeasureSpec(measuredHeight3, i35));
                            iCombineMeasuredStates3 = View.combineMeasuredStates(iCombineMeasuredStates3, childAt6.getMeasuredState() & (-256));
                            i62 = i65;
                        }
                        int i66 = ((LinearLayout.LayoutParams) p1Var7).leftMargin + ((LinearLayout.LayoutParams) p1Var7).rightMargin;
                        int measuredWidth3 = childAt6.getMeasuredWidth() + i66;
                        int iMax10 = Math.max(i57, measuredWidth3);
                        if (i53 != 1073741824) {
                            i33 = iMax10;
                            i34 = -1;
                            z12 = ((LinearLayout.LayoutParams) p1Var7).width == -1 ? z23 : false;
                            if (!z12) {
                                i66 = measuredWidth3;
                            }
                            int iMax11 = Math.max(iMax9, i66);
                            if (z19 || ((LinearLayout.LayoutParams) p1Var7).width != i34) {
                                z13 = false;
                            } else {
                                z13 = z23;
                            }
                            int i67 = this.f1239l;
                            this.f1239l = Math.max(i67, childAt6.getMeasuredHeight() + i67 + ((LinearLayout.LayoutParams) p1Var7).topMargin + ((LinearLayout.LayoutParams) p1Var7).bottomMargin + 0);
                            z19 = z13;
                            i57 = i33;
                            iMax9 = iMax11;
                        } else {
                            i33 = iMax10;
                            i34 = -1;
                        }
                        if (!z12) {
                            i66 = measuredWidth3;
                        }
                        int iMax12 = Math.max(iMax9, i66);
                        if (z19) {
                            z13 = false;
                        } else {
                            z13 = false;
                        }
                        int i68 = this.f1239l;
                        this.f1239l = Math.max(i68, childAt6.getMeasuredHeight() + i68 + ((LinearLayout.LayoutParams) p1Var7).topMargin + ((LinearLayout.LayoutParams) p1Var7).bottomMargin + 0);
                        z19 = z13;
                        i57 = i33;
                        iMax9 = iMax12;
                    }
                    i63++;
                    i58 = i58;
                }
                this.f1239l = getPaddingBottom() + getPaddingTop() + this.f1239l;
            } else {
                iMax9 = Math.max(iMax9, i56);
                if (z18 && i58 != 1073741824) {
                    for (int i69 = 0; i69 < i54; i69++) {
                        View childAt7 = getChildAt(i69);
                        if (childAt7 != null && childAt7.getVisibility() != 8 && ((LinearLayout.LayoutParams) ((p1) childAt7.getLayoutParams())).weight > 0.0f) {
                            childAt7.measure(View.MeasureSpec.makeMeasureSpec(childAt7.getMeasuredWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(i55, 1073741824));
                        }
                    }
                }
            }
            int i70 = i57;
            if (z19 || i53 == 1073741824) {
                iMax9 = i70;
            }
            setMeasuredDimension(View.resolveSizeAndState(Math.max(getPaddingRight() + getPaddingLeft() + iMax9, getSuggestedMinimumWidth()), i6, iCombineMeasuredStates3), iResolveSizeAndState);
            if (z21) {
                int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824);
                for (int i71 = 0; i71 < i54; i71++) {
                    View childAt8 = getChildAt(i71);
                    if (childAt8.getVisibility() != 8) {
                        p1 p1Var8 = (p1) childAt8.getLayoutParams();
                        if (((LinearLayout.LayoutParams) p1Var8).width == -1) {
                            int i72 = ((LinearLayout.LayoutParams) p1Var8).height;
                            ((LinearLayout.LayoutParams) p1Var8).height = childAt8.getMeasuredHeight();
                            measureChildWithMargins(childAt8, iMakeMeasureSpec2, 0, i10, 0);
                            ((LinearLayout.LayoutParams) p1Var8).height = i72;
                        }
                    }
                }
                return;
            }
            return;
        }
        this.f1239l = 0;
        int virtualChildCount2 = getVirtualChildCount();
        int mode3 = View.MeasureSpec.getMode(i6);
        int mode4 = View.MeasureSpec.getMode(i10);
        if (this.f1242o == null || this.f1243p == null) {
            this.f1242o = new int[4];
            this.f1243p = new int[4];
        }
        int[] iArr = this.f1242o;
        int[] iArr2 = this.f1243p;
        iArr[3] = -1;
        iArr[2] = -1;
        iArr[1] = -1;
        iArr[0] = -1;
        iArr2[3] = -1;
        iArr2[2] = -1;
        iArr2[1] = -1;
        iArr2[0] = -1;
        boolean z24 = this.f1234e;
        boolean z25 = this.f1241n;
        boolean z26 = mode3 == 1073741824;
        boolean z27 = true;
        int i73 = 0;
        float f17 = 0.0f;
        int i74 = 0;
        int i75 = 0;
        int iMax13 = 0;
        int i76 = 0;
        boolean z28 = false;
        boolean z29 = false;
        int i77 = 0;
        while (i75 < virtualChildCount2) {
            View childAt9 = getChildAt(i75);
            if (childAt9 == null) {
                this.f1239l += 0;
                i23 = i73;
                i24 = i74;
            } else {
                i23 = i73;
                i24 = i74;
                if (childAt9.getVisibility() == 8) {
                    i75 += 0;
                } else {
                    if (k(i75)) {
                        this.f1239l += this.f1245r;
                    }
                    p1 p1Var9 = (p1) childAt9.getLayoutParams();
                    float f18 = ((LinearLayout.LayoutParams) p1Var9).weight;
                    float f19 = f17 + f18;
                    if (mode3 == 1073741824 && ((LinearLayout.LayoutParams) p1Var9).width == 0 && f18 > 0.0f) {
                        if (z26) {
                            this.f1239l = ((LinearLayout.LayoutParams) p1Var9).leftMargin + ((LinearLayout.LayoutParams) p1Var9).rightMargin + this.f1239l;
                        } else {
                            int i78 = this.f1239l;
                            this.f1239l = Math.max(i78, ((LinearLayout.LayoutParams) p1Var9).leftMargin + i78 + ((LinearLayout.LayoutParams) p1Var9).rightMargin);
                        }
                        if (z24) {
                            int iMakeMeasureSpec3 = View.MeasureSpec.makeMeasureSpec(0, 0);
                            childAt9.measure(iMakeMeasureSpec3, iMakeMeasureSpec3);
                            p1Var3 = p1Var9;
                            i27 = i23;
                            i28 = i24;
                            i30 = i75;
                            z2 = z25;
                            z3 = z24;
                        } else {
                            p1Var3 = p1Var9;
                            i27 = i23;
                            i28 = i24;
                            i30 = i75;
                            i31 = 1073741824;
                            z2 = z25;
                            z3 = z24;
                            z9 = true;
                        }
                        if (mode4 == i31 && ((LinearLayout.LayoutParams) p1Var3).height == -1) {
                            z10 = true;
                            z29 = true;
                        } else {
                            z10 = false;
                        }
                        i32 = ((LinearLayout.LayoutParams) p1Var3).topMargin + ((LinearLayout.LayoutParams) p1Var3).bottomMargin;
                        measuredHeight = childAt9.getMeasuredHeight() + i32;
                        int iCombineMeasuredStates4 = View.combineMeasuredStates(i76, childAt9.getMeasuredState());
                        if (!z3 && (baseline2 = childAt9.getBaseline()) != -1) {
                            int i79 = ((LinearLayout.LayoutParams) p1Var3).gravity;
                            if (i79 < 0) {
                                i79 = this.f1238k;
                            }
                            int i80 = (((i79 & 112) >> 4) & (-2)) >> 1;
                            iArr[i80] = Math.max(iArr[i80], baseline2);
                            iArr2[i80] = Math.max(iArr2[i80], measuredHeight - baseline2);
                        }
                        int iMax14 = Math.max(i77, measuredHeight);
                        if (z27 || ((LinearLayout.LayoutParams) p1Var3).height != -1) {
                            z11 = false;
                        } else {
                            z11 = true;
                        }
                        if (((LinearLayout.LayoutParams) p1Var3).weight > 0.0f) {
                            if (z10) {
                                measuredHeight = i32;
                            }
                            iMax3 = Math.max(i28, measuredHeight);
                            iMax4 = i27;
                        } else {
                            iMax3 = i28;
                            if (z10) {
                                measuredHeight = i32;
                            }
                            iMax4 = Math.max(i27, measuredHeight);
                        }
                        i77 = iMax14;
                        i73 = iMax4;
                        i76 = iCombineMeasuredStates4;
                        z28 = z9;
                        i75 = i30 + 0;
                        z27 = z11;
                        i74 = iMax3;
                        f17 = f19;
                    } else {
                        int i81 = i75;
                        if (((LinearLayout.LayoutParams) p1Var9).width == 0) {
                            f11 = 0.0f;
                            if (f18 > 0.0f) {
                                ((LinearLayout.LayoutParams) p1Var9).width = -2;
                                i25 = 0;
                            }
                            if (f19 == f11) {
                                i26 = this.f1239l;
                            } else {
                                i26 = 0;
                            }
                            i27 = i23;
                            i28 = i24;
                            i29 = i25;
                            i30 = i81;
                            z2 = z25;
                            z3 = z24;
                            measureChildWithMargins(childAt9, i6, i26, i10, 0);
                            if (i29 != Integer.MIN_VALUE) {
                                p1Var3 = p1Var9;
                                ((LinearLayout.LayoutParams) p1Var3).width = i29;
                            } else {
                                p1Var3 = p1Var9;
                            }
                            measuredWidth = childAt9.getMeasuredWidth();
                            if (z26) {
                                this.f1239l = ((LinearLayout.LayoutParams) p1Var3).leftMargin + measuredWidth + ((LinearLayout.LayoutParams) p1Var3).rightMargin + 0 + this.f1239l;
                            } else {
                                int i82 = this.f1239l;
                                this.f1239l = Math.max(i82, i82 + measuredWidth + ((LinearLayout.LayoutParams) p1Var3).leftMargin + ((LinearLayout.LayoutParams) p1Var3).rightMargin + 0);
                            }
                            if (z2) {
                                iMax13 = Math.max(measuredWidth, iMax13);
                            }
                        } else {
                            f11 = 0.0f;
                        }
                        i25 = Integer.MIN_VALUE;
                        if (f19 == f11) {
                            i26 = this.f1239l;
                        } else {
                            i26 = 0;
                        }
                        i27 = i23;
                        i28 = i24;
                        i29 = i25;
                        i30 = i81;
                        z2 = z25;
                        z3 = z24;
                        measureChildWithMargins(childAt9, i6, i26, i10, 0);
                        if (i29 != Integer.MIN_VALUE) {
                            p1Var3 = p1Var9;
                            ((LinearLayout.LayoutParams) p1Var3).width = i29;
                        } else {
                            p1Var3 = p1Var9;
                        }
                        measuredWidth = childAt9.getMeasuredWidth();
                        if (z26) {
                            this.f1239l = ((LinearLayout.LayoutParams) p1Var3).leftMargin + measuredWidth + ((LinearLayout.LayoutParams) p1Var3).rightMargin + 0 + this.f1239l;
                        } else {
                            int i83 = this.f1239l;
                            this.f1239l = Math.max(i83, i83 + measuredWidth + ((LinearLayout.LayoutParams) p1Var3).leftMargin + ((LinearLayout.LayoutParams) p1Var3).rightMargin + 0);
                        }
                        if (z2) {
                            iMax13 = Math.max(measuredWidth, iMax13);
                        }
                    }
                    z9 = z28;
                    i31 = 1073741824;
                    if (mode4 == i31) {
                        z10 = false;
                    } else {
                        z10 = false;
                    }
                    i32 = ((LinearLayout.LayoutParams) p1Var3).topMargin + ((LinearLayout.LayoutParams) p1Var3).bottomMargin;
                    measuredHeight = childAt9.getMeasuredHeight() + i32;
                    int iCombineMeasuredStates5 = View.combineMeasuredStates(i76, childAt9.getMeasuredState());
                    if (!z3) {
                    }
                    int iMax15 = Math.max(i77, measuredHeight);
                    if (z27) {
                        z11 = false;
                    } else {
                        z11 = false;
                    }
                    if (((LinearLayout.LayoutParams) p1Var3).weight > 0.0f) {
                        if (z10) {
                            measuredHeight = i32;
                        }
                        iMax3 = Math.max(i28, measuredHeight);
                        iMax4 = i27;
                    } else {
                        iMax3 = i28;
                        if (z10) {
                            measuredHeight = i32;
                        }
                        iMax4 = Math.max(i27, measuredHeight);
                    }
                    i77 = iMax15;
                    i73 = iMax4;
                    i76 = iCombineMeasuredStates5;
                    z28 = z9;
                    i75 = i30 + 0;
                    z27 = z11;
                    i74 = iMax3;
                    f17 = f19;
                }
                i75++;
                z25 = z2;
                z24 = z3;
            }
            z3 = z24;
            i73 = i23;
            i74 = i24;
            z2 = z25;
            i75++;
            z25 = z2;
            z24 = z3;
        }
        boolean z30 = z25;
        boolean z31 = z24;
        int i84 = i73;
        int i85 = i77;
        if (this.f1239l > 0 && k(virtualChildCount2)) {
            this.f1239l += this.f1245r;
        }
        int i86 = iArr[1];
        int i87 = i76;
        if (i86 == -1 && iArr[0] == -1 && iArr[2] == -1) {
            c3 = 3;
            if (iArr[3] == -1) {
                iMax = i85;
            }
            if (z30 && (mode3 == Integer.MIN_VALUE || mode3 == 0)) {
                i21 = 0;
                this.f1239l = 0;
                i22 = 0;
                while (i22 < virtualChildCount2) {
                    childAt3 = getChildAt(i22);
                    if (childAt3 == null) {
                        this.f1239l += i21;
                    } else if (childAt3.getVisibility() == 8) {
                        i22 += 0;
                    } else {
                        p1Var2 = (p1) childAt3.getLayoutParams();
                        if (z26) {
                            this.f1239l = ((LinearLayout.LayoutParams) p1Var2).leftMargin + iMax13 + ((LinearLayout.LayoutParams) p1Var2).rightMargin + 0 + this.f1239l;
                        } else {
                            int i88 = this.f1239l;
                            this.f1239l = Math.max(i88, i88 + iMax13 + ((LinearLayout.LayoutParams) p1Var2).leftMargin + ((LinearLayout.LayoutParams) p1Var2).rightMargin + 0);
                        }
                    }
                    i22++;
                    i21 = 0;
                }
            }
            int paddingRight = getPaddingRight() + getPaddingLeft() + this.f1239l;
            this.f1239l = paddingRight;
            int iResolveSizeAndState2 = View.resolveSizeAndState(Math.max(paddingRight, getSuggestedMinimumWidth()), i6, 0);
            i11 = (16777215 & iResolveSizeAndState2) - this.f1239l;
            if (!z28 || (i11 != 0 && f17 > 0.0f)) {
                f10 = this.f1240m;
                if (f10 > 0.0f) {
                    f17 = f10;
                }
                iArr[3] = -1;
                iArr[2] = -1;
                iArr[1] = -1;
                iArr[0] = -1;
                iArr2[3] = -1;
                iArr2[2] = -1;
                iArr2[1] = -1;
                iArr2[0] = -1;
                this.f1239l = 0;
                iCombineMeasuredStates = i87;
                int iMax16 = -1;
                i12 = 0;
                while (i12 < virtualChildCount2) {
                    childAt = getChildAt(i12);
                    if (childAt != null || childAt.getVisibility() == 8) {
                        i16 = i11;
                        i17 = mode4;
                    } else {
                        p1 p1Var10 = (p1) childAt.getLayoutParams();
                        float f20 = ((LinearLayout.LayoutParams) p1Var10).weight;
                        if (f20 > 0.0f) {
                            int i89 = (int) ((i11 * f20) / f17);
                            float f21 = f17 - f20;
                            int i90 = i11 - i89;
                            int childMeasureSpec2 = ViewGroup.getChildMeasureSpec(i10, getPaddingBottom() + getPaddingTop() + ((LinearLayout.LayoutParams) p1Var10).topMargin + ((LinearLayout.LayoutParams) p1Var10).bottomMargin, ((LinearLayout.LayoutParams) p1Var10).height);
                            if (((LinearLayout.LayoutParams) p1Var10).width == 0) {
                                i20 = 1073741824;
                                if (mode3 == 1073741824) {
                                    if (i89 <= 0) {
                                        i89 = 0;
                                    }
                                    childAt.measure(View.MeasureSpec.makeMeasureSpec(i89, 1073741824), childMeasureSpec2);
                                }
                                iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, childAt.getMeasuredState() & TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR);
                                f17 = f21;
                                i18 = i90;
                            } else {
                                i20 = 1073741824;
                            }
                            int measuredWidth4 = childAt.getMeasuredWidth() + i89;
                            if (measuredWidth4 < 0) {
                                measuredWidth4 = 0;
                            }
                            childAt.measure(View.MeasureSpec.makeMeasureSpec(measuredWidth4, i20), childMeasureSpec2);
                            iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, childAt.getMeasuredState() & TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR);
                            f17 = f21;
                            i18 = i90;
                        } else {
                            i18 = i11;
                        }
                        if (z26) {
                            this.f1239l = childAt.getMeasuredWidth() + ((LinearLayout.LayoutParams) p1Var10).leftMargin + ((LinearLayout.LayoutParams) p1Var10).rightMargin + 0 + this.f1239l;
                        } else {
                            int i91 = this.f1239l;
                            this.f1239l = Math.max(i91, childAt.getMeasuredWidth() + i91 + ((LinearLayout.LayoutParams) p1Var10).leftMargin + ((LinearLayout.LayoutParams) p1Var10).rightMargin + 0);
                        }
                        i17 = mode4;
                        boolean z32 = i17 != 1073741824 && ((LinearLayout.LayoutParams) p1Var10).height == -1;
                        int i92 = ((LinearLayout.LayoutParams) p1Var10).topMargin + ((LinearLayout.LayoutParams) p1Var10).bottomMargin;
                        int measuredHeight4 = childAt.getMeasuredHeight() + i92;
                        iMax16 = Math.max(iMax16, measuredHeight4);
                        if (!z32) {
                            i92 = measuredHeight4;
                        }
                        int iMax17 = Math.max(i84, i92);
                        if (z27) {
                            i19 = -1;
                            boolean z33 = ((LinearLayout.LayoutParams) p1Var10).height == -1;
                            if (!z31 && (baseline = childAt.getBaseline()) != i19) {
                                int i93 = ((LinearLayout.LayoutParams) p1Var10).gravity;
                                if (i93 < 0) {
                                    i93 = this.f1238k;
                                }
                                int i94 = (((i93 & 112) >> 4) & (-2)) >> 1;
                                iArr[i94] = Math.max(iArr[i94], baseline);
                                iArr2[i94] = Math.max(iArr2[i94], measuredHeight4 - baseline);
                            }
                            z27 = z33;
                            i16 = i18;
                            i84 = iMax17;
                            f17 = f17;
                        } else {
                            i19 = -1;
                        }
                        if (!z31) {
                        }
                        z27 = z33;
                        i16 = i18;
                        i84 = iMax17;
                        f17 = f17;
                    }
                    i12++;
                    i11 = i16;
                    mode4 = i17;
                    mode3 = mode3;
                }
                i13 = mode4;
                this.f1239l = getPaddingRight() + getPaddingLeft() + this.f1239l;
                i14 = iArr[1];
                if (i14 != -1 && iArr[0] == -1 && iArr[2] == -1) {
                    c7 = 3;
                    if (iArr[3] == -1) {
                        iMax = iMax16;
                        i15 = 0;
                    }
                    iMax2 = i84;
                } else {
                    c7 = 3;
                }
                i15 = 0;
                iMax = Math.max(iMax16, Math.max(iArr2[c7], Math.max(iArr2[0], Math.max(iArr2[1], iArr2[2]))) + Math.max(iArr[c7], Math.max(iArr[0], Math.max(i14, iArr[2]))));
                iMax2 = i84;
            } else {
                iMax2 = Math.max(i84, i74);
                if (z30 && mode3 != 1073741824) {
                    for (int i95 = 0; i95 < virtualChildCount2; i95++) {
                        View childAt10 = getChildAt(i95);
                        if (childAt10 != null && childAt10.getVisibility() != 8 && ((LinearLayout.LayoutParams) ((p1) childAt10.getLayoutParams())).weight > 0.0f) {
                            childAt10.measure(View.MeasureSpec.makeMeasureSpec(iMax13, 1073741824), View.MeasureSpec.makeMeasureSpec(childAt10.getMeasuredHeight(), 1073741824));
                        }
                    }
                }
                iCombineMeasuredStates = i87;
                i13 = mode4;
                i15 = 0;
            }
            if (z27 || i13 == 1073741824) {
                iMax2 = iMax;
            }
            setMeasuredDimension(iResolveSizeAndState2 | ((-16777216) & iCombineMeasuredStates), View.resolveSizeAndState(Math.max(getPaddingBottom() + getPaddingTop() + iMax2, getSuggestedMinimumHeight()), i10, iCombineMeasuredStates << 16));
            if (z29) {
                iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(getMeasuredHeight(), 1073741824);
                while (i15 < virtualChildCount2) {
                    childAt2 = getChildAt(i15);
                    if (childAt2.getVisibility() != 8) {
                        p1Var = (p1) childAt2.getLayoutParams();
                        if (((LinearLayout.LayoutParams) p1Var).height == -1) {
                            int i96 = ((LinearLayout.LayoutParams) p1Var).width;
                            ((LinearLayout.LayoutParams) p1Var).width = childAt2.getMeasuredWidth();
                            measureChildWithMargins(childAt2, i6, 0, iMakeMeasureSpec, 0);
                            ((LinearLayout.LayoutParams) p1Var).width = i96;
                        }
                    }
                    i15++;
                }
            }
        }
        c3 = 3;
        iMax = Math.max(i85, Math.max(iArr2[3], Math.max(iArr2[0], Math.max(iArr2[1], iArr2[2]))) + Math.max(iArr[c3], Math.max(iArr[0], Math.max(i86, iArr[2]))));
        if (z30) {
            i21 = 0;
            this.f1239l = 0;
            i22 = 0;
            while (i22 < virtualChildCount2) {
                childAt3 = getChildAt(i22);
                if (childAt3 == null) {
                    this.f1239l += i21;
                } else if (childAt3.getVisibility() == 8) {
                    i22 += 0;
                } else {
                    p1Var2 = (p1) childAt3.getLayoutParams();
                    if (z26) {
                        this.f1239l = ((LinearLayout.LayoutParams) p1Var2).leftMargin + iMax13 + ((LinearLayout.LayoutParams) p1Var2).rightMargin + 0 + this.f1239l;
                    } else {
                        int i810 = this.f1239l;
                        this.f1239l = Math.max(i810, i810 + iMax13 + ((LinearLayout.LayoutParams) p1Var2).leftMargin + ((LinearLayout.LayoutParams) p1Var2).rightMargin + 0);
                    }
                }
                i22++;
                i21 = 0;
            }
        }
        int paddingRight2 = getPaddingRight() + getPaddingLeft() + this.f1239l;
        this.f1239l = paddingRight2;
        int iResolveSizeAndState3 = View.resolveSizeAndState(Math.max(paddingRight2, getSuggestedMinimumWidth()), i6, 0);
        i11 = (16777215 & iResolveSizeAndState3) - this.f1239l;
        if (z28) {
            f10 = this.f1240m;
            if (f10 > 0.0f) {
                f17 = f10;
            }
            iArr[3] = -1;
            iArr[2] = -1;
            iArr[1] = -1;
            iArr[0] = -1;
            iArr2[3] = -1;
            iArr2[2] = -1;
            iArr2[1] = -1;
            iArr2[0] = -1;
            this.f1239l = 0;
            iCombineMeasuredStates = i87;
            int iMax18 = -1;
            i12 = 0;
            while (i12 < virtualChildCount2) {
                childAt = getChildAt(i12);
                if (childAt != null) {
                    i16 = i11;
                    i17 = mode4;
                } else {
                    i16 = i11;
                    i17 = mode4;
                }
                i12++;
                i11 = i16;
                mode4 = i17;
                mode3 = mode3;
            }
            i13 = mode4;
            this.f1239l = getPaddingRight() + getPaddingLeft() + this.f1239l;
            i14 = iArr[1];
            if (i14 != -1) {
                c7 = 3;
                i15 = 0;
                iMax = Math.max(iMax18, Math.max(iArr2[c7], Math.max(iArr2[0], Math.max(iArr2[1], iArr2[2]))) + Math.max(iArr[c7], Math.max(iArr[0], Math.max(i14, iArr[2]))));
            } else {
                c7 = 3;
                i15 = 0;
                iMax = Math.max(iMax18, Math.max(iArr2[c7], Math.max(iArr2[0], Math.max(iArr2[1], iArr2[2]))) + Math.max(iArr[c7], Math.max(iArr[0], Math.max(i14, iArr[2]))));
            }
            iMax2 = i84;
        } else {
            f10 = this.f1240m;
            if (f10 > 0.0f) {
                f17 = f10;
            }
            iArr[3] = -1;
            iArr[2] = -1;
            iArr[1] = -1;
            iArr[0] = -1;
            iArr2[3] = -1;
            iArr2[2] = -1;
            iArr2[1] = -1;
            iArr2[0] = -1;
            this.f1239l = 0;
            iCombineMeasuredStates = i87;
            int iMax19 = -1;
            i12 = 0;
            while (i12 < virtualChildCount2) {
                childAt = getChildAt(i12);
                if (childAt != null) {
                    i16 = i11;
                    i17 = mode4;
                } else {
                    i16 = i11;
                    i17 = mode4;
                }
                i12++;
                i11 = i16;
                mode4 = i17;
                mode3 = mode3;
            }
            i13 = mode4;
            this.f1239l = getPaddingRight() + getPaddingLeft() + this.f1239l;
            i14 = iArr[1];
            if (i14 != -1) {
                c7 = 3;
                i15 = 0;
                iMax = Math.max(iMax19, Math.max(iArr2[c7], Math.max(iArr2[0], Math.max(iArr2[1], iArr2[2]))) + Math.max(iArr[c7], Math.max(iArr[0], Math.max(i14, iArr[2]))));
            } else {
                c7 = 3;
                i15 = 0;
                iMax = Math.max(iMax19, Math.max(iArr2[c7], Math.max(iArr2[0], Math.max(iArr2[1], iArr2[2]))) + Math.max(iArr[c7], Math.max(iArr[0], Math.max(i14, iArr[2]))));
            }
            iMax2 = i84;
        }
        if (z27) {
            iMax2 = iMax;
        } else {
            iMax2 = iMax;
        }
        setMeasuredDimension(iResolveSizeAndState3 | ((-16777216) & iCombineMeasuredStates), View.resolveSizeAndState(Math.max(getPaddingBottom() + getPaddingTop() + iMax2, getSuggestedMinimumHeight()), i10, iCombineMeasuredStates << 16));
        if (z29) {
            iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(getMeasuredHeight(), 1073741824);
            while (i15 < virtualChildCount2) {
                childAt2 = getChildAt(i15);
                if (childAt2.getVisibility() != 8) {
                    p1Var = (p1) childAt2.getLayoutParams();
                    if (((LinearLayout.LayoutParams) p1Var).height == -1) {
                        int i97 = ((LinearLayout.LayoutParams) p1Var).width;
                        ((LinearLayout.LayoutParams) p1Var).width = childAt2.getMeasuredWidth();
                        measureChildWithMargins(childAt2, i6, 0, iMakeMeasureSpec, 0);
                        ((LinearLayout.LayoutParams) p1Var).width = i97;
                    }
                }
                i15++;
            }
        }
    }

    public void setBaselineAligned(boolean z2) {
        this.f1234e = z2;
    }

    public void setBaselineAlignedChildIndex(int i6) {
        if (i6 >= 0 && i6 < getChildCount()) {
            this.f1235h = i6;
            return;
        }
        throw new IllegalArgumentException("base aligned child index out of range (0, " + getChildCount() + ")");
    }

    public void setDividerDrawable(Drawable drawable) {
        if (drawable == this.f1244q) {
            return;
        }
        this.f1244q = drawable;
        if (drawable != null) {
            this.f1245r = drawable.getIntrinsicWidth();
            this.f1246s = drawable.getIntrinsicHeight();
        } else {
            this.f1245r = 0;
            this.f1246s = 0;
        }
        setWillNotDraw(drawable == null);
        requestLayout();
    }

    public void setDividerPadding(int i6) {
        this.f1248u = i6;
    }

    public void setGravity(int i6) {
        if (this.f1238k != i6) {
            if ((8388615 & i6) == 0) {
                i6 |= 8388611;
            }
            if ((i6 & 112) == 0) {
                i6 |= 48;
            }
            this.f1238k = i6;
            requestLayout();
        }
    }

    public void setHorizontalGravity(int i6) {
        int i10 = i6 & 8388615;
        int i11 = this.f1238k;
        if ((8388615 & i11) != i10) {
            this.f1238k = i10 | ((-8388616) & i11);
            requestLayout();
        }
    }

    public void setMeasureWithLargestChildEnabled(boolean z2) {
        this.f1241n = z2;
    }

    public void setOrientation(int i6) {
        if (this.f1237j != i6) {
            this.f1237j = i6;
            requestLayout();
        }
    }

    public void setShowDividers(int i6) {
        if (i6 != this.f1247t) {
            requestLayout();
        }
        this.f1247t = i6;
    }

    public void setVerticalGravity(int i6) {
        int i10 = i6 & 112;
        int i11 = this.f1238k;
        if ((i11 & 112) != i10) {
            this.f1238k = i10 | (i11 & (-113));
            requestLayout();
        }
    }

    public void setWeightSum(float f10) {
        this.f1240m = Math.max(0.0f, f10);
    }

    @Override // android.view.ViewGroup
    public final boolean shouldDelayChildPressedState() {
        return false;
    }
}
