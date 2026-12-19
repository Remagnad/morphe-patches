package androidx.fragment.app;

import android.animation.LayoutTransition;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.os.Bundle;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import y0.y1;

/* JADX INFO: loaded from: classes.dex */
public final class FragmentContainerView extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f2021e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f2022h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public View.OnApplyWindowInsetsListener f2023i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f2024j;

    public FragmentContainerView(Context context) {
        super(context);
        this.f2021e = new ArrayList();
        this.f2022h = new ArrayList();
        this.f2024j = true;
    }

    public final void a(View view) {
        if (this.f2022h.contains(view)) {
            this.f2021e.add(view);
        }
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i6, ViewGroup.LayoutParams layoutParams) {
        gi.k.m(view, "child");
        Object tag = view.getTag(R.id.fragment_container_view_tag);
        if ((tag instanceof Fragment ? (Fragment) tag : null) != null) {
            super.addView(view, i6, layoutParams);
            return;
        }
        throw new IllegalStateException(("Views added to a FragmentContainerView must be associated with a Fragment. View " + view + " is not associated with a Fragment.").toString());
    }

    @Override // android.view.ViewGroup, android.view.View
    public final WindowInsets dispatchApplyWindowInsets(WindowInsets windowInsets) {
        y1 y1VarG;
        gi.k.m(windowInsets, "insets");
        y1 y1VarF = y1.f(null, windowInsets);
        View.OnApplyWindowInsetsListener onApplyWindowInsetsListener = this.f2023i;
        if (onApplyWindowInsetsListener != null) {
            WindowInsets windowInsetsOnApplyWindowInsets = onApplyWindowInsetsListener.onApplyWindowInsets(this, windowInsets);
            gi.k.l(windowInsetsOnApplyWindowInsets, "onApplyWindowInsetsListe…lyWindowInsets(v, insets)");
            y1VarG = y1.f(null, windowInsetsOnApplyWindowInsets);
        } else {
            y1VarG = y0.y0.g(this, y1VarF);
        }
        gi.k.l(y1VarG, "if (applyWindowInsetsLis…, insetsCompat)\n        }");
        if (!y1VarG.f25905a.j()) {
            int childCount = getChildCount();
            for (int i6 = 0; i6 < childCount; i6++) {
                y0.y0.b(getChildAt(i6), y1VarG);
            }
        }
        return windowInsets;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchDraw(Canvas canvas) {
        gi.k.m(canvas, "canvas");
        if (this.f2024j) {
            Iterator it = this.f2021e.iterator();
            while (it.hasNext()) {
                super.drawChild(canvas, (View) it.next(), getDrawingTime());
            }
        }
        super.dispatchDraw(canvas);
    }

    @Override // android.view.ViewGroup
    public final boolean drawChild(Canvas canvas, View view, long j10) {
        gi.k.m(canvas, "canvas");
        gi.k.m(view, "child");
        if (this.f2024j) {
            ArrayList arrayList = this.f2021e;
            if ((!arrayList.isEmpty()) && arrayList.contains(view)) {
                return false;
            }
        }
        return super.drawChild(canvas, view, j10);
    }

    @Override // android.view.ViewGroup
    public final void endViewTransition(View view) {
        gi.k.m(view, "view");
        this.f2022h.remove(view);
        if (this.f2021e.remove(view)) {
            this.f2024j = true;
        }
        super.endViewTransition(view);
    }

    public final <F extends Fragment> F getFragment() {
        d0 d0Var;
        Fragment fragment;
        x0 supportFragmentManager;
        View view = this;
        while (true) {
            d0Var = null;
            if (view == null) {
                fragment = null;
                break;
            }
            Object tag = view.getTag(R.id.fragment_container_view_tag);
            fragment = tag instanceof Fragment ? (Fragment) tag : null;
            if (fragment != null) {
                break;
            }
            Object parent = view.getParent();
            view = parent instanceof View ? (View) parent : null;
        }
        if (fragment == null) {
            for (Context context = getContext(); context instanceof ContextWrapper; context = ((ContextWrapper) context).getBaseContext()) {
                if (context instanceof d0) {
                    d0Var = (d0) context;
                    break;
                }
            }
            if (d0Var == null) {
                throw new IllegalStateException("View " + this + " is not within a subclass of FragmentActivity.");
            }
            supportFragmentManager = d0Var.getSupportFragmentManager();
        } else {
            if (!fragment.isAdded()) {
                throw new IllegalStateException("The Fragment " + fragment + " that owns View " + this + " has already been destroyed. Nested fragments should always use the child FragmentManager.");
            }
            supportFragmentManager = fragment.getChildFragmentManager();
        }
        return (F) supportFragmentManager.C(getId());
    }

    @Override // android.view.View
    public final WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        gi.k.m(windowInsets, "insets");
        return windowInsets;
    }

    @Override // android.view.ViewGroup
    public final void removeAllViewsInLayout() {
        int childCount = getChildCount();
        while (true) {
            childCount--;
            if (-1 >= childCount) {
                super.removeAllViewsInLayout();
                return;
            } else {
                View childAt = getChildAt(childCount);
                gi.k.l(childAt, "view");
                a(childAt);
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public final void removeView(View view) {
        gi.k.m(view, "view");
        a(view);
        super.removeView(view);
    }

    @Override // android.view.ViewGroup
    public final void removeViewAt(int i6) {
        View childAt = getChildAt(i6);
        gi.k.l(childAt, "view");
        a(childAt);
        super.removeViewAt(i6);
    }

    @Override // android.view.ViewGroup
    public final void removeViewInLayout(View view) {
        gi.k.m(view, "view");
        a(view);
        super.removeViewInLayout(view);
    }

    @Override // android.view.ViewGroup
    public final void removeViews(int i6, int i10) {
        int i11 = i6 + i10;
        for (int i12 = i6; i12 < i11; i12++) {
            View childAt = getChildAt(i12);
            gi.k.l(childAt, "view");
            a(childAt);
        }
        super.removeViews(i6, i10);
    }

    @Override // android.view.ViewGroup
    public final void removeViewsInLayout(int i6, int i10) {
        int i11 = i6 + i10;
        for (int i12 = i6; i12 < i11; i12++) {
            View childAt = getChildAt(i12);
            gi.k.l(childAt, "view");
            a(childAt);
        }
        super.removeViewsInLayout(i6, i10);
    }

    public final void setDrawDisappearingViewsLast(boolean z2) {
        this.f2024j = z2;
    }

    @Override // android.view.ViewGroup
    public void setLayoutTransition(LayoutTransition layoutTransition) {
        throw new UnsupportedOperationException("FragmentContainerView does not support Layout Transitions or animateLayoutChanges=\"true\".");
    }

    @Override // android.view.View
    public void setOnApplyWindowInsetsListener(View.OnApplyWindowInsetsListener onApplyWindowInsetsListener) {
        gi.k.m(onApplyWindowInsetsListener, "listener");
        this.f2023i = onApplyWindowInsetsListener;
    }

    @Override // android.view.ViewGroup
    public final void startViewTransition(View view) {
        gi.k.m(view, "view");
        if (view.getParent() == this) {
            this.f2022h.add(view);
        }
        super.startViewTransition(view);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FragmentContainerView(Context context, AttributeSet attributeSet) {
        String str;
        super(context, attributeSet, 0);
        gi.k.m(context, "context");
        this.f2021e = new ArrayList();
        this.f2022h = new ArrayList();
        this.f2024j = true;
        if (attributeSet != null) {
            String classAttribute = attributeSet.getClassAttribute();
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, m1.a.f17396b, 0, 0);
            gi.k.l(typedArrayObtainStyledAttributes, "obtainStyledAttributes(s…efStyleAttr, defStyleRes)");
            if (classAttribute == null) {
                classAttribute = typedArrayObtainStyledAttributes.getString(0);
                str = "android:name";
            } else {
                str = "class";
            }
            typedArrayObtainStyledAttributes.recycle();
            if (classAttribute == null || isInEditMode()) {
                return;
            }
            throw new UnsupportedOperationException("FragmentContainerView must be within a FragmentActivity to use " + str + "=\"" + classAttribute + '\"');
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FragmentContainerView(Context context, AttributeSet attributeSet, x0 x0Var) {
        View view;
        super(context, attributeSet);
        gi.k.m(context, "context");
        gi.k.m(attributeSet, "attrs");
        gi.k.m(x0Var, "fm");
        this.f2021e = new ArrayList();
        this.f2022h = new ArrayList();
        this.f2024j = true;
        String classAttribute = attributeSet.getClassAttribute();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, m1.a.f17396b, 0, 0);
        gi.k.l(typedArrayObtainStyledAttributes, "obtainStyledAttributes(s…efStyleAttr, defStyleRes)");
        classAttribute = classAttribute == null ? typedArrayObtainStyledAttributes.getString(0) : classAttribute;
        String string = typedArrayObtainStyledAttributes.getString(1);
        typedArrayObtainStyledAttributes.recycle();
        int id2 = getId();
        Fragment fragmentC = x0Var.C(id2);
        if (classAttribute != null && fragmentC == null) {
            if (id2 == -1) {
                throw new IllegalStateException(android.support.v4.media.e.r("FragmentContainerView must have an android:id to add Fragment ", classAttribute, string != null ? " with tag ".concat(string) : ""));
            }
            q0 q0VarF = x0Var.F();
            context.getClassLoader();
            Fragment fragmentA = q0VarF.a(classAttribute);
            gi.k.l(fragmentA, "fm.fragmentFactory.insta…ontext.classLoader, name)");
            fragmentA.onInflate(context, attributeSet, (Bundle) null);
            a aVar = new a(x0Var);
            aVar.f2143p = true;
            fragmentA.mContainer = this;
            aVar.c(getId(), fragmentA, string, 1);
            if (!aVar.f2134g) {
                aVar.f2135h = false;
                aVar.f2034q.z(aVar, true);
            } else {
                throw new IllegalStateException("This transaction is already being added to the back stack");
            }
        }
        for (f1 f1Var : x0Var.f2251c.d()) {
            Fragment fragment = f1Var.f2098c;
            if (fragment.mContainerId == getId() && (view = fragment.mView) != null && view.getParent() == null) {
                fragment.mContainer = this;
                f1Var.a();
            }
        }
    }
}
