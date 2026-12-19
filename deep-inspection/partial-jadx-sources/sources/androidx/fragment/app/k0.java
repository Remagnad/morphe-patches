package androidx.fragment.app;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
public final class k0 implements LayoutInflater.Factory2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final x0 f2154e;

    public k0(x0 x0Var) {
        this.f2154e = x0Var;
    }

    @Override // android.view.LayoutInflater.Factory
    public final View onCreateView(String str, Context context, AttributeSet attributeSet) {
        return onCreateView(null, str, context, attributeSet);
    }

    @Override // android.view.LayoutInflater.Factory2
    public final View onCreateView(View view, String str, Context context, AttributeSet attributeSet) {
        boolean zIsAssignableFrom;
        f1 f1VarG;
        boolean zEquals = FragmentContainerView.class.getName().equals(str);
        x0 x0Var = this.f2154e;
        if (zEquals) {
            return new FragmentContainerView(context, attributeSet, x0Var);
        }
        if (!"fragment".equals(str)) {
            return null;
        }
        String attributeValue = attributeSet.getAttributeValue(null, "class");
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, m1.a.f17395a);
        if (attributeValue == null) {
            attributeValue = typedArrayObtainStyledAttributes.getString(0);
        }
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(1, -1);
        String string = typedArrayObtainStyledAttributes.getString(2);
        typedArrayObtainStyledAttributes.recycle();
        if (attributeValue != null) {
            try {
                zIsAssignableFrom = Fragment.class.isAssignableFrom(q0.b(context.getClassLoader(), attributeValue));
            } catch (ClassNotFoundException unused) {
                zIsAssignableFrom = false;
            }
            if (zIsAssignableFrom) {
                int id2 = view != null ? view.getId() : 0;
                if (id2 == -1 && resourceId == -1 && string == null) {
                    throw new IllegalArgumentException(attributeSet.getPositionDescription() + ": Must specify unique android:id, android:tag, or have a parent with an id for " + attributeValue);
                }
                Fragment fragmentC = resourceId != -1 ? x0Var.C(resourceId) : null;
                if (fragmentC == null && string != null) {
                    fragmentC = x0Var.D(string);
                }
                if (fragmentC == null && id2 != -1) {
                    fragmentC = x0Var.C(id2);
                }
                if (fragmentC == null) {
                    q0 q0VarF = x0Var.F();
                    context.getClassLoader();
                    fragmentC = q0VarF.a(attributeValue);
                    fragmentC.mFromLayout = true;
                    fragmentC.mFragmentId = resourceId != 0 ? resourceId : id2;
                    fragmentC.mContainerId = id2;
                    fragmentC.mTag = string;
                    fragmentC.mInLayout = true;
                    fragmentC.mFragmentManager = x0Var;
                    i0 i0Var = x0Var.f2270v;
                    fragmentC.mHost = i0Var;
                    fragmentC.onInflate(i0Var.f2125h, attributeSet, fragmentC.mSavedFragmentState);
                    f1VarG = x0Var.a(fragmentC);
                    if (x0.I(2)) {
                        Log.v("FragmentManager", "Fragment " + fragmentC + " has been inflated via the <fragment> tag: id=0x" + Integer.toHexString(resourceId));
                    }
                } else {
                    if (fragmentC.mInLayout) {
                        throw new IllegalArgumentException(attributeSet.getPositionDescription() + ": Duplicate id 0x" + Integer.toHexString(resourceId) + ", tag " + string + ", or parent id 0x" + Integer.toHexString(id2) + " with another fragment for " + attributeValue);
                    }
                    fragmentC.mInLayout = true;
                    fragmentC.mFragmentManager = x0Var;
                    i0 i0Var2 = x0Var.f2270v;
                    fragmentC.mHost = i0Var2;
                    fragmentC.onInflate(i0Var2.f2125h, attributeSet, fragmentC.mSavedFragmentState);
                    f1VarG = x0Var.g(fragmentC);
                    if (x0.I(2)) {
                        Log.v("FragmentManager", "Retained Fragment " + fragmentC + " has been re-attached via the <fragment> tag: id=0x" + Integer.toHexString(resourceId));
                    }
                }
                ViewGroup viewGroup = (ViewGroup) view;
                n1.b bVar = n1.c.f18010a;
                n1.d dVar = new n1.d(fragmentC, viewGroup, 0);
                n1.c.c(dVar);
                n1.b bVarA = n1.c.a(fragmentC);
                if (bVarA.f18008a.contains(n1.a.DETECT_FRAGMENT_TAG_USAGE) && n1.c.e(bVarA, fragmentC.getClass(), n1.d.class)) {
                    n1.c.b(bVarA, dVar);
                }
                fragmentC.mContainer = viewGroup;
                f1VarG.j();
                f1VarG.i();
                View view2 = fragmentC.mView;
                if (view2 == null) {
                    throw new IllegalStateException(android.support.v4.media.e.r("Fragment ", attributeValue, " did not create a view."));
                }
                if (resourceId != 0) {
                    view2.setId(resourceId);
                }
                if (fragmentC.mView.getTag() == null) {
                    fragmentC.mView.setTag(string);
                }
                fragmentC.mView.addOnAttachStateChangeListener(new j0(this, f1VarG));
                return fragmentC.mView;
            }
        }
        return null;
    }
}
