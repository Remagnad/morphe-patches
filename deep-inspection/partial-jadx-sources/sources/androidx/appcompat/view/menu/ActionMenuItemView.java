package androidx.appcompat.view.menu;

import android.R;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.appcompat.widget.o;
import androidx.appcompat.widget.t4;
import d.a;
import java.util.WeakHashMap;
import k.a0;
import k.b;
import k.c;
import k.k;
import k.l;
import k.n;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class ActionMenuItemView extends AppCompatTextView implements a0, View.OnClickListener, o, View.OnLongClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public n f700e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public CharSequence f701h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Drawable f702i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public k f703j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public b f704k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public c f705l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f706m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f707n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f708o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f709p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f710q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f711r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final float f712s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Drawable f713t;

    public ActionMenuItemView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        this.f711r = false;
        this.f712s = 0.0f;
        Resources resources = context.getResources();
        this.f706m = e();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, a.f8207c, 0, 0);
        this.f708o = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
        typedArrayObtainStyledAttributes.recycle();
        this.f710q = (int) ((resources.getDisplayMetrics().density * 32.0f) + 0.5f);
        setOnClickListener(this);
        setOnLongClickListener(this);
        this.f709p = -1;
        setSaveEnabled(false);
        Resources.Theme theme = context.getTheme();
        int[] iArr = a.f8214j;
        TypedArray typedArrayObtainStyledAttributes2 = theme.obtainStyledAttributes(null, iArr, 0, 0);
        int resourceId = typedArrayObtainStyledAttributes2.getResourceId(26, 0);
        typedArrayObtainStyledAttributes2.recycle();
        TypedArray typedArrayObtainStyledAttributes3 = context.obtainStyledAttributes(resourceId, a.f8229z);
        TypedValue typedValuePeekValue = typedArrayObtainStyledAttributes3.peekValue(0);
        typedArrayObtainStyledAttributes3.recycle();
        if (typedValuePeekValue != null) {
            this.f712s = TypedValue.complexToFloat(typedValuePeekValue.data);
        }
        seslSetButtonShapeEnabled(true);
        TypedArray typedArrayObtainStyledAttributes4 = context.getTheme().obtainStyledAttributes(null, iArr, 0, 0);
        int resourceId2 = typedArrayObtainStyledAttributes4.getResourceId(24, 0);
        typedArrayObtainStyledAttributes4.recycle();
        TypedArray typedArrayObtainStyledAttributes5 = context.getTheme().obtainStyledAttributes(resourceId2, new int[]{R.attr.background});
        this.f713t = typedArrayObtainStyledAttributes5.getDrawable(0);
        typedArrayObtainStyledAttributes5.recycle();
    }

    @Override // androidx.appcompat.widget.o
    public final boolean a() {
        return d();
    }

    @Override // androidx.appcompat.widget.o
    public final boolean b() {
        return d() && this.f700e.getIcon() == null;
    }

    @Override // k.a0
    public final void c(n nVar) {
        this.f700e = nVar;
        setIcon(nVar.getIcon());
        setTitle(nVar.getTitleCondensed());
        setId(nVar.f15946a);
        setVisibility(nVar.isVisible() ? 0 : 8);
        setEnabled(nVar.isEnabled());
        if (nVar.hasSubMenu() && this.f704k == null) {
            this.f704k = new b(this);
        }
    }

    public final boolean d() {
        return !TextUtils.isEmpty(getText());
    }

    @Override // android.view.View
    public final boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        onPopulateAccessibilityEvent(accessibilityEvent);
        return true;
    }

    public final boolean e() {
        Configuration configuration = getContext().getResources().getConfiguration();
        int i6 = configuration.screenWidthDp;
        return i6 >= 480 || (i6 >= 640 && configuration.screenHeightDp >= 480) || configuration.orientation == 2;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0022  */
    public final void f() {
        boolean z2;
        boolean z3 = !TextUtils.isEmpty(this.f701h);
        if (this.f702i != null) {
            z2 = false;
            if (((this.f700e.f15969y & 4) == 4) && (this.f706m || this.f707n)) {
                z2 = true;
            }
        } else {
            z2 = true;
        }
        boolean z9 = z3 & z2;
        setText(z9 ? this.f701h : null);
        if (z9) {
            setBackgroundResource(k9.a.a0(getContext()) ? com.sec.android.app.launcher.R.drawable.sesl_action_bar_item_text_background_light : com.sec.android.app.launcher.R.drawable.sesl_action_bar_item_text_background_dark);
        } else {
            setBackground(this.f713t);
        }
        CharSequence charSequence = this.f700e.f15962q;
        if (TextUtils.isEmpty(charSequence)) {
            setContentDescription(z9 ? null : this.f700e.f15950e);
        } else {
            setContentDescription(charSequence);
        }
        CharSequence charSequence2 = this.f700e.f15963r;
        if (TextUtils.isEmpty(charSequence2)) {
            t4.a(this, z9 ? null : this.f700e.f15950e);
        } else {
            t4.a(this, charSequence2);
        }
        float f10 = this.f712s;
        if (f10 > 0.0f) {
            setTextSize(1, f10 * Math.min(getResources().getConfiguration().fontScale, 1.2f));
        }
        setText(z9 ? this.f701h : null);
    }

    @Override // android.widget.TextView, android.view.View
    public CharSequence getAccessibilityClassName() {
        return Button.class.getName();
    }

    @Override // k.a0
    public n getItemData() {
        return this.f700e;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        k kVar = this.f703j;
        if (kVar != null) {
            kVar.a(this.f700e);
        }
    }

    @Override // android.widget.TextView, android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        this.f706m = e();
        f();
    }

    @Override // android.view.View
    public final void onHoverChanged(boolean z2) {
        super.onHoverChanged(z2);
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName(Button.class.getName());
    }

    @Override // android.view.View.OnLongClickListener
    public final boolean onLongClick(View view) {
        return false;
    }

    @Override // androidx.appcompat.widget.AppCompatTextView, android.widget.TextView, android.view.View
    public final void onMeasure(int i6, int i10) {
        int i11;
        boolean zD = d();
        if (zD && (i11 = this.f709p) >= 0) {
            super.setPadding(i11, getPaddingTop(), getPaddingRight(), getPaddingBottom());
        }
        super.onMeasure(i6, i10);
        int mode = View.MeasureSpec.getMode(i6);
        int size = View.MeasureSpec.getSize(i6);
        int measuredWidth = getMeasuredWidth();
        int i12 = this.f708o;
        int iMin = mode == Integer.MIN_VALUE ? Math.min(size, i12) : i12;
        if (mode != 1073741824 && i12 > 0 && measuredWidth < iMin) {
            super.onMeasure(View.MeasureSpec.makeMeasureSpec(iMin, 1073741824), i10);
        }
        if (zD || this.f702i == null) {
            return;
        }
        int measuredWidth2 = getMeasuredWidth();
        int iWidth = this.f702i.getBounds().width();
        if (this.f711r) {
            return;
        }
        super.setPadding((measuredWidth2 - iWidth) / 2, getPaddingTop(), getPaddingRight(), getPaddingBottom());
    }

    @Override // android.view.View
    public final void onPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onPopulateAccessibilityEvent(accessibilityEvent);
        CharSequence contentDescription = getContentDescription();
        if (TextUtils.isEmpty(contentDescription)) {
            return;
        }
        accessibilityEvent.getText().add(contentDescription);
    }

    @Override // android.widget.TextView, android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        super.onRestoreInstanceState(null);
    }

    @Override // android.widget.TextView, android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        b bVar;
        if (this.f700e.hasSubMenu() && (bVar = this.f704k) != null && bVar.onTouch(this, motionEvent)) {
            return true;
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // android.widget.TextView, android.view.View
    public final boolean performLongClick() {
        if (this.f702i == null) {
            return true;
        }
        return super.performLongClick();
    }

    @Override // android.view.View
    public void setBackground(Drawable drawable) {
        super.setBackground(drawable);
    }

    public void setCheckable(boolean z2) {
    }

    public void setChecked(boolean z2) {
    }

    public void setExpandedFormat(boolean z2) {
        if (this.f707n != z2) {
            this.f707n = z2;
            n nVar = this.f700e;
            if (nVar != null) {
                l lVar = nVar.f15959n;
                lVar.f15930k = true;
                lVar.p(true);
            }
        }
    }

    @Override // android.widget.TextView
    public final boolean setFrame(int i6, int i10, int i11, int i12) {
        boolean frame = super.setFrame(i6, i10, i11, i12);
        if (!this.f711r) {
            return frame;
        }
        Drawable background = getBackground();
        if (this.f702i != null && background != null) {
            int width = getWidth();
            int height = getHeight();
            int paddingLeft = (getPaddingLeft() - getPaddingRight()) / 2;
            s0.b.f(background, paddingLeft, 0, width + paddingLeft, height);
        } else if (background != null) {
            s0.b.f(background, 0, 0, getWidth(), getHeight());
        }
        return frame;
    }

    /* JADX WARN: Code duplicated, block: B:16:0x003c  */
    public void setIcon(Drawable drawable) {
        this.f702i = drawable;
        if (drawable != null) {
            int intrinsicWidth = drawable.getIntrinsicWidth();
            int intrinsicHeight = drawable.getIntrinsicHeight();
            int i6 = this.f710q;
            if (intrinsicWidth > i6) {
                intrinsicHeight = (int) (intrinsicHeight * (i6 / intrinsicWidth));
                intrinsicWidth = i6;
            }
            if (intrinsicHeight > i6) {
                intrinsicWidth = (int) (intrinsicWidth * (i6 / intrinsicHeight));
            } else {
                i6 = intrinsicHeight;
            }
            drawable.setBounds(0, 0, intrinsicWidth, i6);
        }
        setCompoundDrawables(drawable, null, null, null);
        if (d()) {
            WeakHashMap weakHashMap = y0.f25901a;
            if (l0.d(this) == 1) {
                setCompoundDrawables(null, null, drawable, null);
            } else {
                setCompoundDrawables(drawable, null, null, null);
            }
        } else {
            setCompoundDrawables(drawable, null, null, null);
        }
        f();
    }

    public void setIsLastItem(boolean z2) {
    }

    public void setItemInvoker(k kVar) {
        this.f703j = kVar;
    }

    @Override // android.widget.TextView, android.view.View
    public final void setPadding(int i6, int i10, int i11, int i12) {
        this.f709p = i6;
        super.setPadding(i6, i10, i11, i12);
    }

    @Override // android.widget.TextView, android.view.View
    public final void setPaddingRelative(int i6, int i10, int i11, int i12) {
        this.f709p = i6;
        this.f711r = true;
        super.setPaddingRelative(i6, i10, i11, i12);
    }

    public void setPopupCallback(c cVar) {
        this.f705l = cVar;
    }

    public void setTitle(CharSequence charSequence) {
        this.f701h = charSequence;
        setContentDescription(charSequence);
        f();
    }
}
