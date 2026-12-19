package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.ActionMode;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class ActionBarContainer extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f735e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View f736h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public View f737i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Drawable f738j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Drawable f739k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Drawable f740l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final boolean f741m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f742n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f743o;

    public ActionBarContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        c cVar = new c(this);
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.k0.q(this, cVar);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d.a.f8205a);
        boolean z2 = false;
        this.f738j = typedArrayObtainStyledAttributes.getDrawable(0);
        this.f739k = typedArrayObtainStyledAttributes.getDrawable(2);
        this.f743o = typedArrayObtainStyledAttributes.getDimensionPixelSize(13, -1);
        if (getId() == R.id.split_action_bar) {
            this.f741m = true;
            this.f740l = typedArrayObtainStyledAttributes.getDrawable(1);
        }
        typedArrayObtainStyledAttributes.recycle();
        if (!this.f741m ? !(this.f738j != null || this.f739k != null) : this.f740l == null) {
            z2 = true;
        }
        setWillNotDraw(z2);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        Drawable drawable = this.f738j;
        if (drawable != null && drawable.isStateful()) {
            this.f738j.setState(getDrawableState());
        }
        Drawable drawable2 = this.f739k;
        if (drawable2 != null && drawable2.isStateful()) {
            this.f739k.setState(getDrawableState());
        }
        Drawable drawable3 = this.f740l;
        if (drawable3 == null || !drawable3.isStateful()) {
            return;
        }
        this.f740l.setState(getDrawableState());
    }

    public View getTabContainer() {
        return null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        Drawable drawable = this.f738j;
        if (drawable != null) {
            drawable.jumpToCurrentState();
        }
        Drawable drawable2 = this.f739k;
        if (drawable2 != null) {
            drawable2.jumpToCurrentState();
        }
        Drawable drawable3 = this.f740l;
        if (drawable3 != null) {
            drawable3.jumpToCurrentState();
        }
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        this.f736h = findViewById(R.id.action_bar);
        this.f737i = findViewById(R.id.action_context_bar);
    }

    @Override // android.view.View
    public final boolean onHoverEvent(MotionEvent motionEvent) {
        super.onHoverEvent(motionEvent);
        return true;
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        return this.f735e || super.onInterceptTouchEvent(motionEvent);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        boolean z3 = true;
        if (this.f741m) {
            Drawable drawable = this.f740l;
            if (drawable != null) {
                drawable.setBounds(0, 0, getMeasuredWidth(), getMeasuredHeight());
            } else {
                z3 = false;
            }
        } else {
            if (this.f738j == null) {
                z3 = false;
            } else if (this.f736h.getVisibility() == 0) {
                this.f738j.setBounds(this.f736h.getLeft(), this.f736h.getTop(), this.f736h.getRight(), getPaddingBottom() + this.f736h.getBottom());
            } else {
                View view = this.f737i;
                if (view == null || view.getVisibility() != 0) {
                    this.f738j.setBounds(0, 0, 0, 0);
                } else {
                    this.f738j.setBounds(this.f737i.getLeft(), this.f737i.getTop(), this.f737i.getRight(), getPaddingBottom() + this.f737i.getBottom());
                }
            }
            this.f742n = false;
        }
        if (z3) {
            invalidate();
        }
    }

    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        int i11;
        if (this.f736h == null && View.MeasureSpec.getMode(i10) == Integer.MIN_VALUE && (i11 = this.f743o) >= 0) {
            i10 = View.MeasureSpec.makeMeasureSpec(Math.min(i11, View.MeasureSpec.getSize(i10)), Integer.MIN_VALUE);
        }
        super.onMeasure(i6, i10);
        if (this.f736h == null) {
            return;
        }
        View.MeasureSpec.getMode(i10);
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        super.onTouchEvent(motionEvent);
        return true;
    }

    public void setPrimaryBackground(Drawable drawable) {
        Drawable drawable2 = this.f738j;
        if (drawable2 != null) {
            drawable2.setCallback(null);
            unscheduleDrawable(this.f738j);
        }
        this.f738j = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
            View view = this.f736h;
            if (view != null) {
                this.f738j.setBounds(view.getLeft(), this.f736h.getTop(), this.f736h.getRight(), this.f736h.getBottom());
            }
        }
        boolean z2 = true;
        if (!this.f741m ? this.f738j != null || this.f739k != null : this.f740l != null) {
            z2 = false;
        }
        setWillNotDraw(z2);
        invalidate();
        invalidateOutline();
    }

    public void setSplitBackground(Drawable drawable) {
        Drawable drawable2;
        Drawable drawable3 = this.f740l;
        if (drawable3 != null) {
            drawable3.setCallback(null);
            unscheduleDrawable(this.f740l);
        }
        this.f740l = drawable;
        boolean z2 = this.f741m;
        boolean z3 = false;
        if (drawable != null) {
            drawable.setCallback(this);
            if (z2 && (drawable2 = this.f740l) != null) {
                drawable2.setBounds(0, 0, getMeasuredWidth(), getPaddingBottom() + getMeasuredHeight());
            }
        }
        if (!z2 ? !(this.f738j != null || this.f739k != null) : this.f740l == null) {
            z3 = true;
        }
        setWillNotDraw(z3);
        invalidate();
        invalidateOutline();
    }

    public void setStackedBackground(Drawable drawable) {
        Drawable drawable2 = this.f739k;
        if (drawable2 != null) {
            drawable2.setCallback(null);
            unscheduleDrawable(this.f739k);
        }
        this.f739k = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
            if (this.f742n && this.f739k != null) {
                throw null;
            }
        }
        setWillNotDraw(!this.f741m ? !(this.f738j == null && this.f739k == null) : this.f740l != null);
        invalidate();
        invalidateOutline();
    }

    public void setTabContainer(k2 k2Var) {
    }

    public void setTransitioning(boolean z2) {
        this.f735e = z2;
        setDescendantFocusability(z2 ? 393216 : 262144);
    }

    @Override // android.view.View
    public void setVisibility(int i6) {
        super.setVisibility(i6);
        boolean z2 = i6 == 0;
        Drawable drawable = this.f738j;
        if (drawable != null) {
            drawable.setVisible(z2, false);
        }
        Drawable drawable2 = this.f739k;
        if (drawable2 != null) {
            drawable2.setVisible(z2, false);
        }
        Drawable drawable3 = this.f740l;
        if (drawable3 != null) {
            drawable3.setVisible(z2, false);
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final ActionMode startActionModeForChild(View view, ActionMode.Callback callback) {
        return null;
    }

    @Override // android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        Drawable drawable2 = this.f738j;
        boolean z2 = this.f741m;
        return (drawable == drawable2 && !z2) || (drawable == this.f739k && this.f742n) || ((drawable == this.f740l && z2) || super.verifyDrawable(drawable));
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final ActionMode startActionModeForChild(View view, ActionMode.Callback callback, int i6) {
        if (i6 != 0) {
            return super.startActionModeForChild(view, callback, i6);
        }
        return null;
    }
}
