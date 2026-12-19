package androidx.appcompat.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ListAdapter;
import android.widget.ListView;
import com.sec.android.app.launcher.R;
import java.lang.reflect.Field;

/* JADX INFO: loaded from: classes.dex */
public class l1 extends ListView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Rect f1133e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f1134h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f1135i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f1136j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f1137k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f1138l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public k1 f1139m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f1140n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f1141o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f1142p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public c1.g f1143q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public androidx.activity.e f1144r;

    public l1(Context context, boolean z2) {
        super(context, null, R.attr.dropDownListViewStyle);
        this.f1133e = new Rect();
        this.f1134h = 0;
        this.f1135i = 0;
        this.f1136j = 0;
        this.f1137k = 0;
        this.f1141o = z2;
        setCacheColorHint(0);
    }

    public final int a(int i6, int i10) {
        int listPaddingTop = getListPaddingTop();
        int listPaddingBottom = getListPaddingBottom();
        int dividerHeight = getDividerHeight();
        Drawable divider = getDivider();
        ListAdapter adapter = getAdapter();
        int measuredHeight = listPaddingTop + listPaddingBottom;
        if (adapter == null) {
            return measuredHeight;
        }
        if (dividerHeight <= 0 || divider == null) {
            dividerHeight = 0;
        }
        int count = adapter.getCount();
        int i11 = 0;
        View view = null;
        for (int i12 = 0; i12 < count; i12++) {
            int itemViewType = adapter.getItemViewType(i12);
            if (itemViewType != i11) {
                view = null;
                i11 = itemViewType;
            }
            view = adapter.getView(i12, view, this);
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            if (layoutParams == null) {
                layoutParams = generateDefaultLayoutParams();
                view.setLayoutParams(layoutParams);
            }
            int i13 = layoutParams.height;
            view.measure(i6, i13 > 0 ? View.MeasureSpec.makeMeasureSpec(i13, 1073741824) : View.MeasureSpec.makeMeasureSpec(0, 0));
            view.forceLayout();
            if (i12 > 0) {
                measuredHeight += dividerHeight;
            }
            measuredHeight += view.getMeasuredHeight();
            if (measuredHeight >= i10) {
                return i10;
            }
        }
        return measuredHeight;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x001e  */
    /* JADX WARN: Code duplicated, block: B:62:0x011a  */
    /* JADX WARN: Code duplicated, block: B:64:0x0130  */
    /* JADX WARN: Code duplicated, block: B:66:0x0135  */
    /* JADX WARN: Code duplicated, block: B:68:0x0139  */
    /* JADX WARN: Code duplicated, block: B:70:0x014a  */
    /* JADX WARN: Code duplicated, block: B:72:0x014e  */
    /* JADX WARN: Code duplicated, block: B:74:0x0152  */
    public final boolean b(MotionEvent motionEvent, int i6) {
        boolean z2;
        View childAt;
        View childAt2;
        c1.g gVar;
        int actionMasked = motionEvent.getActionMasked();
        boolean z3 = false;
        if (actionMasked != 1) {
            if (actionMasked == 2) {
                z2 = true;
            } else if (actionMasked != 3) {
                z2 = true;
            } else {
                z2 = false;
            }
            if (z2 || z3) {
                this.f1142p = false;
                setPressed(false);
                drawableStateChanged();
                childAt2 = getChildAt(this.f1138l - getFirstVisiblePosition());
                if (childAt2 != null) {
                    childAt2.setPressed(false);
                }
            }
            if (z2) {
                if (this.f1143q == null) {
                    this.f1143q = new c1.g(this);
                }
                c1.g gVar2 = this.f1143q;
                boolean z9 = gVar2.f3945v;
                gVar2.f3945v = true;
                gVar2.d(this, motionEvent);
            } else {
                gVar = this.f1143q;
                if (gVar != null) {
                    if (gVar.f3945v) {
                        gVar.e();
                    }
                    gVar.f3945v = false;
                }
            }
            return z2;
        }
        z2 = false;
        int iFindPointerIndex = motionEvent.findPointerIndex(i6);
        if (iFindPointerIndex < 0) {
            z2 = false;
        } else {
            int x2 = (int) motionEvent.getX(iFindPointerIndex);
            int y2 = (int) motionEvent.getY(iFindPointerIndex);
            int iPointToPosition = pointToPosition(x2, y2);
            if (iPointToPosition == -1) {
                z3 = true;
            } else {
                View childAt3 = getChildAt(iPointToPosition - getFirstVisiblePosition());
                float f10 = x2;
                float f11 = y2;
                this.f1142p = true;
                i1.a(this, f10, f11);
                if (!isPressed()) {
                    setPressed(true);
                }
                layoutChildren();
                int i10 = this.f1138l;
                if (i10 != -1 && (childAt = getChildAt(i10 - getFirstVisiblePosition())) != null && childAt != childAt3 && childAt.isPressed()) {
                    childAt.setPressed(false);
                }
                this.f1138l = iPointToPosition;
                i1.a(childAt3, f10 - childAt3.getLeft(), f11 - childAt3.getTop());
                if (!childAt3.isPressed()) {
                    childAt3.setPressed(true);
                }
                Drawable selector = getSelector();
                boolean z10 = (selector == null || iPointToPosition == -1) ? false : true;
                if (z10) {
                    selector.setVisible(false, false);
                }
                int left = childAt3.getLeft();
                int top = childAt3.getTop();
                int right = childAt3.getRight();
                int bottom = childAt3.getBottom();
                Rect rect = this.f1133e;
                rect.set(left, top, right, bottom);
                rect.left -= this.f1134h;
                rect.top -= this.f1135i;
                rect.right += this.f1136j;
                rect.bottom += this.f1137k;
                boolean zA = j1.a(this);
                if (childAt3.isEnabled() != zA) {
                    j1.b(this, !zA);
                    if (iPointToPosition != -1) {
                        refreshDrawableState();
                    }
                }
                if (z10) {
                    float fExactCenterX = rect.exactCenterX();
                    float fExactCenterY = rect.exactCenterY();
                    selector.setVisible(getVisibility() == 0, false);
                    s0.b.e(selector, fExactCenterX, fExactCenterY);
                }
                Drawable selector2 = getSelector();
                if (selector2 != null && iPointToPosition != -1) {
                    s0.b.e(selector2, f10, f11);
                }
                k1 k1Var = this.f1139m;
                if (k1Var != null) {
                    k1Var.f1125h = false;
                }
                refreshDrawableState();
                if (actionMasked == 1) {
                    performItemClick(childAt3, iPointToPosition, getItemIdAtPosition(iPointToPosition));
                }
                z2 = true;
                z3 = false;
            }
        }
        if (z2) {
            this.f1142p = false;
            setPressed(false);
            drawableStateChanged();
            childAt2 = getChildAt(this.f1138l - getFirstVisiblePosition());
            if (childAt2 != null) {
                childAt2.setPressed(false);
            }
        } else {
            this.f1142p = false;
            setPressed(false);
            drawableStateChanged();
            childAt2 = getChildAt(this.f1138l - getFirstVisiblePosition());
            if (childAt2 != null) {
                childAt2.setPressed(false);
            }
        }
        if (z2) {
            if (this.f1143q == null) {
                this.f1143q = new c1.g(this);
            }
            c1.g gVar3 = this.f1143q;
            boolean z11 = gVar3.f3945v;
            gVar3.f3945v = true;
            gVar3.d(this, motionEvent);
        } else {
            gVar = this.f1143q;
            if (gVar != null) {
                if (gVar.f3945v) {
                    gVar.e();
                }
                gVar.f3945v = false;
            }
        }
        return z2;
    }

    @Override // android.widget.ListView, android.widget.AbsListView, android.view.ViewGroup, android.view.View
    public final void dispatchDraw(Canvas canvas) {
        Drawable selector;
        Rect rect = this.f1133e;
        if (!rect.isEmpty() && (selector = getSelector()) != null) {
            selector.setBounds(rect);
            selector.draw(canvas);
        }
        super.dispatchDraw(canvas);
    }

    @Override // android.widget.AbsListView, android.view.ViewGroup, android.view.View
    public final void drawableStateChanged() {
        if (this.f1144r != null) {
            return;
        }
        super.drawableStateChanged();
        k1 k1Var = this.f1139m;
        if (k1Var != null) {
            k1Var.f1125h = true;
        }
        Drawable selector = getSelector();
        if (selector != null && this.f1142p && isPressed()) {
            selector.setState(getDrawableState());
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean hasFocus() {
        return this.f1141o || super.hasFocus();
    }

    @Override // android.view.View
    public final boolean hasWindowFocus() {
        return this.f1141o || super.hasWindowFocus();
    }

    @Override // android.view.View
    public final boolean isFocused() {
        return this.f1141o || super.isFocused();
    }

    @Override // android.view.View
    public final boolean isInTouchMode() {
        return (this.f1141o && this.f1140n) || super.isInTouchMode();
    }

    @Override // android.widget.ListView, android.widget.AbsListView, android.widget.AdapterView, android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        this.f1144r = null;
        super.onDetachedFromWindow();
    }

    /* JADX WARN: Code duplicated, block: B:18:0x004f  */
    @Override // android.view.View
    public boolean onHoverEvent(MotionEvent motionEvent) {
        int iIntValue;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 10 && this.f1144r == null) {
            androidx.activity.e eVar = new androidx.activity.e(4, this);
            this.f1144r = eVar;
            post(eVar);
        }
        boolean zOnHoverEvent = super.onHoverEvent(motionEvent);
        if (actionMasked == 9 || actionMasked == 7) {
            int iPointToPosition = pointToPosition((int) motionEvent.getX(), (int) motionEvent.getY());
            Field fieldB = k9.c.B(AdapterView.class, "mSelectedPosition");
            if (fieldB != null) {
                Object objU = k9.c.u(this, fieldB);
                if (objU instanceof Integer) {
                    iIntValue = ((Integer) objU).intValue();
                } else {
                    iIntValue = -1;
                }
            } else {
                iIntValue = -1;
            }
            if (iPointToPosition != -1 && iPointToPosition != iIntValue) {
                if (getChildAt(iPointToPosition - getFirstVisiblePosition()).isEnabled()) {
                    requestFocus();
                    if (!isHovered()) {
                        setHovered(true);
                    }
                }
                drawableStateChanged();
            }
        } else {
            setSelection(-1);
        }
        return zOnHoverEvent;
    }

    @Override // android.widget.AbsListView, android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            this.f1138l = pointToPosition((int) motionEvent.getX(), (int) motionEvent.getY());
        }
        androidx.activity.e eVar = this.f1144r;
        if (eVar != null) {
            l1 l1Var = (l1) eVar.f647h;
            l1Var.f1144r = null;
            l1Var.removeCallbacks(eVar);
        }
        return super.onTouchEvent(motionEvent);
    }

    public void setListSelectionHidden(boolean z2) {
        this.f1140n = z2;
    }

    @Override // android.widget.AbsListView
    public void setSelector(Drawable drawable) {
        k1 k1Var = drawable != null ? new k1(drawable) : null;
        this.f1139m = k1Var;
        super.setSelector(k1Var);
        Rect rect = new Rect();
        if (drawable != null) {
            drawable.getPadding(rect);
        }
        this.f1134h = rect.left;
        this.f1135i = rect.top;
        this.f1136j = rect.right;
        this.f1137k = rect.bottom;
    }
}
