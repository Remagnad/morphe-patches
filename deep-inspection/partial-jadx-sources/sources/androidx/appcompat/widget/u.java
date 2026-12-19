package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.widget.CheckedTextView;
import android.widget.CompoundButton;
import android.widget.TextView;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1312a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ColorStateList f1313b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public PorterDuff.Mode f1314c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f1315d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f1316e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f1317f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final TextView f1318g;

    public /* synthetic */ u(TextView textView, int i6) {
        this.f1312a = i6;
        this.f1318g = textView;
    }

    public final void a() {
        TextView textView = this.f1318g;
        Drawable drawableA = c1.c.a((CompoundButton) textView);
        if (drawableA != null) {
            if (this.f1315d || this.f1316e) {
                Drawable drawableMutate = drawableA.mutate();
                if (this.f1315d) {
                    s0.b.h(drawableMutate, this.f1313b);
                }
                if (this.f1316e) {
                    s0.b.i(drawableMutate, this.f1314c);
                }
                if (drawableMutate.isStateful()) {
                    drawableMutate.setState(((CompoundButton) textView).getDrawableState());
                }
                ((CompoundButton) textView).setButtonDrawable(drawableMutate);
            }
        }
    }

    public final void b() {
        TextView textView = this.f1318g;
        Drawable checkMarkDrawable = ((CheckedTextView) textView).getCheckMarkDrawable();
        if (checkMarkDrawable != null) {
            if (this.f1315d || this.f1316e) {
                Drawable drawableMutate = checkMarkDrawable.mutate();
                if (this.f1315d) {
                    s0.b.h(drawableMutate, this.f1313b);
                }
                if (this.f1316e) {
                    s0.b.i(drawableMutate, this.f1314c);
                }
                if (drawableMutate.isStateful()) {
                    drawableMutate.setState(((CheckedTextView) textView).getDrawableState());
                }
                ((CheckedTextView) textView).setCheckMarkDrawable(drawableMutate);
            }
        }
    }

    public final void c(AttributeSet attributeSet, int i6) {
        int i10;
        int i11;
        boolean z2;
        int i12;
        int i13;
        int i14 = this.f1312a;
        boolean z3 = true;
        TextView textView = this.f1318g;
        switch (i14) {
            case 0:
                CheckedTextView checkedTextView = (CheckedTextView) textView;
                Context context = checkedTextView.getContext();
                int[] iArr = d.a.f8216l;
                x2 x2VarM = x2.m(context, attributeSet, iArr, i6);
                Context context2 = checkedTextView.getContext();
                TypedArray typedArray = x2VarM.f1357b;
                WeakHashMap weakHashMap = y0.y0.f25901a;
                y0.v0.c(checkedTextView, context2, iArr, attributeSet, typedArray, i6, 0);
                try {
                    if (!x2VarM.l(4) || (i13 = x2VarM.i(4, 0)) == 0) {
                        z2 = false;
                    } else {
                        try {
                            ((CheckedTextView) textView).setCheckMarkDrawable(k9.c.E(((CheckedTextView) textView).getContext(), i13));
                            z2 = true;
                        } catch (Resources.NotFoundException unused) {
                            z2 = false;
                        }
                    }
                    if (!z2 && x2VarM.l(1) && (i12 = x2VarM.i(1, 0)) != 0) {
                        ((CheckedTextView) textView).setCheckMarkDrawable(k9.c.E(((CheckedTextView) textView).getContext(), i12));
                    }
                    if (x2VarM.l(6)) {
                        ((CheckedTextView) textView).setCheckMarkTintList(x2VarM.b(6));
                    }
                    if (x2VarM.l(7)) {
                        ((CheckedTextView) textView).setCheckMarkTintMode(h1.b(x2VarM.h(7, -1), null));
                        break;
                    }
                    return;
                } finally {
                    x2VarM.n();
                }
            default:
                CompoundButton compoundButton = (CompoundButton) textView;
                Context context3 = compoundButton.getContext();
                int[] iArr2 = d.a.f8217m;
                x2 x2VarM2 = x2.m(context3, attributeSet, iArr2, i6);
                Context context4 = compoundButton.getContext();
                TypedArray typedArray2 = x2VarM2.f1357b;
                WeakHashMap weakHashMap2 = y0.y0.f25901a;
                y0.v0.c(compoundButton, context4, iArr2, attributeSet, typedArray2, i6, 0);
                try {
                    if (x2VarM2.l(1) && (i11 = x2VarM2.i(1, 0)) != 0) {
                        try {
                            ((CompoundButton) textView).setButtonDrawable(k9.c.E(((CompoundButton) textView).getContext(), i11));
                        } catch (Resources.NotFoundException unused2) {
                            z3 = false;
                        }
                        break;
                    } else {
                        z3 = false;
                    }
                    if (!z3 && x2VarM2.l(0) && (i10 = x2VarM2.i(0, 0)) != 0) {
                        ((CompoundButton) textView).setButtonDrawable(k9.c.E(((CompoundButton) textView).getContext(), i10));
                    }
                    if (x2VarM2.l(2)) {
                        c1.b.c((CompoundButton) textView, x2VarM2.b(2));
                    }
                    if (x2VarM2.l(3)) {
                        c1.b.d((CompoundButton) textView, h1.b(x2VarM2.h(3, -1), null));
                        break;
                    }
                    return;
                } finally {
                    x2VarM2.n();
                }
        }
    }
}
