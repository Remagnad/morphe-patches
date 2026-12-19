package androidx.percentlayout.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import j4.c;
import java.util.WeakHashMap;
import r1.a;
import r1.b;
import r1.d;
import y0.j;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class PercentRelativeLayout extends RelativeLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f2294e;

    public PercentRelativeLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f2294e = new c(this);
    }

    @Override // android.widget.RelativeLayout, android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new d();
    }

    @Override // android.widget.RelativeLayout, android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new d(getContext(), attributeSet);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.widget.RelativeLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        c cVar = this.f2294e;
        int childCount = ((ViewGroup) cVar.f14778h).getChildCount();
        for (int i13 = 0; i13 < childCount; i13++) {
            ViewGroup.LayoutParams layoutParams = ((ViewGroup) cVar.f14778h).getChildAt(i13).getLayoutParams();
            if (layoutParams instanceof b) {
                d dVar = (d) ((b) layoutParams);
                if (dVar.f21102e == null) {
                    dVar.f21102e = new a();
                }
                a aVar = dVar.f21102e;
                if (aVar != null) {
                    boolean z3 = layoutParams instanceof ViewGroup.MarginLayoutParams;
                    r1.c cVar2 = aVar.f21099j;
                    if (z3) {
                        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                        if (!cVar2.f21101b) {
                            ((ViewGroup.LayoutParams) marginLayoutParams).width = ((ViewGroup.MarginLayoutParams) cVar2).width;
                        }
                        if (!cVar2.f21100a) {
                            ((ViewGroup.LayoutParams) marginLayoutParams).height = ((ViewGroup.MarginLayoutParams) cVar2).height;
                        }
                        cVar2.f21101b = false;
                        cVar2.f21100a = false;
                        marginLayoutParams.leftMargin = ((ViewGroup.MarginLayoutParams) cVar2).leftMargin;
                        marginLayoutParams.topMargin = ((ViewGroup.MarginLayoutParams) cVar2).topMargin;
                        marginLayoutParams.rightMargin = ((ViewGroup.MarginLayoutParams) cVar2).rightMargin;
                        marginLayoutParams.bottomMargin = ((ViewGroup.MarginLayoutParams) cVar2).bottomMargin;
                        j.h(marginLayoutParams, j.c(cVar2));
                        j.g(marginLayoutParams, j.b(cVar2));
                    } else {
                        if (!cVar2.f21101b) {
                            layoutParams.width = ((ViewGroup.MarginLayoutParams) cVar2).width;
                        }
                        if (!cVar2.f21100a) {
                            layoutParams.height = ((ViewGroup.MarginLayoutParams) cVar2).height;
                        }
                        cVar2.f21101b = false;
                        cVar2.f21100a = false;
                    }
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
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
    @Override // android.widget.RelativeLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        boolean z2;
        c cVar = this.f2294e;
        cVar.getClass();
        int size = (View.MeasureSpec.getSize(i6) - ((ViewGroup) cVar.f14778h).getPaddingLeft()) - ((ViewGroup) cVar.f14778h).getPaddingRight();
        int size2 = (View.MeasureSpec.getSize(i10) - ((ViewGroup) cVar.f14778h).getPaddingTop()) - ((ViewGroup) cVar.f14778h).getPaddingBottom();
        int childCount = ((ViewGroup) cVar.f14778h).getChildCount();
        int i11 = 0;
        while (true) {
            boolean z3 = true;
            if (i11 >= childCount) {
                break;
            }
            View childAt = ((ViewGroup) cVar.f14778h).getChildAt(i11);
            ViewGroup.LayoutParams layoutParams = childAt.getLayoutParams();
            if (layoutParams instanceof b) {
                d dVar = (d) ((b) layoutParams);
                if (dVar.f21102e == null) {
                    dVar.f21102e = new a();
                }
                a aVar = dVar.f21102e;
                if (aVar != null) {
                    if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
                        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                        aVar.a(marginLayoutParams, size, size2);
                        int i12 = marginLayoutParams.leftMargin;
                        r1.c cVar2 = aVar.f21099j;
                        ((ViewGroup.MarginLayoutParams) cVar2).leftMargin = i12;
                        ((ViewGroup.MarginLayoutParams) cVar2).topMargin = marginLayoutParams.topMargin;
                        ((ViewGroup.MarginLayoutParams) cVar2).rightMargin = marginLayoutParams.rightMargin;
                        ((ViewGroup.MarginLayoutParams) cVar2).bottomMargin = marginLayoutParams.bottomMargin;
                        j.h(cVar2, j.c(marginLayoutParams));
                        j.g(cVar2, j.b(marginLayoutParams));
                        float f10 = aVar.f21092c;
                        if (f10 >= 0.0f) {
                            marginLayoutParams.leftMargin = Math.round(size * f10);
                        }
                        float f11 = aVar.f21093d;
                        if (f11 >= 0.0f) {
                            marginLayoutParams.topMargin = Math.round(size2 * f11);
                        }
                        float f12 = aVar.f21094e;
                        if (f12 >= 0.0f) {
                            marginLayoutParams.rightMargin = Math.round(size * f12);
                        }
                        float f13 = aVar.f21095f;
                        if (f13 >= 0.0f) {
                            marginLayoutParams.bottomMargin = Math.round(size2 * f13);
                        }
                        float f14 = aVar.f21096g;
                        if (f14 >= 0.0f) {
                            j.h(marginLayoutParams, Math.round(size * f14));
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                        float f15 = aVar.f21097h;
                        if (f15 >= 0.0f) {
                            j.g(marginLayoutParams, Math.round(size * f15));
                        } else {
                            z3 = z2;
                        }
                        if (z3) {
                            WeakHashMap weakHashMap = y0.f25901a;
                            j.e(marginLayoutParams, l0.d(childAt));
                        }
                    } else {
                        aVar.a(layoutParams, size, size2);
                    }
                }
            }
            i11++;
        }
        super.onMeasure(i6, i10);
        int childCount2 = ((ViewGroup) cVar.f14778h).getChildCount();
        boolean z9 = false;
        for (int i13 = 0; i13 < childCount2; i13++) {
            View childAt2 = ((ViewGroup) cVar.f14778h).getChildAt(i13);
            ViewGroup.LayoutParams layoutParams2 = childAt2.getLayoutParams();
            if (layoutParams2 instanceof b) {
                d dVar2 = (d) ((b) layoutParams2);
                if (dVar2.f21102e == null) {
                    dVar2.f21102e = new a();
                }
                a aVar2 = dVar2.f21102e;
                if (aVar2 != null) {
                    int measuredWidthAndState = childAt2.getMeasuredWidthAndState() & TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR;
                    r1.c cVar3 = aVar2.f21099j;
                    if (measuredWidthAndState == 16777216 && aVar2.f21090a >= 0.0f && ((ViewGroup.MarginLayoutParams) cVar3).width == -2) {
                        layoutParams2.width = -2;
                        z9 = true;
                    }
                    if ((childAt2.getMeasuredHeightAndState() & TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR) == 16777216 && aVar2.f21091b >= 0.0f && ((ViewGroup.MarginLayoutParams) cVar3).height == -2) {
                        layoutParams2.height = -2;
                        z9 = true;
                    }
                }
            }
        }
        if (z9) {
            super.onMeasure(i6, i10);
        }
    }

    @Override // android.widget.RelativeLayout, android.view.ViewGroup
    public final RelativeLayout.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new d(getContext(), attributeSet);
    }
}
