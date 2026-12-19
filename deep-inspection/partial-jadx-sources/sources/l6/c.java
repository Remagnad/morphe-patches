package l6;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.AnimatedStateListDrawable;
import android.graphics.drawable.AnimatedVectorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.autofill.AutofillManager;
import android.widget.CompoundButton;
import androidx.appcompat.widget.AppCompatCheckBox;
import androidx.appcompat.widget.e;
import androidx.appcompat.widget.f3;
import androidx.appcompat.widget.x2;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashSet;
import p3.d;
import q0.i;
import q0.p;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public final class c extends AppCompatCheckBox {
    public static final int[] E = {R.attr.state_indeterminate};
    public static final int[] F = {R.attr.state_error};
    public static final int[][] G = {new int[]{android.R.attr.state_enabled, R.attr.state_error}, new int[]{android.R.attr.state_enabled, android.R.attr.state_checked}, new int[]{android.R.attr.state_enabled, -16842912}, new int[]{-16842910, android.R.attr.state_checked}, new int[]{-16842910, -16842912}};
    public static final int H = Resources.getSystem().getIdentifier("btn_check_material_anim", "drawable", "android");
    public CharSequence A;
    public CompoundButton.OnCheckedChangeListener B;
    public final s3.b C;
    public final a D;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final LinkedHashSet f16728k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final LinkedHashSet f16729l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ColorStateList f16730m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f16731n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f16732o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f16733p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public CharSequence f16734q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Drawable f16735r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Drawable f16736s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f16737t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public ColorStateList f16738u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public ColorStateList f16739v;
    public PorterDuff.Mode w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f16740x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int[] f16741y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f16742z;

    public c(Context context, AttributeSet attributeSet) {
        super(k9.a.x0(context, attributeSet, R.attr.checkboxStyle, 2132018626), attributeSet, R.attr.checkboxStyle);
        this.f16728k = new LinkedHashSet();
        this.f16729l = new LinkedHashSet();
        Context context2 = getContext();
        s3.b bVar = new s3.b(context2);
        Resources resources = context2.getResources();
        Resources.Theme theme = context2.getTheme();
        ThreadLocal threadLocal = p.f20480a;
        Drawable drawableA = i.a(resources, R.drawable.mtrl_checkbox_button_checked_unchecked, theme);
        bVar.f21936e = drawableA;
        drawableA.setCallback(bVar.f21934l);
        new f3(bVar.f21936e.getConstantState());
        this.C = bVar;
        this.D = new a(this);
        Context context3 = getContext();
        this.f16735r = c1.c.a(this);
        this.f16738u = getSuperButtonTintList();
        setSupportButtonTintList(null);
        int[] iArr = d6.a.f8355u;
        tm.a.g(context3, attributeSet, R.attr.checkboxStyle, 2132018626);
        tm.a.j(context3, attributeSet, iArr, R.attr.checkboxStyle, 2132018626, new int[0]);
        x2 x2Var = new x2(context3, context3.obtainStyledAttributes(attributeSet, iArr, R.attr.checkboxStyle, 2132018626));
        this.f16736s = x2Var.e(2);
        if (this.f16735r != null && s.b0(context3, R.attr.isMaterial3Theme, false)) {
            if (x2Var.i(0, 0) == H && x2Var.i(1, 0) == 0) {
                super.setButtonDrawable((Drawable) null);
                this.f16735r = k9.c.E(context3, R.drawable.mtrl_checkbox_button);
                this.f16737t = true;
                if (this.f16736s == null) {
                    this.f16736s = k9.c.E(context3, R.drawable.mtrl_checkbox_button_icon);
                }
            }
        }
        this.f16739v = k9.a.F(context3, x2Var, 3);
        this.w = k9.a.k0(x2Var.h(4, -1), PorterDuff.Mode.SRC_IN);
        this.f16731n = x2Var.a(10, false);
        this.f16732o = x2Var.a(6, true);
        this.f16733p = x2Var.a(9, false);
        this.f16734q = x2Var.k(8);
        if (x2Var.l(7)) {
            setCheckedState(x2Var.h(7, 0));
        }
        x2Var.n();
        a();
    }

    private String getButtonStateDescription() {
        int i6 = this.f16740x;
        if (i6 == 1) {
            return getResources().getString(R.string.mtrl_checkbox_state_description_checked);
        }
        return i6 == 0 ? getResources().getString(R.string.mtrl_checkbox_state_description_unchecked) : getResources().getString(R.string.mtrl_checkbox_state_description_indeterminate);
    }

    private ColorStateList getMaterialThemeColorsTintList() {
        if (this.f16730m == null) {
            int iC = k9.a.C(R.attr.colorControlActivated, this);
            int iC2 = k9.a.C(R.attr.colorError, this);
            int iC3 = k9.a.C(R.attr.colorSurface, this);
            int iC4 = k9.a.C(R.attr.colorOnSurface, this);
            this.f16730m = new ColorStateList(G, new int[]{k9.a.c0(1.0f, iC3, iC2), k9.a.c0(1.0f, iC3, iC), k9.a.c0(0.54f, iC3, iC4), k9.a.c0(0.38f, iC3, iC4), k9.a.c0(0.38f, iC3, iC4)});
        }
        return this.f16730m;
    }

    private ColorStateList getSuperButtonTintList() {
        ColorStateList colorStateList = this.f16738u;
        if (colorStateList != null) {
            return colorStateList;
        }
        return super.getButtonTintList() != null ? super.getButtonTintList() : getSupportButtonTintList();
    }

    public final void a() {
        int intrinsicWidth;
        int intrinsicHeight;
        int intrinsicHeight2;
        int intrinsicWidth2;
        ColorStateList colorStateList;
        ColorStateList colorStateList2;
        e eVar;
        Drawable drawableMutate = this.f16735r;
        ColorStateList colorStateList3 = this.f16738u;
        PorterDuff.Mode modeB = c1.b.b(this);
        if (drawableMutate == null) {
            drawableMutate = null;
        } else if (colorStateList3 != null) {
            drawableMutate = drawableMutate.mutate();
            if (modeB != null) {
                s0.b.i(drawableMutate, modeB);
            }
        }
        this.f16735r = drawableMutate;
        Drawable drawableMutate2 = this.f16736s;
        ColorStateList colorStateList4 = this.f16739v;
        PorterDuff.Mode mode = this.w;
        if (drawableMutate2 == null) {
            drawableMutate2 = null;
        } else if (colorStateList4 != null) {
            drawableMutate2 = drawableMutate2.mutate();
            if (mode != null) {
                s0.b.i(drawableMutate2, mode);
            }
        }
        this.f16736s = drawableMutate2;
        if (this.f16737t) {
            s3.b bVar = this.C;
            if (bVar != null) {
                Drawable drawable = bVar.f21936e;
                a aVar = this.D;
                if (drawable != null) {
                    AnimatedVectorDrawable animatedVectorDrawable = (AnimatedVectorDrawable) drawable;
                    if (aVar.f16725a == null) {
                        aVar.f16725a = new d(1, aVar);
                    }
                    animatedVectorDrawable.unregisterAnimationCallback(aVar.f16725a);
                }
                ArrayList arrayList = bVar.f21933k;
                s3.a aVar2 = bVar.f21930h;
                if (arrayList != null && aVar != null) {
                    arrayList.remove(aVar);
                    if (bVar.f21933k.size() == 0 && (eVar = bVar.f21932j) != null) {
                        aVar2.f21927b.removeListener(eVar);
                        bVar.f21932j = null;
                    }
                }
                Drawable drawable2 = bVar.f21936e;
                if (drawable2 != null) {
                    AnimatedVectorDrawable animatedVectorDrawable2 = (AnimatedVectorDrawable) drawable2;
                    if (aVar.f16725a == null) {
                        aVar.f16725a = new d(1, aVar);
                    }
                    animatedVectorDrawable2.registerAnimationCallback(aVar.f16725a);
                } else if (aVar != null) {
                    if (bVar.f21933k == null) {
                        bVar.f21933k = new ArrayList();
                    }
                    if (!bVar.f21933k.contains(aVar)) {
                        bVar.f21933k.add(aVar);
                        if (bVar.f21932j == null) {
                            bVar.f21932j = new e(3, bVar);
                        }
                        aVar2.f21927b.addListener(bVar.f21932j);
                    }
                }
            }
            Drawable drawable3 = this.f16735r;
            if ((drawable3 instanceof AnimatedStateListDrawable) && bVar != null) {
                ((AnimatedStateListDrawable) drawable3).addTransition(R.id.checked, R.id.unchecked, bVar, false);
                ((AnimatedStateListDrawable) this.f16735r).addTransition(R.id.indeterminate, R.id.unchecked, bVar, false);
            }
        }
        Drawable drawable4 = this.f16735r;
        if (drawable4 != null && (colorStateList2 = this.f16738u) != null) {
            s0.b.h(drawable4, colorStateList2);
        }
        Drawable drawable5 = this.f16736s;
        if (drawable5 != null && (colorStateList = this.f16739v) != null) {
            s0.b.h(drawable5, colorStateList);
        }
        Drawable drawable6 = this.f16735r;
        Drawable drawable7 = this.f16736s;
        if (drawable6 == null) {
            drawable6 = drawable7;
        } else if (drawable7 != null) {
            LayerDrawable layerDrawable = new LayerDrawable(new Drawable[]{drawable6, drawable7});
            if (drawable7.getIntrinsicWidth() == -1 || drawable7.getIntrinsicHeight() == -1) {
                intrinsicWidth = drawable6.getIntrinsicWidth();
                intrinsicHeight = drawable6.getIntrinsicHeight();
            } else {
                if (drawable7.getIntrinsicWidth() > drawable6.getIntrinsicWidth() || drawable7.getIntrinsicHeight() > drawable6.getIntrinsicHeight()) {
                    float intrinsicWidth3 = drawable7.getIntrinsicWidth() / drawable7.getIntrinsicHeight();
                    if (intrinsicWidth3 >= drawable6.getIntrinsicWidth() / drawable6.getIntrinsicHeight()) {
                        intrinsicWidth2 = drawable6.getIntrinsicWidth();
                        intrinsicHeight2 = (int) (intrinsicWidth2 / intrinsicWidth3);
                    } else {
                        intrinsicHeight = drawable6.getIntrinsicHeight();
                        intrinsicWidth = (int) (intrinsicWidth3 * intrinsicHeight);
                    }
                } else {
                    intrinsicWidth2 = drawable7.getIntrinsicWidth();
                    intrinsicHeight2 = drawable7.getIntrinsicHeight();
                }
                layerDrawable.setLayerSize(1, intrinsicWidth2, intrinsicHeight2);
                layerDrawable.setLayerGravity(1, 17);
                drawable6 = layerDrawable;
            }
            int i6 = intrinsicWidth;
            intrinsicHeight2 = intrinsicHeight;
            intrinsicWidth2 = i6;
            layerDrawable.setLayerSize(1, intrinsicWidth2, intrinsicHeight2);
            layerDrawable.setLayerGravity(1, 17);
            drawable6 = layerDrawable;
        }
        super.setButtonDrawable(drawable6);
        refreshDrawableState();
    }

    @Override // android.widget.CompoundButton
    public Drawable getButtonDrawable() {
        return this.f16735r;
    }

    public Drawable getButtonIconDrawable() {
        return this.f16736s;
    }

    public ColorStateList getButtonIconTintList() {
        return this.f16739v;
    }

    public PorterDuff.Mode getButtonIconTintMode() {
        return this.w;
    }

    @Override // android.widget.CompoundButton
    public ColorStateList getButtonTintList() {
        return this.f16738u;
    }

    public int getCheckedState() {
        return this.f16740x;
    }

    public CharSequence getErrorAccessibilityLabel() {
        return this.f16734q;
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public final boolean isChecked() {
        return this.f16740x == 1;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.f16731n && this.f16738u == null && this.f16739v == null) {
            setUseMaterialThemeColors(true);
        }
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final int[] onCreateDrawableState(int i6) {
        int[] iArrCopyOf;
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i6 + 2);
        if (getCheckedState() == 2) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, E);
        }
        if (this.f16733p) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, F);
        }
        for (int i10 = 0; i10 < iArrOnCreateDrawableState.length; i10++) {
            int i11 = iArrOnCreateDrawableState[i10];
            if (i11 == 16842912) {
                iArrCopyOf = iArrOnCreateDrawableState;
            } else if (i11 == 0) {
                iArrCopyOf = (int[]) iArrOnCreateDrawableState.clone();
                iArrCopyOf[i10] = 16842912;
            }
            this.f16741y = iArrCopyOf;
            return iArrOnCreateDrawableState;
        }
        iArrCopyOf = Arrays.copyOf(iArrOnCreateDrawableState, iArrOnCreateDrawableState.length + 1);
        iArrCopyOf[iArrOnCreateDrawableState.length] = 16842912;
        this.f16741y = iArrCopyOf;
        return iArrOnCreateDrawableState;
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void onDraw(Canvas canvas) {
        Drawable drawableA;
        if (!this.f16732o || !TextUtils.isEmpty(getText()) || (drawableA = c1.c.a(this)) == null) {
            super.onDraw(canvas);
            return;
        }
        int width = ((getWidth() - drawableA.getIntrinsicWidth()) / 2) * (k9.a.Y(this) ? -1 : 1);
        int iSave = canvas.save();
        canvas.translate(width, 0.0f);
        super.onDraw(canvas);
        canvas.restoreToCount(iSave);
        if (getBackground() != null) {
            Rect bounds = drawableA.getBounds();
            s0.b.f(getBackground(), bounds.left + width, bounds.top, bounds.right + width, bounds.bottom);
        }
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        if (accessibilityNodeInfo != null && this.f16733p) {
            accessibilityNodeInfo.setText(((Object) accessibilityNodeInfo.getText()) + ", " + ((Object) this.f16734q));
        }
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof b)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        b bVar = (b) parcelable;
        super.onRestoreInstanceState(bVar.getSuperState());
        setCheckedState(bVar.f16727e);
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final Parcelable onSaveInstanceState() {
        b bVar = new b(super.onSaveInstanceState());
        bVar.f16727e = getCheckedState();
        return bVar;
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.widget.CompoundButton
    public void setButtonDrawable(int i6) {
        setButtonDrawable(k9.c.E(getContext(), i6));
    }

    public void setButtonIconDrawable(Drawable drawable) {
        this.f16736s = drawable;
        a();
    }

    public void setButtonIconDrawableResource(int i6) {
        setButtonIconDrawable(k9.c.E(getContext(), i6));
    }

    public void setButtonIconTintList(ColorStateList colorStateList) {
        if (this.f16739v == colorStateList) {
            return;
        }
        this.f16739v = colorStateList;
        a();
    }

    public void setButtonIconTintMode(PorterDuff.Mode mode) {
        if (this.w == mode) {
            return;
        }
        this.w = mode;
        a();
    }

    @Override // android.widget.CompoundButton
    public void setButtonTintList(ColorStateList colorStateList) {
        if (this.f16738u == colorStateList) {
            return;
        }
        this.f16738u = colorStateList;
        a();
    }

    @Override // android.widget.CompoundButton
    public void setButtonTintMode(PorterDuff.Mode mode) {
        setSupportButtonTintMode(mode);
        a();
    }

    public void setCenterIfNoTextEnabled(boolean z2) {
        this.f16732o = z2;
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public void setChecked(boolean z2) {
        setCheckedState(z2 ? 1 : 0);
    }

    public void setCheckedState(int i6) {
        CompoundButton.OnCheckedChangeListener onCheckedChangeListener;
        if (this.f16740x != i6) {
            this.f16740x = i6;
            super.setChecked(i6 == 1);
            refreshDrawableState();
            if (this.A == null) {
                super.setStateDescription(getButtonStateDescription());
            }
            if (this.f16742z) {
                return;
            }
            this.f16742z = true;
            LinkedHashSet linkedHashSet = this.f16729l;
            if (linkedHashSet != null) {
                Iterator it = linkedHashSet.iterator();
                if (it.hasNext()) {
                    android.support.v4.media.e.w(it.next());
                    throw null;
                }
            }
            if (this.f16740x != 2 && (onCheckedChangeListener = this.B) != null) {
                onCheckedChangeListener.onCheckedChanged(this, isChecked());
            }
            AutofillManager autofillManager = (AutofillManager) getContext().getSystemService(AutofillManager.class);
            if (autofillManager != null) {
                autofillManager.notifyValueChanged(this);
            }
            this.f16742z = false;
        }
    }

    @Override // android.widget.TextView, android.view.View
    public void setEnabled(boolean z2) {
        super.setEnabled(z2);
    }

    public void setErrorAccessibilityLabel(CharSequence charSequence) {
        this.f16734q = charSequence;
    }

    public void setErrorAccessibilityLabelResource(int i6) {
        setErrorAccessibilityLabel(i6 != 0 ? getResources().getText(i6) : null);
    }

    public void setErrorShown(boolean z2) {
        if (this.f16733p == z2) {
            return;
        }
        this.f16733p = z2;
        refreshDrawableState();
        Iterator it = this.f16728k.iterator();
        if (it.hasNext()) {
            android.support.v4.media.e.w(it.next());
            throw null;
        }
    }

    @Override // android.widget.CompoundButton
    public void setOnCheckedChangeListener(CompoundButton.OnCheckedChangeListener onCheckedChangeListener) {
        this.B = onCheckedChangeListener;
    }

    @Override // android.widget.CompoundButton, android.view.View
    public void setStateDescription(CharSequence charSequence) {
        this.A = charSequence;
        if (charSequence != null) {
            super.setStateDescription(charSequence);
        } else if (charSequence == null) {
            super.setStateDescription(getButtonStateDescription());
        }
    }

    public void setUseMaterialThemeColors(boolean z2) {
        this.f16731n = z2;
        if (z2) {
            c1.b.c(this, getMaterialThemeColorsTintList());
        } else {
            c1.b.c(this, null);
        }
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public final void toggle() {
        setChecked(!isChecked());
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.widget.CompoundButton
    public void setButtonDrawable(Drawable drawable) {
        this.f16735r = drawable;
        this.f16737t = false;
        a();
    }
}
