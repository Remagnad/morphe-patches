package q6;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.StateListAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.util.Property;
import android.view.View;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class l extends j {
    public StateListAnimator K;

    public l(FloatingActionButton floatingActionButton, j4.c cVar) {
        super(floatingActionButton, cVar);
    }

    @Override // q6.j
    public final float e() {
        return this.f20691s.getElevation();
    }

    @Override // q6.j
    public final void f(Rect rect) {
        if (((FloatingActionButton) this.f20692t.f14778h).f5212q) {
            super.f(rect);
            return;
        }
        boolean z2 = this.f20678f;
        FloatingActionButton floatingActionButton = this.f20691s;
        if (!z2 || floatingActionButton.getSizeDimension() >= this.f20683k) {
            rect.set(0, 0, 0, 0);
        } else {
            int sizeDimension = (this.f20683k - floatingActionButton.getSizeDimension()) / 2;
            rect.set(sizeDimension, sizeDimension, sizeDimension, sizeDimension);
        }
    }

    @Override // q6.j
    public final void g(ColorStateList colorStateList, PorterDuff.Mode mode, ColorStateList colorStateList2, int i6) {
        Drawable layerDrawable;
        w6.h hVarS = s();
        this.f20674b = hVarS;
        hVarS.setTintList(colorStateList);
        if (mode != null) {
            this.f20674b.setTintMode(mode);
        }
        w6.h hVar = this.f20674b;
        FloatingActionButton floatingActionButton = this.f20691s;
        hVar.i(floatingActionButton.getContext());
        if (i6 > 0) {
            Context context = floatingActionButton.getContext();
            w6.k kVar = this.f20673a;
            kVar.getClass();
            a aVar = new a(kVar);
            Object obj = n0.g.f17990a;
            int iA = o0.c.a(context, R.color.design_fab_stroke_top_outer_color);
            int iA2 = o0.c.a(context, R.color.design_fab_stroke_top_inner_color);
            int iA3 = o0.c.a(context, R.color.design_fab_stroke_end_inner_color);
            int iA4 = o0.c.a(context, R.color.design_fab_stroke_end_outer_color);
            aVar.f20632i = iA;
            aVar.f20633j = iA2;
            aVar.f20634k = iA3;
            aVar.f20635l = iA4;
            float f10 = i6;
            if (aVar.f20631h != f10) {
                aVar.f20631h = f10;
                aVar.f20625b.setStrokeWidth(f10 * 1.3333f);
                aVar.f20637n = true;
                aVar.invalidateSelf();
            }
            if (colorStateList != null) {
                aVar.f20636m = colorStateList.getColorForState(aVar.getState(), aVar.f20636m);
            }
            aVar.f20639p = colorStateList;
            aVar.f20637n = true;
            aVar.invalidateSelf();
            this.f20676d = aVar;
            a aVar2 = this.f20676d;
            aVar2.getClass();
            w6.h hVar2 = this.f20674b;
            hVar2.getClass();
            layerDrawable = new LayerDrawable(new Drawable[]{aVar2, hVar2});
        } else {
            this.f20676d = null;
            layerDrawable = this.f20674b;
        }
        RippleDrawable rippleDrawable = new RippleDrawable(zn.a.V(colorStateList2), layerDrawable, null);
        this.f20675c = rippleDrawable;
        this.f20677e = rippleDrawable;
    }

    @Override // q6.j
    public final void h() {
    }

    @Override // q6.j
    public final void i() {
        q();
    }

    @Override // q6.j
    public final void j(int[] iArr) {
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // q6.j
    public final void k(float f10, float f11, float f12) {
        FloatingActionButton floatingActionButton = this.f20691s;
        if (floatingActionButton.getStateListAnimator() == this.K) {
            StateListAnimator stateListAnimator = new StateListAnimator();
            stateListAnimator.addState(j.E, r(f10, f12));
            stateListAnimator.addState(j.F, r(f10, f11));
            stateListAnimator.addState(j.G, r(f10, f11));
            stateListAnimator.addState(j.H, r(f10, f11));
            AnimatorSet animatorSet = new AnimatorSet();
            ArrayList arrayList = new ArrayList();
            arrayList.add(ObjectAnimator.ofFloat(floatingActionButton, "elevation", f10).setDuration(0L));
            arrayList.add(ObjectAnimator.ofFloat(floatingActionButton, (Property<FloatingActionButton, Float>) View.TRANSLATION_Z, 0.0f).setDuration(100L));
            animatorSet.playSequentially((Animator[]) arrayList.toArray(new Animator[0]));
            animatorSet.setInterpolator(j.f20672z);
            stateListAnimator.addState(j.I, animatorSet);
            stateListAnimator.addState(j.J, r(0.0f, 0.0f));
            this.K = stateListAnimator;
            floatingActionButton.setStateListAnimator(stateListAnimator);
        }
        if (o()) {
            q();
        }
    }

    @Override // q6.j
    public final void m(ColorStateList colorStateList) {
        Drawable drawable = this.f20675c;
        if (drawable instanceof RippleDrawable) {
            ((RippleDrawable) drawable).setColor(zn.a.V(colorStateList));
        } else {
            super.m(colorStateList);
        }
    }

    @Override // q6.j
    public final boolean o() {
        if (((FloatingActionButton) this.f20692t.f14778h).f5212q) {
            return true;
        }
        return !(!this.f20678f || this.f20691s.getSizeDimension() >= this.f20683k);
    }

    @Override // q6.j
    public final void p() {
    }

    public final AnimatorSet r(float f10, float f11) {
        AnimatorSet animatorSet = new AnimatorSet();
        FloatingActionButton floatingActionButton = this.f20691s;
        animatorSet.play(ObjectAnimator.ofFloat(floatingActionButton, "elevation", f10).setDuration(0L)).with(ObjectAnimator.ofFloat(floatingActionButton, (Property<FloatingActionButton, Float>) View.TRANSLATION_Z, f11).setDuration(100L));
        animatorSet.setInterpolator(j.f20672z);
        return animatorSet;
    }

    public final w6.h s() {
        w6.k kVar = this.f20673a;
        kVar.getClass();
        return new k(kVar);
    }
}
