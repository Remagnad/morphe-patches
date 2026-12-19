package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import com.honeyspace.transition.data.AppTransitionParams;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class ConstraintLayout extends ViewGroup {
    private static final boolean DEBUG = false;
    private static final boolean DEBUG_DRAW_CONSTRAINTS = false;
    public static final int DESIGN_INFO_ID = 0;
    private static final boolean MEASURE = false;
    private static final boolean OPTIMIZE_HEIGHT_CHANGE = false;
    private static final String TAG = "ConstraintLayout";
    private static final boolean USE_CONSTRAINTS_HELPER = true;
    public static final String VERSION = "ConstraintLayout-2.1.4";
    private static s sSharedValues;
    SparseArray<View> mChildrenByIds;
    private ArrayList<b> mConstraintHelpers;
    protected h mConstraintLayoutSpec;
    private o mConstraintSet;
    private int mConstraintSetId;
    private p mConstraintsChangedListener;
    private HashMap<String, Integer> mDesignIds;
    protected boolean mDirtyHierarchy;
    private int mLastMeasureHeight;
    int mLastMeasureHeightMode;
    int mLastMeasureHeightSize;
    private int mLastMeasureWidth;
    int mLastMeasureWidthMode;
    int mLastMeasureWidthSize;
    protected g0.f mLayoutWidget;
    private int mMaxHeight;
    private int mMaxWidth;
    e mMeasurer;
    private e0.e mMetrics;
    private int mMinHeight;
    private int mMinWidth;
    private int mOnMeasureHeightMeasureSpec;
    private int mOnMeasureWidthMeasureSpec;
    private int mOptimizationLevel;
    private SparseArray<g0.e> mTempMapIdToWidget;

    public ConstraintLayout(Context context) {
        super(context);
        this.mChildrenByIds = new SparseArray<>();
        this.mConstraintHelpers = new ArrayList<>(4);
        this.mLayoutWidget = new g0.f();
        this.mMinWidth = 0;
        this.mMinHeight = 0;
        this.mMaxWidth = Integer.MAX_VALUE;
        this.mMaxHeight = Integer.MAX_VALUE;
        this.mDirtyHierarchy = true;
        this.mOptimizationLevel = 257;
        this.mConstraintSet = null;
        this.mConstraintLayoutSpec = null;
        this.mConstraintSetId = -1;
        this.mDesignIds = new HashMap<>();
        this.mLastMeasureWidth = -1;
        this.mLastMeasureHeight = -1;
        this.mLastMeasureWidthSize = -1;
        this.mLastMeasureHeightSize = -1;
        this.mLastMeasureWidthMode = 0;
        this.mLastMeasureHeightMode = 0;
        this.mTempMapIdToWidget = new SparseArray<>();
        this.mMeasurer = new e(this, this);
        this.mOnMeasureWidthMeasureSpec = 0;
        this.mOnMeasureHeightMeasureSpec = 0;
        h(null, 0);
    }

    private int getPaddingWidth() {
        int iMax = Math.max(0, getPaddingRight()) + Math.max(0, getPaddingLeft());
        int iMax2 = Math.max(0, getPaddingEnd()) + Math.max(0, getPaddingStart());
        return iMax2 > 0 ? iMax2 : iMax;
    }

    public static s getSharedValues() {
        if (sSharedValues == null) {
            sSharedValues = new s();
        }
        return sSharedValues;
    }

    /* JADX WARN: Code duplicated, block: B:162:0x030a  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:162:0x030a -> B:163:0x030b). Please report as a decompilation issue!!! */
    public void applyConstraintsFromLayoutParams(boolean z2, View view, g0.e eVar, d dVar, SparseArray<g0.e> sparseArray) {
        g0.c cVar;
        float f10;
        g0.c cVar2;
        g0.e eVar2;
        g0.e eVar3;
        g0.e eVar4;
        g0.e eVar5;
        float f11;
        int i6;
        int i10;
        float fAbs;
        int i11;
        dVar.a();
        eVar.f0 = view.getVisibility();
        eVar.f11373e0 = view;
        if (view instanceof b) {
            boolean z3 = this.mLayoutWidget.f11407u0;
            Barrier barrier = (Barrier) ((b) view);
            int i12 = barrier.f1461n;
            barrier.f1462o = i12;
            if (z3) {
                if (i12 == 5) {
                    barrier.f1462o = 1;
                } else if (i12 == 6) {
                    barrier.f1462o = 0;
                }
            } else if (i12 == 5) {
                barrier.f1462o = 0;
            } else if (i12 == 6) {
                barrier.f1462o = 1;
            }
            if (eVar instanceof g0.a) {
                ((g0.a) eVar).f11325r0 = barrier.f1462o;
            }
        }
        int i13 = -1;
        if (dVar.f1487d0) {
            g0.g gVar = (g0.g) eVar;
            int i14 = dVar.f1504m0;
            int i15 = dVar.f1506n0;
            float f12 = dVar.f1508o0;
            if (f12 != -1.0f) {
                if (f12 > -1.0f) {
                    gVar.f11413p0 = f12;
                    gVar.f11414q0 = -1;
                    gVar.f11415r0 = -1;
                    return;
                }
                return;
            }
            if (i14 != -1) {
                if (i14 > -1) {
                    gVar.f11413p0 = -1.0f;
                    gVar.f11414q0 = i14;
                    gVar.f11415r0 = -1;
                    return;
                }
                return;
            }
            if (i15 == -1 || i15 <= -1) {
                return;
            }
            gVar.f11413p0 = -1.0f;
            gVar.f11414q0 = -1;
            gVar.f11415r0 = i15;
            return;
        }
        int i16 = dVar.f0;
        int i17 = dVar.f1492g0;
        int i18 = dVar.f1494h0;
        int i19 = dVar.f1496i0;
        int i20 = dVar.f1498j0;
        int i21 = dVar.f1500k0;
        float f13 = dVar.f1502l0;
        int i22 = dVar.f1509p;
        g0.c cVar3 = g0.c.RIGHT;
        g0.c cVar4 = g0.c.LEFT;
        g0.c cVar5 = g0.c.BOTTOM;
        g0.c cVar6 = g0.c.TOP;
        if (i22 != -1) {
            g0.e eVar6 = sparseArray.get(i22);
            if (eVar6 != null) {
                float f14 = dVar.f1512r;
                int i23 = dVar.f1511q;
                g0.c cVar7 = g0.c.CENTER;
                eVar.t(cVar7, eVar6, cVar7, i23, 0);
                eVar.D = f14;
            }
            f11 = 0.0f;
            cVar2 = cVar3;
            cVar = cVar6;
        } else {
            if (i16 != -1) {
                g0.e eVar7 = sparseArray.get(i16);
                if (eVar7 != null) {
                    cVar = cVar6;
                    f10 = f13;
                    cVar2 = cVar3;
                    eVar.t(cVar4, eVar7, cVar4, ((ViewGroup.MarginLayoutParams) dVar).leftMargin, i20);
                } else {
                    cVar = cVar6;
                    f10 = f13;
                    cVar2 = cVar3;
                }
            } else {
                cVar = cVar6;
                f10 = f13;
                cVar2 = cVar3;
                if (i17 != -1 && (eVar2 = sparseArray.get(i17)) != null) {
                    eVar.t(cVar4, eVar2, cVar2, ((ViewGroup.MarginLayoutParams) dVar).leftMargin, i20);
                }
            }
            if (i18 != -1) {
                g0.e eVar8 = sparseArray.get(i18);
                if (eVar8 != null) {
                    eVar.t(cVar2, eVar8, cVar4, ((ViewGroup.MarginLayoutParams) dVar).rightMargin, i21);
                }
            } else if (i19 != -1 && (eVar3 = sparseArray.get(i19)) != null) {
                eVar.t(cVar2, eVar3, cVar2, ((ViewGroup.MarginLayoutParams) dVar).rightMargin, i21);
            }
            int i24 = dVar.f1495i;
            if (i24 != -1) {
                g0.e eVar9 = sparseArray.get(i24);
                if (eVar9 != null) {
                    eVar.t(cVar, eVar9, cVar, ((ViewGroup.MarginLayoutParams) dVar).topMargin, dVar.f1517x);
                }
            } else {
                int i25 = dVar.f1497j;
                if (i25 != -1 && (eVar4 = sparseArray.get(i25)) != null) {
                    eVar.t(cVar, eVar4, cVar5, ((ViewGroup.MarginLayoutParams) dVar).topMargin, dVar.f1517x);
                }
            }
            int i26 = dVar.f1499k;
            if (i26 != -1) {
                g0.e eVar10 = sparseArray.get(i26);
                if (eVar10 != null) {
                    eVar.t(cVar5, eVar10, cVar, ((ViewGroup.MarginLayoutParams) dVar).bottomMargin, dVar.f1519z);
                }
            } else {
                int i27 = dVar.f1501l;
                if (i27 != -1 && (eVar5 = sparseArray.get(i27)) != null) {
                    eVar.t(cVar5, eVar5, cVar5, ((ViewGroup.MarginLayoutParams) dVar).bottomMargin, dVar.f1519z);
                }
            }
            int i28 = dVar.f1503m;
            if (i28 != -1) {
                i(eVar, dVar, sparseArray, i28, g0.c.BASELINE);
            } else {
                int i29 = dVar.f1505n;
                if (i29 != -1) {
                    i(eVar, dVar, sparseArray, i29, cVar);
                } else {
                    int i30 = dVar.f1507o;
                    if (i30 != -1) {
                        i(eVar, dVar, sparseArray, i30, cVar5);
                    }
                }
            }
            float f15 = f10;
            f11 = 0.0f;
            if (f15 >= 0.0f) {
                eVar.f11369c0 = f15;
            }
            float f16 = dVar.F;
            if (f16 >= 0.0f) {
                eVar.f11371d0 = f16;
            }
        }
        if (z2 && ((i11 = dVar.T) != -1 || dVar.U != -1)) {
            int i31 = dVar.U;
            eVar.X = i11;
            eVar.Y = i31;
        }
        if (dVar.f1481a0) {
            eVar.I(1);
            eVar.K(((ViewGroup.MarginLayoutParams) dVar).width);
            if (((ViewGroup.MarginLayoutParams) dVar).width == -2) {
                eVar.I(2);
            }
        } else if (((ViewGroup.MarginLayoutParams) dVar).width == -1) {
            if (dVar.W) {
                eVar.I(3);
            } else {
                eVar.I(4);
            }
            eVar.g(cVar4).f11361g = ((ViewGroup.MarginLayoutParams) dVar).leftMargin;
            eVar.g(cVar2).f11361g = ((ViewGroup.MarginLayoutParams) dVar).rightMargin;
        } else {
            eVar.I(3);
            eVar.K(0);
        }
        if (dVar.f1483b0) {
            eVar.J(1);
            eVar.H(((ViewGroup.MarginLayoutParams) dVar).height);
            if (((ViewGroup.MarginLayoutParams) dVar).height == -2) {
                eVar.J(2);
            }
        } else if (((ViewGroup.MarginLayoutParams) dVar).height == -1) {
            if (dVar.X) {
                eVar.J(3);
            } else {
                eVar.J(4);
            }
            eVar.g(cVar).f11361g = ((ViewGroup.MarginLayoutParams) dVar).topMargin;
            eVar.g(cVar5).f11361g = ((ViewGroup.MarginLayoutParams) dVar).bottomMargin;
        } else {
            eVar.J(3);
            eVar.H(0);
        }
        String str = dVar.G;
        if (str == null || str.length() == 0) {
            eVar.V = f11;
        } else {
            int length = str.length();
            int iIndexOf = str.indexOf(44);
            if (iIndexOf <= 0 || iIndexOf >= length - 1) {
                i6 = 1;
                i10 = 0;
            } else {
                String strSubstring = str.substring(0, iIndexOf);
                if (strSubstring.equalsIgnoreCase("W")) {
                    i6 = 1;
                    i13 = 0;
                } else if (strSubstring.equalsIgnoreCase("H")) {
                    i6 = 1;
                    i13 = 1;
                } else {
                    i6 = 1;
                }
                i10 = iIndexOf + i6;
            }
            int iIndexOf2 = str.indexOf(58);
            try {
                if (iIndexOf2 < 0 || iIndexOf2 >= length - i6) {
                    String strSubstring2 = str.substring(i10);
                    if (strSubstring2.length() > 0) {
                        fAbs = Float.parseFloat(strSubstring2);
                    } else {
                        fAbs = f11;
                    }
                } else {
                    String strSubstring3 = str.substring(i10, iIndexOf2);
                    String strSubstring4 = str.substring(iIndexOf2 + i6);
                    if (strSubstring3.length() <= 0 || strSubstring4.length() <= 0) {
                        fAbs = f11;
                    } else {
                        float f17 = Float.parseFloat(strSubstring3);
                        float f18 = Float.parseFloat(strSubstring4);
                        if (f17 <= f11 || f18 <= f11) {
                            fAbs = f11;
                        } else {
                            fAbs = i13 == 1 ? Math.abs(f18 / f17) : Math.abs(f17 / f18);
                        }
                    }
                }
            } catch (NumberFormatException unused) {
            }
            if (fAbs > f11) {
                eVar.V = fAbs;
                eVar.W = i13;
            }
        }
        float f19 = dVar.H;
        float[] fArr = eVar.f11382j0;
        fArr[0] = f19;
        fArr[1] = dVar.I;
        eVar.f11378h0 = dVar.J;
        eVar.f11380i0 = dVar.K;
        int i32 = dVar.Z;
        if (i32 >= 0 && i32 <= 3) {
            eVar.f11394q = i32;
        }
        int i33 = dVar.L;
        int i34 = dVar.N;
        int i35 = dVar.P;
        float f20 = dVar.R;
        eVar.f11395r = i33;
        eVar.f11398u = i34;
        if (i35 == Integer.MAX_VALUE) {
            i35 = 0;
        }
        eVar.f11399v = i35;
        eVar.w = f20;
        if (f20 > f11 && f20 < 1.0f && i33 == 0) {
            eVar.f11395r = 2;
        }
        int i36 = dVar.M;
        int i37 = dVar.O;
        int i38 = dVar.Q;
        float f21 = dVar.S;
        eVar.f11396s = i36;
        eVar.f11400x = i37;
        eVar.f11401y = i38 == Integer.MAX_VALUE ? 0 : i38;
        eVar.f11402z = f21;
        if (f21 <= f11 || f21 >= 1.0f || i36 != 0) {
            return;
        }
        eVar.f11396s = 2;
    }

    @Override // android.view.ViewGroup
    public boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof d;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void dispatchDraw(Canvas canvas) {
        Object tag;
        int size;
        ArrayList<b> arrayList = this.mConstraintHelpers;
        if (arrayList != null && (size = arrayList.size()) > 0) {
            for (int i6 = 0; i6 < size; i6++) {
                this.mConstraintHelpers.get(i6).getClass();
            }
        }
        super.dispatchDraw(canvas);
        if (isInEditMode()) {
            float width = getWidth();
            float height = getHeight();
            int childCount = getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = getChildAt(i10);
                if (childAt.getVisibility() != 8 && (tag = childAt.getTag()) != null && (tag instanceof String)) {
                    String[] strArrSplit = ((String) tag).split(",");
                    if (strArrSplit.length == 4) {
                        int i11 = Integer.parseInt(strArrSplit[0]);
                        int i12 = Integer.parseInt(strArrSplit[1]);
                        int i13 = Integer.parseInt(strArrSplit[2]);
                        int i14 = (int) ((i11 / 1080.0f) * width);
                        int i15 = (int) ((i12 / 1920.0f) * height);
                        int i16 = (int) ((Integer.parseInt(strArrSplit[3]) / 1920.0f) * height);
                        Paint paint = new Paint();
                        paint.setColor(-65536);
                        float f10 = i14;
                        float f11 = i15;
                        float f12 = i14 + ((int) ((i13 / 1080.0f) * width));
                        canvas.drawLine(f10, f11, f12, f11, paint);
                        float f13 = i15 + i16;
                        canvas.drawLine(f12, f11, f12, f13, paint);
                        canvas.drawLine(f12, f13, f10, f13, paint);
                        canvas.drawLine(f10, f13, f10, f11, paint);
                        paint.setColor(-16711936);
                        canvas.drawLine(f10, f11, f12, f13, paint);
                        canvas.drawLine(f10, f13, f12, f11, paint);
                    }
                }
            }
        }
    }

    public void fillMetrics(e0.e eVar) {
        this.mLayoutWidget.f11408v0.getClass();
    }

    @Override // android.view.View
    public void forceLayout() {
        this.mDirtyHierarchy = true;
        this.mLastMeasureWidth = -1;
        this.mLastMeasureHeight = -1;
        this.mLastMeasureWidthSize = -1;
        this.mLastMeasureHeightSize = -1;
        this.mLastMeasureWidthMode = 0;
        this.mLastMeasureHeightMode = 0;
        super.forceLayout();
    }

    public Object getDesignInformation(int i6, Object obj) {
        if (i6 != 0 || !(obj instanceof String)) {
            return null;
        }
        String str = (String) obj;
        HashMap<String, Integer> map = this.mDesignIds;
        if (map == null || !map.containsKey(str)) {
            return null;
        }
        return this.mDesignIds.get(str);
    }

    public int getMaxHeight() {
        return this.mMaxHeight;
    }

    public int getMaxWidth() {
        return this.mMaxWidth;
    }

    public int getMinHeight() {
        return this.mMinHeight;
    }

    public int getMinWidth() {
        return this.mMinWidth;
    }

    public int getOptimizationLevel() {
        return this.mLayoutWidget.C0;
    }

    public String getSceneString() {
        int id2;
        StringBuilder sb2 = new StringBuilder();
        if (this.mLayoutWidget.f11381j == null) {
            int id3 = getId();
            if (id3 != -1) {
                this.mLayoutWidget.f11381j = getContext().getResources().getResourceEntryName(id3);
            } else {
                this.mLayoutWidget.f11381j = "parent";
            }
        }
        g0.f fVar = this.mLayoutWidget;
        if (fVar.f11376g0 == null) {
            fVar.f11376g0 = fVar.f11381j;
            Log.v(TAG, " setDebugName " + this.mLayoutWidget.f11376g0);
        }
        for (g0.e eVar : this.mLayoutWidget.f11421p0) {
            View view = (View) eVar.f11373e0;
            if (view != null) {
                if (eVar.f11381j == null && (id2 = view.getId()) != -1) {
                    eVar.f11381j = getContext().getResources().getResourceEntryName(id2);
                }
                if (eVar.f11376g0 == null) {
                    eVar.f11376g0 = eVar.f11381j;
                    Log.v(TAG, " setDebugName " + eVar.f11376g0);
                }
            }
        }
        this.mLayoutWidget.l(sb2);
        return sb2.toString();
    }

    public View getViewById(int i6) {
        return this.mChildrenByIds.get(i6);
    }

    public final g0.e getViewWidget(View view) {
        if (view == this) {
            return this.mLayoutWidget;
        }
        if (view == null) {
            return null;
        }
        if (view.getLayoutParams() instanceof d) {
            return ((d) view.getLayoutParams()).f1510p0;
        }
        view.setLayoutParams(generateLayoutParams(view.getLayoutParams()));
        if (view.getLayoutParams() instanceof d) {
            return ((d) view.getLayoutParams()).f1510p0;
        }
        return null;
    }

    public final void h(AttributeSet attributeSet, int i6) {
        g0.f fVar = this.mLayoutWidget;
        fVar.f11373e0 = this;
        e eVar = this.mMeasurer;
        fVar.f11406t0 = eVar;
        fVar.f11404r0.f12597h = eVar;
        this.mChildrenByIds.put(getId(), this);
        this.mConstraintSet = null;
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, r.f1636b, i6, 0);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i10 = 0; i10 < indexCount; i10++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i10);
                if (index == 16) {
                    this.mMinWidth = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.mMinWidth);
                } else if (index == 17) {
                    this.mMinHeight = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.mMinHeight);
                } else if (index == 14) {
                    this.mMaxWidth = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.mMaxWidth);
                } else if (index == 15) {
                    this.mMaxHeight = typedArrayObtainStyledAttributes.getDimensionPixelOffset(index, this.mMaxHeight);
                } else if (index == 113) {
                    this.mOptimizationLevel = typedArrayObtainStyledAttributes.getInt(index, this.mOptimizationLevel);
                } else if (index == 56) {
                    int resourceId = typedArrayObtainStyledAttributes.getResourceId(index, 0);
                    if (resourceId != 0) {
                        try {
                            parseLayoutDescription(resourceId);
                        } catch (Resources.NotFoundException unused) {
                            this.mConstraintLayoutSpec = null;
                        }
                    }
                } else if (index == 34) {
                    int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(index, 0);
                    try {
                        o oVar = new o();
                        this.mConstraintSet = oVar;
                        oVar.g(getContext(), resourceId2);
                    } catch (Resources.NotFoundException unused2) {
                        this.mConstraintSet = null;
                    }
                    this.mConstraintSetId = resourceId2;
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }
        g0.f fVar2 = this.mLayoutWidget;
        fVar2.C0 = this.mOptimizationLevel;
        e0.d.f9143p = fVar2.S(AppTransitionParams.TransitionParams.FLAG_ALPHA);
    }

    public final void i(g0.e eVar, d dVar, SparseArray sparseArray, int i6, g0.c cVar) {
        View view = this.mChildrenByIds.get(i6);
        g0.e eVar2 = (g0.e) sparseArray.get(i6);
        if (eVar2 == null || view == null || !(view.getLayoutParams() instanceof d)) {
            return;
        }
        dVar.f1485c0 = true;
        g0.c cVar2 = g0.c.BASELINE;
        if (cVar == cVar2) {
            d dVar2 = (d) view.getLayoutParams();
            dVar2.f1485c0 = true;
            dVar2.f1510p0.E = true;
        }
        eVar.g(cVar2).a(eVar2.g(cVar), dVar.D, dVar.C);
        eVar.E = true;
        eVar.g(g0.c.TOP).g();
        eVar.g(g0.c.BOTTOM).g();
    }

    public boolean isRtl() {
        return ((getContext().getApplicationInfo().flags & AppTransitionParams.TransitionParams.FLAG_WIDGET_WINDOW) != 0) && 1 == getLayoutDirection();
    }

    public void loadLayoutDescription(int i6) {
        if (i6 == 0) {
            this.mConstraintLayoutSpec = null;
            return;
        }
        try {
            this.mConstraintLayoutSpec = new h(getContext(), this, i6);
        } catch (Resources.NotFoundException unused) {
            this.mConstraintLayoutSpec = null;
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        int childCount = getChildCount();
        boolean zIsInEditMode = isInEditMode();
        for (int i13 = 0; i13 < childCount; i13++) {
            View childAt = getChildAt(i13);
            d dVar = (d) childAt.getLayoutParams();
            g0.e eVar = dVar.f1510p0;
            if (childAt.getVisibility() != 8 || dVar.f1487d0 || dVar.f1489e0 || zIsInEditMode) {
                int iP = eVar.p();
                int iQ = eVar.q();
                childAt.layout(iP, iQ, eVar.o() + iP, eVar.i() + iQ);
            }
        }
        int size = this.mConstraintHelpers.size();
        if (size > 0) {
            for (int i14 = 0; i14 < size; i14++) {
                this.mConstraintHelpers.get(i14).getClass();
            }
        }
    }

    @Override // android.view.View
    public void onMeasure(int i6, int i10) {
        boolean z2;
        g0.e eVar;
        int i11 = 0;
        if (!this.mDirtyHierarchy) {
            int childCount = getChildCount();
            for (int i12 = 0; i12 < childCount; i12++) {
                if (getChildAt(i12).isLayoutRequested()) {
                    this.mDirtyHierarchy = true;
                    break;
                }
            }
        }
        this.mOnMeasureWidthMeasureSpec = i6;
        this.mOnMeasureHeightMeasureSpec = i10;
        this.mLayoutWidget.f11407u0 = isRtl();
        if (this.mDirtyHierarchy) {
            this.mDirtyHierarchy = false;
            int childCount2 = getChildCount();
            int i13 = 0;
            while (true) {
                if (i13 >= childCount2) {
                    z2 = false;
                    break;
                } else {
                    if (getChildAt(i13).isLayoutRequested()) {
                        z2 = true;
                        break;
                    }
                    i13++;
                }
            }
            if (z2) {
                boolean zIsInEditMode = isInEditMode();
                int childCount3 = getChildCount();
                for (int i14 = 0; i14 < childCount3; i14++) {
                    g0.e viewWidget = getViewWidget(getChildAt(i14));
                    if (viewWidget != null) {
                        viewWidget.A();
                    }
                }
                Object obj = null;
                if (zIsInEditMode) {
                    for (int i15 = 0; i15 < childCount3; i15++) {
                        View childAt = getChildAt(i15);
                        try {
                            String resourceName = getResources().getResourceName(childAt.getId());
                            setDesignInformation(0, resourceName, Integer.valueOf(childAt.getId()));
                            int iIndexOf = resourceName.indexOf(47);
                            if (iIndexOf != -1) {
                                resourceName = resourceName.substring(iIndexOf + 1);
                            }
                            int id2 = childAt.getId();
                            if (id2 == 0) {
                                eVar = this.mLayoutWidget;
                            } else {
                                View viewFindViewById = this.mChildrenByIds.get(id2);
                                if (viewFindViewById == null && (viewFindViewById = findViewById(id2)) != null && viewFindViewById != this && viewFindViewById.getParent() == this) {
                                    onViewAdded(viewFindViewById);
                                }
                                eVar = viewFindViewById == this ? this.mLayoutWidget : viewFindViewById == null ? null : ((d) viewFindViewById.getLayoutParams()).f1510p0;
                            }
                            eVar.f11376g0 = resourceName;
                        } catch (Resources.NotFoundException unused) {
                        }
                    }
                }
                if (this.mConstraintSetId != -1) {
                    for (int i16 = 0; i16 < childCount3; i16++) {
                        getChildAt(i16).getId();
                    }
                }
                o oVar = this.mConstraintSet;
                if (oVar != null) {
                    oVar.b(this);
                }
                this.mLayoutWidget.f11421p0.clear();
                int size = this.mConstraintHelpers.size();
                if (size > 0) {
                    int i17 = 0;
                    while (i17 < size) {
                        b bVar = this.mConstraintHelpers.get(i17);
                        if (bVar.isInEditMode()) {
                            bVar.setIds(bVar.f1476k);
                        }
                        g0.a aVar = bVar.f1475j;
                        if (aVar != null) {
                            aVar.f11420q0 = i11;
                            Arrays.fill(aVar.f11419p0, obj);
                            for (int i18 = i11; i18 < bVar.f1473h; i18++) {
                                int i19 = bVar.f1472e[i18];
                                View viewById = getViewById(i19);
                                if (viewById == null) {
                                    Integer numValueOf = Integer.valueOf(i19);
                                    HashMap map = bVar.f1478m;
                                    String str = (String) map.get(numValueOf);
                                    int iD = bVar.d(this, str);
                                    if (iD != 0) {
                                        bVar.f1472e[i18] = iD;
                                        map.put(Integer.valueOf(iD), str);
                                        viewById = getViewById(iD);
                                    }
                                }
                                if (viewById != null) {
                                    g0.a aVar2 = bVar.f1475j;
                                    g0.e viewWidget2 = getViewWidget(viewById);
                                    aVar2.getClass();
                                    if (viewWidget2 != aVar2 && viewWidget2 != null) {
                                        int i20 = aVar2.f11420q0 + 1;
                                        g0.e[] eVarArr = aVar2.f11419p0;
                                        if (i20 > eVarArr.length) {
                                            aVar2.f11419p0 = (g0.e[]) Arrays.copyOf(eVarArr, eVarArr.length * 2);
                                        }
                                        g0.e[] eVarArr2 = aVar2.f11419p0;
                                        int i21 = aVar2.f11420q0;
                                        eVarArr2[i21] = viewWidget2;
                                        aVar2.f11420q0 = i21 + 1;
                                    }
                                }
                            }
                            bVar.f1475j.getClass();
                        }
                        i17++;
                        obj = null;
                        i11 = 0;
                    }
                }
                for (int i22 = 0; i22 < childCount3; i22++) {
                    getChildAt(i22);
                }
                this.mTempMapIdToWidget.clear();
                this.mTempMapIdToWidget.put(0, this.mLayoutWidget);
                this.mTempMapIdToWidget.put(getId(), this.mLayoutWidget);
                for (int i23 = 0; i23 < childCount3; i23++) {
                    View childAt2 = getChildAt(i23);
                    this.mTempMapIdToWidget.put(childAt2.getId(), getViewWidget(childAt2));
                }
                for (int i24 = 0; i24 < childCount3; i24++) {
                    View childAt3 = getChildAt(i24);
                    g0.e viewWidget3 = getViewWidget(childAt3);
                    if (viewWidget3 != null) {
                        d dVar = (d) childAt3.getLayoutParams();
                        g0.f fVar = this.mLayoutWidget;
                        fVar.f11421p0.add(viewWidget3);
                        g0.e eVar2 = viewWidget3.S;
                        if (eVar2 != null) {
                            ((g0.j) eVar2).f11421p0.remove(viewWidget3);
                            viewWidget3.A();
                        }
                        viewWidget3.S = fVar;
                        applyConstraintsFromLayoutParams(zIsInEditMode, childAt3, viewWidget3, dVar, this.mTempMapIdToWidget);
                    }
                }
            }
            if (z2) {
                g0.f fVar2 = this.mLayoutWidget;
                fVar2.f11403q0.l(fVar2);
            }
        }
        resolveSystem(this.mLayoutWidget, this.mOptimizationLevel, i6, i10);
        int iO = this.mLayoutWidget.o();
        int i25 = this.mLayoutWidget.i();
        g0.f fVar3 = this.mLayoutWidget;
        resolveMeasuredDimension(i6, i10, iO, i25, fVar3.D0, fVar3.E0);
    }

    @Override // android.view.ViewGroup
    public void onViewAdded(View view) {
        super.onViewAdded(view);
        g0.e viewWidget = getViewWidget(view);
        if ((view instanceof Guideline) && !(viewWidget instanceof g0.g)) {
            d dVar = (d) view.getLayoutParams();
            g0.g gVar = new g0.g();
            dVar.f1510p0 = gVar;
            dVar.f1487d0 = true;
            gVar.O(dVar.V);
        }
        if (view instanceof b) {
            b bVar = (b) view;
            bVar.f();
            ((d) view.getLayoutParams()).f1489e0 = true;
            if (!this.mConstraintHelpers.contains(bVar)) {
                this.mConstraintHelpers.add(bVar);
            }
        }
        this.mChildrenByIds.put(view.getId(), view);
        this.mDirtyHierarchy = true;
    }

    @Override // android.view.ViewGroup
    public void onViewRemoved(View view) {
        super.onViewRemoved(view);
        this.mChildrenByIds.remove(view.getId());
        g0.e viewWidget = getViewWidget(view);
        this.mLayoutWidget.f11421p0.remove(viewWidget);
        viewWidget.A();
        this.mConstraintHelpers.remove(view);
        this.mDirtyHierarchy = true;
    }

    public void parseLayoutDescription(int i6) {
        this.mConstraintLayoutSpec = new h(getContext(), this, i6);
    }

    @Override // android.view.View, android.view.ViewParent
    public void requestLayout() {
        this.mDirtyHierarchy = true;
        this.mLastMeasureWidth = -1;
        this.mLastMeasureHeight = -1;
        this.mLastMeasureWidthSize = -1;
        this.mLastMeasureHeightSize = -1;
        this.mLastMeasureWidthMode = 0;
        this.mLastMeasureHeightMode = 0;
        super.requestLayout();
    }

    public void resolveMeasuredDimension(int i6, int i10, int i11, int i12, boolean z2, boolean z3) {
        e eVar = this.mMeasurer;
        int i13 = eVar.f1524e;
        int iResolveSizeAndState = View.resolveSizeAndState(i11 + eVar.f1523d, i6, 0);
        int iResolveSizeAndState2 = View.resolveSizeAndState(i12 + i13, i10, 0) & 16777215;
        int iMin = Math.min(this.mMaxWidth, iResolveSizeAndState & 16777215);
        int iMin2 = Math.min(this.mMaxHeight, iResolveSizeAndState2);
        if (z2) {
            iMin |= 16777216;
        }
        if (z3) {
            iMin2 |= 16777216;
        }
        setMeasuredDimension(iMin, iMin2);
        this.mLastMeasureWidth = iMin;
        this.mLastMeasureHeight = iMin2;
    }

    /* JADX WARN: Code duplicated, block: B:148:0x02c6  */
    /* JADX WARN: Code duplicated, block: B:150:0x02d2  */
    /* JADX WARN: Code duplicated, block: B:153:0x02e1 A[LOOP:11: B:151:0x02db->B:153:0x02e1, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:155:0x0324  */
    /* JADX WARN: Code duplicated, block: B:158:0x0344  */
    /* JADX WARN: Code duplicated, block: B:159:0x034c  */
    /* JADX WARN: Code duplicated, block: B:161:0x0351  */
    /* JADX WARN: Code duplicated, block: B:162:0x0359  */
    /* JADX WARN: Code duplicated, block: B:164:0x035c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:165:0x035e  */
    /* JADX WARN: Code duplicated, block: B:166:0x0360  */
    /* JADX WARN: Code duplicated, block: B:168:0x0363  */
    /* JADX WARN: Code duplicated, block: B:169:0x0365  */
    /* JADX WARN: Code duplicated, block: B:171:0x036a  */
    /* JADX WARN: Code duplicated, block: B:177:0x037b  */
    /* JADX WARN: Code duplicated, block: B:179:0x038c  */
    /* JADX WARN: Code duplicated, block: B:17:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:195:0x03b7  */
    /* JADX WARN: Code duplicated, block: B:204:0x03d3  */
    /* JADX WARN: Code duplicated, block: B:20:0x00a4  */
    /* JADX WARN: Code duplicated, block: B:228:0x0408  */
    /* JADX WARN: Code duplicated, block: B:22:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:232:0x040d  */
    /* JADX WARN: Code duplicated, block: B:236:0x041e A[LOOP:4: B:235:0x041c->B:236:0x041e, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:239:0x042e  */
    /* JADX WARN: Code duplicated, block: B:241:0x0431 A[LOOP:5: B:240:0x042f->B:241:0x0431, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:244:0x044e  */
    /* JADX WARN: Code duplicated, block: B:245:0x0457  */
    /* JADX WARN: Code duplicated, block: B:247:0x045e  */
    /* JADX WARN: Code duplicated, block: B:249:0x0465  */
    /* JADX WARN: Code duplicated, block: B:24:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:250:0x0467  */
    /* JADX WARN: Code duplicated, block: B:253:0x046d  */
    /* JADX WARN: Code duplicated, block: B:254:0x046f  */
    /* JADX WARN: Code duplicated, block: B:257:0x048f A[LOOP:6: B:256:0x048d->B:257:0x048f, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:25:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:260:0x04a2  */
    /* JADX WARN: Code duplicated, block: B:262:0x04aa  */
    /* JADX WARN: Code duplicated, block: B:276:0x04d7  */
    /* JADX WARN: Code duplicated, block: B:279:0x04ee  */
    /* JADX WARN: Code duplicated, block: B:282:0x0507  */
    /* JADX WARN: Code duplicated, block: B:289:0x052f  */
    /* JADX WARN: Code duplicated, block: B:28:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:29:0x00c4  */
    /* JADX WARN: Code duplicated, block: B:303:0x0573 A[LOOP:7: B:259:0x04a0->B:303:0x0573, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:304:0x0584 A[PHI: r1
      0x0584: PHI (r1v6 int) = (r1v5 int), (r1v7 int) binds: [B:246:0x045c, B:338:0x0584] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:307:0x00fb A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:334:0x0411 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:339:0x0586 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:35:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:51:0x00fb A[PHI: r1 r7
      0x00fb: PHI (r1v3 androidx.constraintlayout.widget.e) = (r1v2 androidx.constraintlayout.widget.e), (r1v44 androidx.constraintlayout.widget.e) binds: [B:19:0x00a2, B:307:0x00fb] A[DONT_GENERATE, DONT_INLINE]
      0x00fb: PHI (r7v3 boolean) = (r7v2 boolean), (r7v68 boolean) binds: [B:19:0x00a2, B:307:0x00fb] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:60:0x010f  */
    public void resolveSystem(g0.f fVar, int i6, int i10, int i11) {
        int i12;
        int i13;
        fe.g gVar;
        e eVar;
        int size;
        int iO;
        int i14;
        boolean zO;
        boolean z2;
        e eVar2;
        boolean z3;
        boolean z9;
        int i15;
        boolean z10;
        boolean zQ;
        int i16;
        int i17;
        int size2;
        int i18;
        int i19;
        int i20;
        int i21;
        int[] iArr;
        int i22;
        int i23;
        int i24;
        int i25;
        int i26;
        int i27;
        int i28;
        boolean zI;
        int iMax;
        int iMax2;
        int i29;
        int i30;
        e eVar3;
        g0.e eVar4;
        int i31;
        e eVar5;
        int i32;
        int iO2;
        int i33;
        int iO3;
        int i34;
        int size3;
        boolean zS;
        e eVar6;
        int i35;
        ConstraintLayout constraintLayout;
        int childCount;
        int i36;
        int size4;
        int i37;
        g0.e eVar7;
        int iH;
        boolean z11;
        h0.j jVar;
        h0.l lVar;
        int iMin;
        int iMin2;
        h0.e eVar8;
        boolean z12;
        Object obj;
        int i38;
        int i39;
        int i40;
        int i41;
        boolean z13;
        boolean z14;
        boolean z15;
        int i42;
        g0.e eVar9;
        boolean z16;
        int[] iArr2;
        boolean z17;
        boolean z18;
        boolean z19;
        int mode = View.MeasureSpec.getMode(i10);
        int size5 = View.MeasureSpec.getSize(i10);
        int mode2 = View.MeasureSpec.getMode(i11);
        int size6 = View.MeasureSpec.getSize(i11);
        int iMax3 = Math.max(0, getPaddingTop());
        int iMax4 = Math.max(0, getPaddingBottom());
        int i43 = iMax3 + iMax4;
        int paddingWidth = getPaddingWidth();
        e eVar10 = this.mMeasurer;
        eVar10.f1521b = iMax3;
        eVar10.f1522c = iMax4;
        eVar10.f1523d = paddingWidth;
        eVar10.f1524e = i43;
        eVar10.f1525f = i10;
        eVar10.f1526g = i11;
        int iMax5 = Math.max(0, getPaddingStart());
        int iMax6 = Math.max(0, getPaddingEnd());
        if (iMax5 > 0 || iMax6 > 0) {
            if (!isRtl()) {
            }
            i12 = size5 - paddingWidth;
            i13 = size6 - i43;
            setSelfDimensionBehaviour(fVar, mode, i12, mode2, i13);
            fVar.f11409w0 = iMax6;
            fVar.f11410x0 = iMax3;
            gVar = fVar.f11403q0;
            gVar.getClass();
            eVar = fVar.f11406t0;
            size = fVar.f11421p0.size();
            iO = fVar.o();
            i14 = fVar.i();
            zO = zn.a.o(i6, 128);
            if (!zO || zn.a.o(i6, 64)) {
                z2 = true;
            } else {
                z2 = false;
            }
            if (z2) {
                i42 = 0;
                while (true) {
                    if (i42 < size) {
                        eVar9 = (g0.e) fVar.f11421p0.get(i42);
                        z16 = z2;
                        iArr2 = eVar9.f11392o0;
                        eVar2 = eVar;
                        if (iArr2[0] == 3) {
                            z17 = true;
                        } else {
                            z17 = false;
                        }
                        if (iArr2[1] == 3) {
                            z18 = true;
                        } else {
                            z18 = false;
                        }
                        if (z17 || !z18 || eVar9.V <= 0.0f) {
                            z19 = false;
                        } else {
                            z19 = true;
                        }
                        if ((eVar9.v() || !z19) && !((eVar9.w() && z19) || eVar9.v() || eVar9.w())) {
                            i42++;
                            z2 = z16;
                            eVar = eVar2;
                        } else {
                            z3 = false;
                        }
                    } else {
                        eVar2 = eVar;
                        z3 = z2;
                    }
                }
            } else {
                eVar2 = eVar;
                z3 = z2;
            }
            z9 = z3 & ((mode != 1073741824 && mode2 == 1073741824) || zO);
            if (z9) {
                int[] iArr3 = fVar.C;
                iMin = Math.min(iArr3[0], i12);
                iMin2 = Math.min(iArr3[1], i13);
                eVar8 = fVar.f11404r0;
                if (mode == 1073741824 && fVar.o() != iMin) {
                    fVar.K(iMin);
                    eVar8.f12590a = true;
                }
                if (mode2 == 1073741824 && fVar.i() != iMin2) {
                    fVar.H(iMin2);
                    eVar8.f12590a = true;
                }
                if (mode == 1073741824 || mode2 != 1073741824) {
                    iO = iO;
                    i15 = i14;
                    z10 = z9;
                    z12 = eVar8.f12590a;
                    obj = eVar8.f12592c;
                    if (z12) {
                        g0.f fVar2 = (g0.f) obj;
                        for (g0.e eVar11 : fVar2.f11421p0) {
                            eVar11.f();
                            eVar11.f11364a = false;
                            h0.j jVar2 = eVar11.f11370d;
                            jVar2.f12627e.f12608j = false;
                            jVar2.f12629g = false;
                            jVar2.n();
                            h0.l lVar2 = eVar11.f11372e;
                            lVar2.f12627e.f12608j = false;
                            lVar2.f12629g = false;
                            lVar2.m();
                        }
                        i38 = 0;
                        fVar2.f();
                        fVar2.f11364a = false;
                        h0.j jVar3 = fVar2.f11370d;
                        jVar3.f12627e.f12608j = false;
                        jVar3.f12629g = false;
                        jVar3.n();
                        h0.l lVar3 = fVar2.f11372e;
                        lVar3.f12627e.f12608j = false;
                        lVar3.f12629g = false;
                        lVar3.m();
                        eVar8.c();
                    } else {
                        i38 = 0;
                    }
                    eVar8.b((g0.f) eVar8.f12593d);
                    g0.f fVar3 = (g0.f) obj;
                    fVar3.X = i38;
                    fVar3.Y = i38;
                    fVar3.f11370d.f12630h.d(i38);
                    fVar3.f11372e.f12630h.d(i38);
                    i39 = 1073741824;
                    if (mode == 1073741824) {
                        i40 = 1;
                        zQ = fVar.Q(i38, zO) & true;
                        i41 = 1;
                    } else {
                        i40 = 1;
                        zQ = true;
                        i41 = 0;
                    }
                    if (mode2 == 1073741824) {
                        zQ &= fVar.Q(i40, zO);
                        i16 = i41 + 1;
                    } else {
                        i16 = i41;
                    }
                } else {
                    boolean z20 = zO & true;
                    boolean z21 = eVar8.f12590a;
                    Object obj2 = eVar8.f12592c;
                    if (z21 || eVar8.f12591b) {
                        g0.f fVar4 = (g0.f) obj2;
                        for (g0.e eVar12 : fVar4.f11421p0) {
                            eVar12.f();
                            eVar12.f11364a = false;
                            eVar12.f11370d.n();
                            eVar12.f11372e.m();
                        }
                        fVar4.f();
                        fVar4.f11364a = false;
                        fVar4.f11370d.n();
                        fVar4.f11372e.m();
                        eVar8.f12591b = false;
                    }
                    eVar8.b((g0.f) eVar8.f12593d);
                    g0.f fVar5 = (g0.f) obj2;
                    fVar5.X = 0;
                    fVar5.Y = 0;
                    int iH2 = fVar5.h(0);
                    int iH3 = fVar5.h(1);
                    if (eVar8.f12590a) {
                        eVar8.c();
                    }
                    int iP = fVar5.p();
                    int iQ = fVar5.q();
                    fVar5.f11370d.f12630h.d(iP);
                    fVar5.f11372e.f12630h.d(iQ);
                    eVar8.i();
                    Serializable serializable = eVar8.f12594e;
                    z10 = z9;
                    if (iH2 == 2 || iH3 == 2) {
                        if (z20) {
                            Iterator it = ((ArrayList) serializable).iterator();
                            while (it.hasNext()) {
                                if (!((h0.n) it.next()).k()) {
                                    z20 = false;
                                    break;
                                }
                            }
                        }
                        if (z20 && iH2 == 2) {
                            fVar5.I(1);
                            fVar5.K(eVar8.d(fVar5, 0));
                            fVar5.f11370d.f12627e.d(fVar5.o());
                        }
                        if (z20 && iH3 == 2) {
                            fVar5.J(1);
                            fVar5.H(eVar8.d(fVar5, 1));
                            fVar5.f11372e.f12627e.d(fVar5.i());
                        }
                    } else {
                        iO = iO;
                    }
                    int[] iArr4 = fVar5.f11392o0;
                    int i44 = iArr4[0];
                    i15 = i14;
                    if (i44 == 1 || i44 == 4) {
                        int iO4 = fVar5.o() + iP;
                        fVar5.f11370d.f12631i.d(iO4);
                        fVar5.f11370d.f12627e.d(iO4 - iP);
                        eVar8.i();
                        int i45 = iArr4[1];
                        if (i45 == 1 || i45 == 4) {
                            int i46 = fVar5.i() + iQ;
                            fVar5.f11372e.f12631i.d(i46);
                            fVar5.f11372e.f12627e.d(i46 - iQ);
                        }
                        eVar8.i();
                        z15 = true;
                    } else {
                        z15 = false;
                    }
                    ArrayList<h0.n> arrayList = (ArrayList) serializable;
                    for (h0.n nVar : arrayList) {
                        if (nVar.f12624b != fVar5 || nVar.f12629g) {
                            nVar.e();
                        }
                    }
                    Iterator it2 = arrayList.iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            zQ = true;
                            break;
                        }
                        h0.n nVar2 = (h0.n) it2.next();
                        if (z15 || nVar2.f12624b != fVar5) {
                            if (!nVar2.f12630h.f12608j || ((!nVar2.f12631i.f12608j && !(nVar2 instanceof h0.h)) || (!nVar2.f12627e.f12608j && !(nVar2 instanceof h0.c) && !(nVar2 instanceof h0.h)))) {
                                zQ = false;
                                break;
                            }
                        }
                    }
                    fVar5.I(iH2);
                    fVar5.J(iH3);
                    i39 = 1073741824;
                    i16 = 2;
                }
                if (zQ) {
                    if (mode == i39) {
                        z13 = true;
                    } else {
                        z13 = false;
                    }
                    if (mode2 == i39) {
                        z14 = true;
                    } else {
                        z14 = false;
                    }
                    fVar.L(z13, z14);
                }
            } else {
                iO = iO;
                i15 = i14;
                z10 = z9;
                zQ = false;
                i16 = 0;
            }
            if (zQ || i16 != 2) {
                i17 = fVar.C0;
                if (size > 0) {
                    size3 = fVar.f11421p0.size();
                    zS = fVar.S(64);
                    eVar6 = fVar.f11406t0;
                    for (i35 = 0; i35 < size3; i35++) {
                        eVar7 = (g0.e) fVar.f11421p0.get(i35);
                        if (!(eVar7 instanceof g0.g) && !(eVar7 instanceof g0.a)) {
                            eVar7.getClass();
                            if (zS || (jVar = eVar7.f11370d) == null || (lVar = eVar7.f11372e) == null || !jVar.f12627e.f12608j || !lVar.f12627e.f12608j) {
                                iH = eVar7.h(0);
                                int iH4 = eVar7.h(1);
                                if (iH == 3 || eVar7.f11395r == 1 || iH4 != 3 || eVar7.f11396s == 1) {
                                    z11 = false;
                                } else {
                                    z11 = true;
                                }
                                if (z11 && fVar.S(1)) {
                                    if (iH == 3 && eVar7.f11395r == 0 && iH4 != 3 && !eVar7.v()) {
                                        z11 = true;
                                    }
                                    if (iH4 == 3 && eVar7.f11396s == 0 && iH != 3 && !eVar7.v()) {
                                        z11 = true;
                                    }
                                    if (iH == 3 || iH4 == 3) {
                                        if (eVar7.V > 0.0f) {
                                            z11 = true;
                                        }
                                    }
                                    if (!z11) {
                                        gVar.i(0, eVar7, eVar6);
                                    }
                                }
                                if (!z11) {
                                    gVar.i(0, eVar7, eVar6);
                                }
                            }
                        }
                    }
                    constraintLayout = eVar6.f1520a;
                    childCount = constraintLayout.getChildCount();
                    for (i36 = 0; i36 < childCount; i36++) {
                        constraintLayout.getChildAt(i36);
                    }
                    size4 = constraintLayout.mConstraintHelpers.size();
                    if (size4 > 0) {
                        for (i37 = 0; i37 < size4; i37++) {
                            ((b) constraintLayout.mConstraintHelpers.get(i37)).getClass();
                        }
                    }
                }
                gVar.l(fVar);
                size2 = ((ArrayList) gVar.f11185h).size();
                if (size > 0) {
                    i18 = iO;
                    i19 = i15;
                    i20 = 0;
                    gVar.j(fVar, 0, i18, i19);
                } else {
                    i18 = iO;
                    i19 = i15;
                    i20 = 0;
                }
                if (size2 > 0) {
                    iArr = fVar.f11392o0;
                    if (iArr[i20] == 2) {
                        i22 = 1;
                    } else {
                        i22 = i20;
                    }
                    if (iArr[1] == 2) {
                        i23 = 1;
                    } else {
                        i23 = i20;
                    }
                    int iMax7 = Math.max(fVar.o(), ((g0.f) gVar.f11187j).f11365a0);
                    int iMax8 = Math.max(fVar.i(), ((g0.f) gVar.f11187j).f11367b0);
                    for (i24 = i20; i24 < size2; i24++) {
                    }
                    i25 = iMax8;
                    i27 = iMax7;
                    i28 = i20;
                    for (i26 = 2; i28 < i26; i26 = 2) {
                        zI = i20;
                        iMax = i25;
                        iMax2 = i27;
                        i29 = zI;
                        while (i29 < size2) {
                            eVar4 = (g0.e) ((ArrayList) gVar.f11185h).get(i29);
                            if (!(eVar4 instanceof g0.h) || (eVar4 instanceof g0.g) || eVar4.f0 == 8 || (z10 && eVar4.f11370d.f12627e.f12608j && eVar4.f11372e.f12627e.f12608j)) {
                                i31 = size2;
                                eVar5 = eVar2;
                                i32 = i17;
                            } else {
                                iO2 = eVar4.o();
                                i33 = eVar4.i();
                                int i47 = eVar4.Z;
                                i31 = size2;
                                e eVar13 = eVar2;
                                i32 = i17;
                                zI |= gVar.i(i28 == 1 ? 2 : 1, eVar4, eVar13);
                                iO3 = eVar4.o();
                                eVar5 = eVar13;
                                i34 = eVar4.i();
                                if (iO3 != iO2) {
                                    eVar4.K(iO3);
                                    if (i22 != 0 && eVar4.p() + eVar4.T > iMax2) {
                                        iMax2 = Math.max(iMax2, eVar4.g(g0.c.RIGHT).d() + eVar4.p() + eVar4.T);
                                    }
                                    zI = 1;
                                }
                                if (i34 != i33) {
                                    eVar4.H(i34);
                                    if (i23 != 0 && eVar4.q() + eVar4.U > iMax) {
                                        iMax = Math.max(iMax, eVar4.g(g0.c.BOTTOM).d() + eVar4.q() + eVar4.U);
                                    }
                                    zI = 1;
                                }
                                if (!eVar4.E && i47 != eVar4.Z) {
                                    zI = 1;
                                }
                            }
                            i29++;
                            size2 = i31;
                            i17 = i32;
                            eVar2 = eVar5;
                        }
                        i30 = size2;
                        eVar3 = eVar2;
                        i21 = i17;
                        if (zI != 0) {
                            i28++;
                            gVar.j(fVar, i28, i18, i19);
                            size2 = i30;
                            i27 = iMax2;
                            i25 = iMax;
                            i17 = i21;
                            eVar2 = eVar3;
                            i20 = 0;
                        }
                    }
                    i21 = i17;
                } else {
                    i21 = i17;
                }
                fVar.C0 = i21;
                e0.d.f9143p = fVar.S(AppTransitionParams.TransitionParams.FLAG_ALPHA);
            }
            return;
        }
        iMax5 = Math.max(0, getPaddingLeft());
        iMax6 = iMax5;
        i12 = size5 - paddingWidth;
        i13 = size6 - i43;
        setSelfDimensionBehaviour(fVar, mode, i12, mode2, i13);
        fVar.f11409w0 = iMax6;
        fVar.f11410x0 = iMax3;
        gVar = fVar.f11403q0;
        gVar.getClass();
        eVar = fVar.f11406t0;
        size = fVar.f11421p0.size();
        iO = fVar.o();
        i14 = fVar.i();
        zO = zn.a.o(i6, 128);
        if (zO) {
            z2 = true;
        } else {
            z2 = true;
        }
        if (z2) {
            i42 = 0;
            while (true) {
                if (i42 < size) {
                    eVar9 = (g0.e) fVar.f11421p0.get(i42);
                    z16 = z2;
                    iArr2 = eVar9.f11392o0;
                    eVar2 = eVar;
                    if (iArr2[0] == 3) {
                        z17 = true;
                    } else {
                        z17 = false;
                    }
                    if (iArr2[1] == 3) {
                        z18 = true;
                    } else {
                        z18 = false;
                    }
                    if (z17) {
                        z19 = false;
                    } else {
                        z19 = false;
                    }
                    if (eVar9.v()) {
                        i42++;
                        z2 = z16;
                        eVar = eVar2;
                    } else {
                        i42++;
                        z2 = z16;
                        eVar = eVar2;
                    }
                    z3 = false;
                } else {
                    eVar2 = eVar;
                    z3 = z2;
                }
            }
        } else {
            eVar2 = eVar;
            z3 = z2;
        }
        z9 = z3 & ((mode != 1073741824 && mode2 == 1073741824) || zO);
        if (z9) {
            int[] iArr5 = fVar.C;
            iMin = Math.min(iArr5[0], i12);
            iMin2 = Math.min(iArr5[1], i13);
            eVar8 = fVar.f11404r0;
            if (mode == 1073741824) {
                fVar.K(iMin);
                eVar8.f12590a = true;
            }
            if (mode2 == 1073741824) {
                fVar.H(iMin2);
                eVar8.f12590a = true;
            }
            if (mode == 1073741824) {
                iO = iO;
                i15 = i14;
                z10 = z9;
                z12 = eVar8.f12590a;
                obj = eVar8.f12592c;
                if (z12) {
                    g0.f fVar6 = (g0.f) obj;
                    while (r4.hasNext()) {
                        eVar11.f();
                        eVar11.f11364a = false;
                        h0.j jVar4 = eVar11.f11370d;
                        jVar4.f12627e.f12608j = false;
                        jVar4.f12629g = false;
                        jVar4.n();
                        h0.l lVar4 = eVar11.f11372e;
                        lVar4.f12627e.f12608j = false;
                        lVar4.f12629g = false;
                        lVar4.m();
                    }
                    i38 = 0;
                    fVar6.f();
                    fVar6.f11364a = false;
                    h0.j jVar5 = fVar6.f11370d;
                    jVar5.f12627e.f12608j = false;
                    jVar5.f12629g = false;
                    jVar5.n();
                    h0.l lVar5 = fVar6.f11372e;
                    lVar5.f12627e.f12608j = false;
                    lVar5.f12629g = false;
                    lVar5.m();
                    eVar8.c();
                } else {
                    i38 = 0;
                }
                eVar8.b((g0.f) eVar8.f12593d);
                g0.f fVar7 = (g0.f) obj;
                fVar7.X = i38;
                fVar7.Y = i38;
                fVar7.f11370d.f12630h.d(i38);
                fVar7.f11372e.f12630h.d(i38);
                i39 = 1073741824;
                if (mode == 1073741824) {
                    i40 = 1;
                    zQ = fVar.Q(i38, zO) & true;
                    i41 = 1;
                } else {
                    i40 = 1;
                    zQ = true;
                    i41 = 0;
                }
                if (mode2 == 1073741824) {
                    zQ &= fVar.Q(i40, zO);
                    i16 = i41 + 1;
                } else {
                    i16 = i41;
                }
            } else {
                iO = iO;
                i15 = i14;
                z10 = z9;
                z12 = eVar8.f12590a;
                obj = eVar8.f12592c;
                if (z12) {
                    g0.f fVar8 = (g0.f) obj;
                    while (r4.hasNext()) {
                        eVar11.f();
                        eVar11.f11364a = false;
                        h0.j jVar6 = eVar11.f11370d;
                        jVar6.f12627e.f12608j = false;
                        jVar6.f12629g = false;
                        jVar6.n();
                        h0.l lVar6 = eVar11.f11372e;
                        lVar6.f12627e.f12608j = false;
                        lVar6.f12629g = false;
                        lVar6.m();
                    }
                    i38 = 0;
                    fVar8.f();
                    fVar8.f11364a = false;
                    h0.j jVar7 = fVar8.f11370d;
                    jVar7.f12627e.f12608j = false;
                    jVar7.f12629g = false;
                    jVar7.n();
                    h0.l lVar7 = fVar8.f11372e;
                    lVar7.f12627e.f12608j = false;
                    lVar7.f12629g = false;
                    lVar7.m();
                    eVar8.c();
                } else {
                    i38 = 0;
                }
                eVar8.b((g0.f) eVar8.f12593d);
                g0.f fVar9 = (g0.f) obj;
                fVar9.X = i38;
                fVar9.Y = i38;
                fVar9.f11370d.f12630h.d(i38);
                fVar9.f11372e.f12630h.d(i38);
                i39 = 1073741824;
                if (mode == 1073741824) {
                    i40 = 1;
                    zQ = fVar.Q(i38, zO) & true;
                    i41 = 1;
                } else {
                    i40 = 1;
                    zQ = true;
                    i41 = 0;
                }
                if (mode2 == 1073741824) {
                    zQ &= fVar.Q(i40, zO);
                    i16 = i41 + 1;
                } else {
                    i16 = i41;
                }
            }
            if (zQ) {
                if (mode == i39) {
                    z13 = true;
                } else {
                    z13 = false;
                }
                if (mode2 == i39) {
                    z14 = true;
                } else {
                    z14 = false;
                }
                fVar.L(z13, z14);
            }
        } else {
            iO = iO;
            i15 = i14;
            z10 = z9;
            zQ = false;
            i16 = 0;
        }
        if (zQ) {
        }
        i17 = fVar.C0;
        if (size > 0) {
            size3 = fVar.f11421p0.size();
            zS = fVar.S(64);
            eVar6 = fVar.f11406t0;
            while (i35 < size3) {
                eVar7 = (g0.e) fVar.f11421p0.get(i35);
                if (!(eVar7 instanceof g0.g)) {
                    eVar7.getClass();
                    if (zS) {
                    }
                    iH = eVar7.h(0);
                    int iH5 = eVar7.h(1);
                    if (iH == 3) {
                        z11 = false;
                    } else {
                        z11 = false;
                    }
                    if (z11) {
                    }
                    if (!z11) {
                        gVar.i(0, eVar7, eVar6);
                    }
                }
            }
            constraintLayout = eVar6.f1520a;
            childCount = constraintLayout.getChildCount();
            while (i36 < childCount) {
                constraintLayout.getChildAt(i36);
            }
            size4 = constraintLayout.mConstraintHelpers.size();
            if (size4 > 0) {
                while (i37 < size4) {
                    ((b) constraintLayout.mConstraintHelpers.get(i37)).getClass();
                }
            }
        }
        gVar.l(fVar);
        size2 = ((ArrayList) gVar.f11185h).size();
        if (size > 0) {
            i18 = iO;
            i19 = i15;
            i20 = 0;
            gVar.j(fVar, 0, i18, i19);
        } else {
            i18 = iO;
            i19 = i15;
            i20 = 0;
        }
        if (size2 > 0) {
            iArr = fVar.f11392o0;
            if (iArr[i20] == 2) {
                i22 = 1;
            } else {
                i22 = i20;
            }
            if (iArr[1] == 2) {
                i23 = 1;
            } else {
                i23 = i20;
            }
            int iMax9 = Math.max(fVar.o(), ((g0.f) gVar.f11187j).f11365a0);
            int iMax10 = Math.max(fVar.i(), ((g0.f) gVar.f11187j).f11367b0);
            while (i24 < size2) {
            }
            i25 = iMax10;
            i27 = iMax9;
            i28 = i20;
            while (i28 < i26) {
                zI = i20;
                iMax = i25;
                iMax2 = i27;
                i29 = zI;
                while (i29 < size2) {
                    eVar4 = (g0.e) ((ArrayList) gVar.f11185h).get(i29);
                    if (!(eVar4 instanceof g0.h)) {
                        i31 = size2;
                        eVar5 = eVar2;
                        i32 = i17;
                    } else {
                        iO2 = eVar4.o();
                        i33 = eVar4.i();
                        int i48 = eVar4.Z;
                        i31 = size2;
                        e eVar14 = eVar2;
                        i32 = i17;
                        zI |= gVar.i(i28 == 1 ? 2 : 1, eVar4, eVar14);
                        iO3 = eVar4.o();
                        eVar5 = eVar14;
                        i34 = eVar4.i();
                        if (iO3 != iO2) {
                            eVar4.K(iO3);
                            if (i22 != 0) {
                                iMax2 = Math.max(iMax2, eVar4.g(g0.c.RIGHT).d() + eVar4.p() + eVar4.T);
                            }
                            zI = 1;
                        }
                        if (i34 != i33) {
                            eVar4.H(i34);
                            if (i23 != 0) {
                                iMax = Math.max(iMax, eVar4.g(g0.c.BOTTOM).d() + eVar4.q() + eVar4.U);
                            }
                            zI = 1;
                        }
                        if (!eVar4.E) {
                        }
                    }
                    i29++;
                    size2 = i31;
                    i17 = i32;
                    eVar2 = eVar5;
                }
                i30 = size2;
                eVar3 = eVar2;
                i21 = i17;
                if (zI != 0) {
                    i28++;
                    gVar.j(fVar, i28, i18, i19);
                    size2 = i30;
                    i27 = iMax2;
                    i25 = iMax;
                    i17 = i21;
                    eVar2 = eVar3;
                    i20 = 0;
                }
            }
            i21 = i17;
        } else {
            i21 = i17;
        }
        fVar.C0 = i21;
        e0.d.f9143p = fVar.S(AppTransitionParams.TransitionParams.FLAG_ALPHA);
    }

    public void setConstraintSet(o oVar) {
        this.mConstraintSet = oVar;
    }

    public void setDesignInformation(int i6, Object obj, Object obj2) {
        if (i6 == 0 && (obj instanceof String) && (obj2 instanceof Integer)) {
            if (this.mDesignIds == null) {
                this.mDesignIds = new HashMap<>();
            }
            String strSubstring = (String) obj;
            int iIndexOf = strSubstring.indexOf("/");
            if (iIndexOf != -1) {
                strSubstring = strSubstring.substring(iIndexOf + 1);
            }
            this.mDesignIds.put(strSubstring, Integer.valueOf(((Integer) obj2).intValue()));
        }
    }

    @Override // android.view.View
    public void setId(int i6) {
        this.mChildrenByIds.remove(getId());
        super.setId(i6);
        this.mChildrenByIds.put(getId(), this);
    }

    public void setMaxHeight(int i6) {
        if (i6 == this.mMaxHeight) {
            return;
        }
        this.mMaxHeight = i6;
        requestLayout();
    }

    public void setMaxWidth(int i6) {
        if (i6 == this.mMaxWidth) {
            return;
        }
        this.mMaxWidth = i6;
        requestLayout();
    }

    public void setMinHeight(int i6) {
        if (i6 == this.mMinHeight) {
            return;
        }
        this.mMinHeight = i6;
        requestLayout();
    }

    public void setMinWidth(int i6) {
        if (i6 == this.mMinWidth) {
            return;
        }
        this.mMinWidth = i6;
        requestLayout();
    }

    public void setOnConstraintsChanged(p pVar) {
        h hVar = this.mConstraintLayoutSpec;
        if (hVar != null) {
            hVar.getClass();
        }
    }

    public void setOptimizationLevel(int i6) {
        this.mOptimizationLevel = i6;
        g0.f fVar = this.mLayoutWidget;
        fVar.C0 = i6;
        e0.d.f9143p = fVar.S(AppTransitionParams.TransitionParams.FLAG_ALPHA);
    }

    /* JADX WARN: Code duplicated, block: B:16:0x003b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:17:0x003d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:18:0x003f  */
    /* JADX WARN: Code duplicated, block: B:19:0x0041  */
    /* JADX WARN: Code duplicated, block: B:20:0x004a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:21:0x004c  */
    /* JADX WARN: Code duplicated, block: B:23:0x0055 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:24:0x0057  */
    /* JADX WARN: Code duplicated, block: B:28:0x0064  */
    /* JADX WARN: Code duplicated, block: B:30:0x006a  */
    /* JADX WARN: Code duplicated, block: B:33:0x0093  */
    /* JADX WARN: Code duplicated, block: B:34:0x0096  */
    /* JADX WARN: Code duplicated, block: B:37:0x009d  */
    /* JADX WARN: Code duplicated, block: B:38:0x00a0  */
    public void setSelfDimensionBehaviour(g0.f fVar, int i6, int i10, int i11, int i12) {
        int iMin;
        int i13;
        int iMin2;
        int i14;
        int i15;
        int i16;
        e eVar = this.mMeasurer;
        int i17 = eVar.f1524e;
        int i18 = eVar.f1523d;
        int childCount = getChildCount();
        int i19 = 2;
        if (i6 != Integer.MIN_VALUE) {
            if (i6 != 0) {
                if (i6 != 1073741824) {
                    i16 = 1;
                } else {
                    iMin = Math.min(this.mMaxWidth - i18, i10);
                    i13 = 1;
                }
                if (i11 != Integer.MIN_VALUE) {
                    if (i11 == 0) {
                        if (childCount == 0) {
                            i12 = Math.max(0, this.mMinHeight);
                        }
                        if (iMin == fVar.o()) {
                            fVar.f11404r0.f12591b = true;
                        } else {
                            fVar.f11404r0.f12591b = true;
                        }
                        fVar.X = 0;
                        fVar.Y = 0;
                        int i20 = this.mMaxWidth - i18;
                        int[] iArr = fVar.C;
                        iArr[0] = i20;
                        iArr[1] = this.mMaxHeight - i17;
                        fVar.f11365a0 = 0;
                        fVar.f11367b0 = 0;
                        fVar.I(i13);
                        fVar.K(iMin);
                        fVar.J(i19);
                        fVar.H(iMin2);
                        i14 = this.mMinWidth - i18;
                        if (i14 < 0) {
                            fVar.f11365a0 = 0;
                        } else {
                            fVar.f11365a0 = i14;
                        }
                        i15 = this.mMinHeight - i17;
                        if (i15 < 0) {
                            fVar.f11367b0 = 0;
                        } else {
                            fVar.f11367b0 = i15;
                        }
                    }
                    if (i11 != 1073741824) {
                        i19 = 1;
                    } else {
                        iMin2 = Math.min(this.mMaxHeight - i17, i12);
                        i19 = 1;
                    }
                    if (iMin == fVar.o() || iMin2 != fVar.i()) {
                        fVar.f11404r0.f12591b = true;
                    }
                    fVar.X = 0;
                    fVar.Y = 0;
                    int i21 = this.mMaxWidth - i18;
                    int[] iArr2 = fVar.C;
                    iArr2[0] = i21;
                    iArr2[1] = this.mMaxHeight - i17;
                    fVar.f11365a0 = 0;
                    fVar.f11367b0 = 0;
                    fVar.I(i13);
                    fVar.K(iMin);
                    fVar.J(i19);
                    fVar.H(iMin2);
                    i14 = this.mMinWidth - i18;
                    if (i14 < 0) {
                        fVar.f11365a0 = 0;
                    } else {
                        fVar.f11365a0 = i14;
                    }
                    i15 = this.mMinHeight - i17;
                    if (i15 < 0) {
                        fVar.f11367b0 = 0;
                    } else {
                        fVar.f11367b0 = i15;
                    }
                    iMin2 = 0;
                    if (iMin == fVar.o()) {
                        fVar.f11404r0.f12591b = true;
                    } else {
                        fVar.f11404r0.f12591b = true;
                    }
                    fVar.X = 0;
                    fVar.Y = 0;
                    int i22 = this.mMaxWidth - i18;
                    int[] iArr3 = fVar.C;
                    iArr3[0] = i22;
                    iArr3[1] = this.mMaxHeight - i17;
                    fVar.f11365a0 = 0;
                    fVar.f11367b0 = 0;
                    fVar.I(i13);
                    fVar.K(iMin);
                    fVar.J(i19);
                    fVar.H(iMin2);
                    i14 = this.mMinWidth - i18;
                    if (i14 < 0) {
                        fVar.f11365a0 = 0;
                    } else {
                        fVar.f11365a0 = i14;
                    }
                    i15 = this.mMinHeight - i17;
                    if (i15 < 0) {
                        fVar.f11367b0 = 0;
                    } else {
                        fVar.f11367b0 = i15;
                    }
                }
                if (childCount == 0) {
                    i12 = Math.max(0, this.mMinHeight);
                }
                iMin2 = i12;
                if (iMin == fVar.o()) {
                    fVar.f11404r0.f12591b = true;
                } else {
                    fVar.f11404r0.f12591b = true;
                }
                fVar.X = 0;
                fVar.Y = 0;
                int i23 = this.mMaxWidth - i18;
                int[] iArr4 = fVar.C;
                iArr4[0] = i23;
                iArr4[1] = this.mMaxHeight - i17;
                fVar.f11365a0 = 0;
                fVar.f11367b0 = 0;
                fVar.I(i13);
                fVar.K(iMin);
                fVar.J(i19);
                fVar.H(iMin2);
                i14 = this.mMinWidth - i18;
                if (i14 < 0) {
                    fVar.f11365a0 = 0;
                } else {
                    fVar.f11365a0 = i14;
                }
                i15 = this.mMinHeight - i17;
                if (i15 < 0) {
                    fVar.f11367b0 = 0;
                } else {
                    fVar.f11367b0 = i15;
                }
            }
            if (childCount == 0) {
                i10 = Math.max(0, this.mMinWidth);
            } else {
                i16 = 2;
            }
            i13 = i16;
            iMin = 0;
            if (i11 != Integer.MIN_VALUE) {
                if (i11 == 0) {
                    if (childCount == 0) {
                        i12 = Math.max(0, this.mMinHeight);
                    }
                    if (iMin == fVar.o()) {
                        fVar.f11404r0.f12591b = true;
                    } else {
                        fVar.f11404r0.f12591b = true;
                    }
                    fVar.X = 0;
                    fVar.Y = 0;
                    int i24 = this.mMaxWidth - i18;
                    int[] iArr5 = fVar.C;
                    iArr5[0] = i24;
                    iArr5[1] = this.mMaxHeight - i17;
                    fVar.f11365a0 = 0;
                    fVar.f11367b0 = 0;
                    fVar.I(i13);
                    fVar.K(iMin);
                    fVar.J(i19);
                    fVar.H(iMin2);
                    i14 = this.mMinWidth - i18;
                    if (i14 < 0) {
                        fVar.f11365a0 = 0;
                    } else {
                        fVar.f11365a0 = i14;
                    }
                    i15 = this.mMinHeight - i17;
                    if (i15 < 0) {
                        fVar.f11367b0 = 0;
                    } else {
                        fVar.f11367b0 = i15;
                    }
                }
                if (i11 != 1073741824) {
                    i19 = 1;
                } else {
                    iMin2 = Math.min(this.mMaxHeight - i17, i12);
                    i19 = 1;
                }
                if (iMin == fVar.o()) {
                    fVar.f11404r0.f12591b = true;
                } else {
                    fVar.f11404r0.f12591b = true;
                }
                fVar.X = 0;
                fVar.Y = 0;
                int i25 = this.mMaxWidth - i18;
                int[] iArr6 = fVar.C;
                iArr6[0] = i25;
                iArr6[1] = this.mMaxHeight - i17;
                fVar.f11365a0 = 0;
                fVar.f11367b0 = 0;
                fVar.I(i13);
                fVar.K(iMin);
                fVar.J(i19);
                fVar.H(iMin2);
                i14 = this.mMinWidth - i18;
                if (i14 < 0) {
                    fVar.f11365a0 = 0;
                } else {
                    fVar.f11365a0 = i14;
                }
                i15 = this.mMinHeight - i17;
                if (i15 < 0) {
                    fVar.f11367b0 = 0;
                } else {
                    fVar.f11367b0 = i15;
                }
                iMin2 = 0;
                if (iMin == fVar.o()) {
                    fVar.f11404r0.f12591b = true;
                } else {
                    fVar.f11404r0.f12591b = true;
                }
                fVar.X = 0;
                fVar.Y = 0;
                int i26 = this.mMaxWidth - i18;
                int[] iArr7 = fVar.C;
                iArr7[0] = i26;
                iArr7[1] = this.mMaxHeight - i17;
                fVar.f11365a0 = 0;
                fVar.f11367b0 = 0;
                fVar.I(i13);
                fVar.K(iMin);
                fVar.J(i19);
                fVar.H(iMin2);
                i14 = this.mMinWidth - i18;
                if (i14 < 0) {
                    fVar.f11365a0 = 0;
                } else {
                    fVar.f11365a0 = i14;
                }
                i15 = this.mMinHeight - i17;
                if (i15 < 0) {
                    fVar.f11367b0 = 0;
                } else {
                    fVar.f11367b0 = i15;
                }
            }
            if (childCount == 0) {
                i12 = Math.max(0, this.mMinHeight);
            }
            iMin2 = i12;
            if (iMin == fVar.o()) {
                fVar.f11404r0.f12591b = true;
            } else {
                fVar.f11404r0.f12591b = true;
            }
            fVar.X = 0;
            fVar.Y = 0;
            int i27 = this.mMaxWidth - i18;
            int[] iArr8 = fVar.C;
            iArr8[0] = i27;
            iArr8[1] = this.mMaxHeight - i17;
            fVar.f11365a0 = 0;
            fVar.f11367b0 = 0;
            fVar.I(i13);
            fVar.K(iMin);
            fVar.J(i19);
            fVar.H(iMin2);
            i14 = this.mMinWidth - i18;
            if (i14 < 0) {
                fVar.f11365a0 = 0;
            } else {
                fVar.f11365a0 = i14;
            }
            i15 = this.mMinHeight - i17;
            if (i15 < 0) {
                fVar.f11367b0 = 0;
            } else {
                fVar.f11367b0 = i15;
            }
        }
        if (childCount == 0) {
            i10 = Math.max(0, this.mMinWidth);
        }
        iMin = i10;
        i13 = 2;
        if (i11 != Integer.MIN_VALUE) {
            if (i11 == 0) {
                if (childCount == 0) {
                    i12 = Math.max(0, this.mMinHeight);
                }
                if (iMin == fVar.o()) {
                    fVar.f11404r0.f12591b = true;
                } else {
                    fVar.f11404r0.f12591b = true;
                }
                fVar.X = 0;
                fVar.Y = 0;
                int i28 = this.mMaxWidth - i18;
                int[] iArr9 = fVar.C;
                iArr9[0] = i28;
                iArr9[1] = this.mMaxHeight - i17;
                fVar.f11365a0 = 0;
                fVar.f11367b0 = 0;
                fVar.I(i13);
                fVar.K(iMin);
                fVar.J(i19);
                fVar.H(iMin2);
                i14 = this.mMinWidth - i18;
                if (i14 < 0) {
                    fVar.f11365a0 = 0;
                } else {
                    fVar.f11365a0 = i14;
                }
                i15 = this.mMinHeight - i17;
                if (i15 < 0) {
                    fVar.f11367b0 = 0;
                } else {
                    fVar.f11367b0 = i15;
                }
            }
            if (i11 != 1073741824) {
                i19 = 1;
            } else {
                iMin2 = Math.min(this.mMaxHeight - i17, i12);
                i19 = 1;
            }
            if (iMin == fVar.o()) {
                fVar.f11404r0.f12591b = true;
            } else {
                fVar.f11404r0.f12591b = true;
            }
            fVar.X = 0;
            fVar.Y = 0;
            int i29 = this.mMaxWidth - i18;
            int[] iArr10 = fVar.C;
            iArr10[0] = i29;
            iArr10[1] = this.mMaxHeight - i17;
            fVar.f11365a0 = 0;
            fVar.f11367b0 = 0;
            fVar.I(i13);
            fVar.K(iMin);
            fVar.J(i19);
            fVar.H(iMin2);
            i14 = this.mMinWidth - i18;
            if (i14 < 0) {
                fVar.f11365a0 = 0;
            } else {
                fVar.f11365a0 = i14;
            }
            i15 = this.mMinHeight - i17;
            if (i15 < 0) {
                fVar.f11367b0 = 0;
            } else {
                fVar.f11367b0 = i15;
            }
            iMin2 = 0;
            if (iMin == fVar.o()) {
                fVar.f11404r0.f12591b = true;
            } else {
                fVar.f11404r0.f12591b = true;
            }
            fVar.X = 0;
            fVar.Y = 0;
            int i210 = this.mMaxWidth - i18;
            int[] iArr11 = fVar.C;
            iArr11[0] = i210;
            iArr11[1] = this.mMaxHeight - i17;
            fVar.f11365a0 = 0;
            fVar.f11367b0 = 0;
            fVar.I(i13);
            fVar.K(iMin);
            fVar.J(i19);
            fVar.H(iMin2);
            i14 = this.mMinWidth - i18;
            if (i14 < 0) {
                fVar.f11365a0 = 0;
            } else {
                fVar.f11365a0 = i14;
            }
            i15 = this.mMinHeight - i17;
            if (i15 < 0) {
                fVar.f11367b0 = 0;
            } else {
                fVar.f11367b0 = i15;
            }
        }
        if (childCount == 0) {
            i12 = Math.max(0, this.mMinHeight);
        }
        iMin2 = i12;
        if (iMin == fVar.o()) {
            fVar.f11404r0.f12591b = true;
        } else {
            fVar.f11404r0.f12591b = true;
        }
        fVar.X = 0;
        fVar.Y = 0;
        int i211 = this.mMaxWidth - i18;
        int[] iArr12 = fVar.C;
        iArr12[0] = i211;
        iArr12[1] = this.mMaxHeight - i17;
        fVar.f11365a0 = 0;
        fVar.f11367b0 = 0;
        fVar.I(i13);
        fVar.K(iMin);
        fVar.J(i19);
        fVar.H(iMin2);
        i14 = this.mMinWidth - i18;
        if (i14 < 0) {
            fVar.f11365a0 = 0;
        } else {
            fVar.f11365a0 = i14;
        }
        i15 = this.mMinHeight - i17;
        if (i15 < 0) {
            fVar.f11367b0 = 0;
        } else {
            fVar.f11367b0 = i15;
        }
    }

    public void setState(int i6, int i10, int i11) {
        h hVar = this.mConstraintLayoutSpec;
        if (hVar != null) {
            float f10 = i10;
            float f11 = i11;
            int i12 = hVar.f1539b;
            SparseArray sparseArray = hVar.f1541d;
            int i13 = 0;
            ConstraintLayout constraintLayout = hVar.f1538a;
            if (i12 == i6) {
                f fVar = i6 == -1 ? (f) sparseArray.valueAt(0) : (f) sparseArray.get(i12);
                int i14 = hVar.f1540c;
                if (i14 == -1 || !((g) fVar.f1529b.get(i14)).a(f10, f11)) {
                    while (true) {
                        ArrayList arrayList = fVar.f1529b;
                        if (i13 >= arrayList.size()) {
                            i13 = -1;
                            break;
                        } else if (((g) arrayList.get(i13)).a(f10, f11)) {
                            break;
                        } else {
                            i13++;
                        }
                    }
                    if (hVar.f1540c == i13) {
                        return;
                    }
                    ArrayList arrayList2 = fVar.f1529b;
                    o oVar = i13 == -1 ? null : ((g) arrayList2.get(i13)).f1537f;
                    if (i13 != -1) {
                        int i15 = ((g) arrayList2.get(i13)).f1536e;
                    }
                    if (oVar == null) {
                        return;
                    }
                    hVar.f1540c = i13;
                    oVar.a(constraintLayout);
                    return;
                }
                return;
            }
            hVar.f1539b = i6;
            f fVar2 = (f) sparseArray.get(i6);
            while (true) {
                ArrayList arrayList3 = fVar2.f1529b;
                if (i13 >= arrayList3.size()) {
                    i13 = -1;
                    break;
                } else if (((g) arrayList3.get(i13)).a(f10, f11)) {
                    break;
                } else {
                    i13++;
                }
            }
            ArrayList arrayList4 = fVar2.f1529b;
            o oVar2 = i13 == -1 ? fVar2.f1531d : ((g) arrayList4.get(i13)).f1537f;
            if (i13 != -1) {
                int i16 = ((g) arrayList4.get(i13)).f1536e;
            }
            if (oVar2 != null) {
                hVar.f1540c = i13;
                oVar2.a(constraintLayout);
                return;
            }
            Log.v("ConstraintLayoutStates", "NO Constraint set found ! id=" + i6 + ", dim =" + f10 + ", " + f11);
        }
    }

    @Override // android.view.ViewGroup
    public boolean shouldDelayChildPressedState() {
        return false;
    }

    @Override // android.view.ViewGroup
    public d generateDefaultLayoutParams() {
        return new d();
    }

    @Override // android.view.ViewGroup
    public d generateLayoutParams(AttributeSet attributeSet) {
        return new d(getContext(), attributeSet);
    }

    @Override // android.view.ViewGroup
    public ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new d(layoutParams);
    }

    public ConstraintLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mChildrenByIds = new SparseArray<>();
        this.mConstraintHelpers = new ArrayList<>(4);
        this.mLayoutWidget = new g0.f();
        this.mMinWidth = 0;
        this.mMinHeight = 0;
        this.mMaxWidth = Integer.MAX_VALUE;
        this.mMaxHeight = Integer.MAX_VALUE;
        this.mDirtyHierarchy = true;
        this.mOptimizationLevel = 257;
        this.mConstraintSet = null;
        this.mConstraintLayoutSpec = null;
        this.mConstraintSetId = -1;
        this.mDesignIds = new HashMap<>();
        this.mLastMeasureWidth = -1;
        this.mLastMeasureHeight = -1;
        this.mLastMeasureWidthSize = -1;
        this.mLastMeasureHeightSize = -1;
        this.mLastMeasureWidthMode = 0;
        this.mLastMeasureHeightMode = 0;
        this.mTempMapIdToWidget = new SparseArray<>();
        this.mMeasurer = new e(this, this);
        this.mOnMeasureWidthMeasureSpec = 0;
        this.mOnMeasureHeightMeasureSpec = 0;
        h(attributeSet, 0);
    }

    public ConstraintLayout(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        this.mChildrenByIds = new SparseArray<>();
        this.mConstraintHelpers = new ArrayList<>(4);
        this.mLayoutWidget = new g0.f();
        this.mMinWidth = 0;
        this.mMinHeight = 0;
        this.mMaxWidth = Integer.MAX_VALUE;
        this.mMaxHeight = Integer.MAX_VALUE;
        this.mDirtyHierarchy = true;
        this.mOptimizationLevel = 257;
        this.mConstraintSet = null;
        this.mConstraintLayoutSpec = null;
        this.mConstraintSetId = -1;
        this.mDesignIds = new HashMap<>();
        this.mLastMeasureWidth = -1;
        this.mLastMeasureHeight = -1;
        this.mLastMeasureWidthSize = -1;
        this.mLastMeasureHeightSize = -1;
        this.mLastMeasureWidthMode = 0;
        this.mLastMeasureHeightMode = 0;
        this.mTempMapIdToWidget = new SparseArray<>();
        this.mMeasurer = new e(this, this);
        this.mOnMeasureWidthMeasureSpec = 0;
        this.mOnMeasureHeightMeasureSpec = 0;
        h(attributeSet, i6);
    }
}
