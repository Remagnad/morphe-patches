package androidx.fragment.app;

import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Log;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.ViewModelStoreOwner;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class f1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l0 f2096a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g1 f2097b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Fragment f2098c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f2099d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f2100e = -1;

    public f1(l0 l0Var, g1 g1Var, Fragment fragment) {
        this.f2096a = l0Var;
        this.f2097b = g1Var;
        this.f2098c = fragment;
    }

    public final void a() {
        View view;
        View view2;
        g1 g1Var = this.f2097b;
        g1Var.getClass();
        Fragment fragment = this.f2098c;
        ViewGroup viewGroup = fragment.mContainer;
        int iIndexOfChild = -1;
        if (viewGroup != null) {
            ArrayList arrayList = g1Var.f2104a;
            int iIndexOf = arrayList.indexOf(fragment);
            for (int i6 = iIndexOf - 1; i6 >= 0; i6--) {
                Fragment fragment2 = (Fragment) arrayList.get(i6);
                if (fragment2.mContainer == viewGroup && (view2 = fragment2.mView) != null) {
                    iIndexOfChild = viewGroup.indexOfChild(view2) + 1;
                }
            }
            while (true) {
                iIndexOf++;
                if (iIndexOf >= arrayList.size()) {
                    break;
                }
                Fragment fragment3 = (Fragment) arrayList.get(iIndexOf);
                if (fragment3.mContainer == viewGroup && (view = fragment3.mView) != null) {
                    iIndexOfChild = viewGroup.indexOfChild(view);
                    break;
                }
            }
        }
        fragment.mContainer.addView(fragment.mView, iIndexOfChild);
    }

    public final void b() {
        boolean zI = x0.I(3);
        Fragment fragment = this.f2098c;
        if (zI) {
            Log.d("FragmentManager", "moveto ATTACHED: " + fragment);
        }
        Fragment fragment2 = fragment.mTarget;
        f1 f1Var = null;
        g1 g1Var = this.f2097b;
        if (fragment2 != null) {
            f1 f1Var2 = (f1) g1Var.f2105b.get(fragment2.mWho);
            if (f1Var2 == null) {
                throw new IllegalStateException("Fragment " + fragment + " declared target fragment " + fragment.mTarget + " that does not belong to this FragmentManager!");
            }
            fragment.mTargetWho = fragment.mTarget.mWho;
            fragment.mTarget = null;
            f1Var = f1Var2;
        } else {
            String str = fragment.mTargetWho;
            if (str != null && (f1Var = (f1) g1Var.f2105b.get(str)) == null) {
                StringBuilder sb2 = new StringBuilder("Fragment ");
                sb2.append(fragment);
                sb2.append(" declared target fragment ");
                throw new IllegalStateException(com.honeyspace.ui.common.parser.a.m(sb2, fragment.mTargetWho, " that does not belong to this FragmentManager!"));
            }
        }
        if (f1Var != null) {
            f1Var.j();
        }
        x0 x0Var = fragment.mFragmentManager;
        fragment.mHost = x0Var.f2270v;
        fragment.mParentFragment = x0Var.f2271x;
        l0 l0Var = this.f2096a;
        l0Var.g(false);
        fragment.performAttach();
        l0Var.b(false);
    }

    public final int c() {
        u1 u1Var;
        int i6;
        Fragment fragment = this.f2098c;
        if (fragment.mFragmentManager == null) {
            return fragment.mState;
        }
        int iMin = this.f2100e;
        int i10 = e1.f2086a[fragment.mMaxState.ordinal()];
        int i11 = 0;
        if (i10 != 1) {
            if (i10 == 2) {
                iMin = Math.min(iMin, 5);
            } else if (i10 != 3) {
                iMin = i10 != 4 ? Math.min(iMin, -1) : Math.min(iMin, 0);
            } else {
                iMin = Math.min(iMin, 1);
            }
        }
        if (fragment.mFromLayout) {
            if (fragment.mInLayout) {
                iMin = Math.max(this.f2100e, 2);
                View view = fragment.mView;
                if (view != null && view.getParent() == null) {
                    iMin = Math.min(iMin, 2);
                }
            } else {
                iMin = this.f2100e < 4 ? Math.min(iMin, fragment.mState) : Math.min(iMin, 1);
            }
        }
        if (!fragment.mAdded) {
            iMin = Math.min(iMin, 1);
        }
        ViewGroup viewGroup = fragment.mContainer;
        if (viewGroup != null) {
            v1 v1VarG = v1.g(viewGroup, fragment.getParentFragmentManager());
            v1VarG.getClass();
            u1 u1VarD = v1VarG.d(fragment);
            if (u1VarD != null) {
                i6 = u1VarD.f2209b;
            } else {
                Iterator it = v1VarG.f2219c.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        u1Var = null;
                        break;
                    }
                    u1Var = (u1) it.next();
                    if (u1Var.f2210c.equals(fragment) && !u1Var.f2213f) {
                        break;
                    }
                }
                if (u1Var != null) {
                    i6 = u1Var.f2209b;
                }
            }
            i11 = i6;
        }
        if (i11 == 2) {
            iMin = Math.min(iMin, 6);
        } else if (i11 == 3) {
            iMin = Math.max(iMin, 3);
        } else if (fragment.mRemoving) {
            iMin = fragment.isInBackStack() ? Math.min(iMin, 1) : Math.min(iMin, -1);
        }
        if (fragment.mDeferStart && fragment.mState < 5) {
            iMin = Math.min(iMin, 4);
        }
        if (x0.I(2)) {
            Log.v("FragmentManager", "computeExpectedState() of " + iMin + " for " + fragment);
        }
        return iMin;
    }

    public final void d() {
        boolean zI = x0.I(3);
        Fragment fragment = this.f2098c;
        if (zI) {
            Log.d("FragmentManager", "moveto CREATED: " + fragment);
        }
        if (fragment.mIsCreated) {
            fragment.restoreChildFragmentState(fragment.mSavedFragmentState);
            fragment.mState = 1;
        } else {
            l0 l0Var = this.f2096a;
            l0Var.h(false);
            fragment.performCreate(fragment.mSavedFragmentState);
            l0Var.c(false);
        }
    }

    public final void e() {
        String resourceName;
        Fragment fragment = this.f2098c;
        if (fragment.mFromLayout) {
            return;
        }
        if (x0.I(3)) {
            Log.d("FragmentManager", "moveto CREATE_VIEW: " + fragment);
        }
        LayoutInflater layoutInflaterPerformGetLayoutInflater = fragment.performGetLayoutInflater(fragment.mSavedFragmentState);
        ViewGroup viewGroup = fragment.mContainer;
        if (viewGroup == null) {
            int i6 = fragment.mContainerId;
            if (i6 == 0) {
                viewGroup = null;
            } else {
                if (i6 == -1) {
                    throw new IllegalArgumentException(android.support.v4.media.e.o("Cannot create fragment ", fragment, " for a container view with no id"));
                }
                viewGroup = (ViewGroup) fragment.mFragmentManager.w.b(i6);
                if (viewGroup == null) {
                    if (!fragment.mRestored) {
                        try {
                            resourceName = fragment.getResources().getResourceName(fragment.mContainerId);
                        } catch (Resources.NotFoundException unused) {
                            resourceName = "unknown";
                        }
                        throw new IllegalArgumentException("No view found for id 0x" + Integer.toHexString(fragment.mContainerId) + " (" + resourceName + ") for fragment " + fragment);
                    }
                } else if (!(viewGroup instanceof FragmentContainerView)) {
                    n1.b bVar = n1.c.f18010a;
                    n1.d dVar = new n1.d(fragment, viewGroup, 1);
                    n1.c.c(dVar);
                    n1.b bVarA = n1.c.a(fragment);
                    if (bVarA.f18008a.contains(n1.a.DETECT_WRONG_FRAGMENT_CONTAINER) && n1.c.e(bVarA, fragment.getClass(), n1.d.class)) {
                        n1.c.b(bVarA, dVar);
                    }
                }
            }
        }
        fragment.mContainer = viewGroup;
        fragment.performCreateView(layoutInflaterPerformGetLayoutInflater, viewGroup, fragment.mSavedFragmentState);
        View view = fragment.mView;
        if (view != null) {
            view.setSaveFromParentEnabled(false);
            fragment.mView.setTag(R.id.fragment_container_view_tag, fragment);
            if (viewGroup != null) {
                a();
            }
            if (fragment.mHidden) {
                fragment.mView.setVisibility(8);
            }
            View view2 = fragment.mView;
            WeakHashMap weakHashMap = y0.y0.f25901a;
            if (y0.n0.b(view2)) {
                y0.o0.c(fragment.mView);
            } else {
                View view3 = fragment.mView;
                view3.addOnAttachStateChangeListener(new j0(this, view3));
            }
            fragment.performViewCreated();
            this.f2096a.m(false);
            int visibility = fragment.mView.getVisibility();
            fragment.setPostOnViewCreatedAlpha(fragment.mView.getAlpha());
            if (fragment.mContainer != null && visibility == 0) {
                View viewFindFocus = fragment.mView.findFocus();
                if (viewFindFocus != null) {
                    fragment.setFocusedView(viewFindFocus);
                    if (x0.I(2)) {
                        Log.v("FragmentManager", "requestFocus: Saved focused view " + viewFindFocus + " for Fragment " + fragment);
                    }
                }
                fragment.mView.setAlpha(0.0f);
            }
        }
        fragment.mState = 2;
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0054  */
    public final void f() {
        boolean z2;
        Fragment fragmentB;
        boolean zI = x0.I(3);
        Fragment fragment = this.f2098c;
        if (zI) {
            Log.d("FragmentManager", "movefrom CREATED: " + fragment);
        }
        boolean zIsChangingConfigurations = true;
        boolean z3 = fragment.mRemoving && !fragment.isInBackStack();
        g1 g1Var = this.f2097b;
        if (z3 && !fragment.mBeingSaved) {
            g1Var.i(fragment.mWho, null);
        }
        if (z3) {
            z2 = true;
        } else {
            b1 b1Var = g1Var.f2107d;
            if ((b1Var.f2055e.containsKey(fragment.mWho) && b1Var.f2058j) ? b1Var.f2059k : true) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        if (!z2) {
            String str = fragment.mTargetWho;
            if (str != null && (fragmentB = g1Var.b(str)) != null && fragmentB.mRetainInstance) {
                fragment.mTarget = fragmentB;
            }
            fragment.mState = 0;
            return;
        }
        i0 i0Var = fragment.mHost;
        if (i0Var instanceof ViewModelStoreOwner) {
            zIsChangingConfigurations = g1Var.f2107d.f2059k;
        } else {
            Context context = i0Var.f2125h;
            if (context instanceof Activity) {
                zIsChangingConfigurations = true ^ ((Activity) context).isChangingConfigurations();
            }
        }
        if ((z3 && !fragment.mBeingSaved) || zIsChangingConfigurations) {
            g1Var.f2107d.b(fragment);
        }
        fragment.performDestroy();
        this.f2096a.d(false);
        for (f1 f1Var : g1Var.d()) {
            if (f1Var != null) {
                String str2 = fragment.mWho;
                Fragment fragment2 = f1Var.f2098c;
                if (str2.equals(fragment2.mTargetWho)) {
                    fragment2.mTarget = fragment;
                    fragment2.mTargetWho = null;
                }
            }
        }
        String str3 = fragment.mTargetWho;
        if (str3 != null) {
            fragment.mTarget = g1Var.b(str3);
        }
        g1Var.h(this);
    }

    public final void g() {
        View view;
        boolean zI = x0.I(3);
        Fragment fragment = this.f2098c;
        if (zI) {
            Log.d("FragmentManager", "movefrom CREATE_VIEW: " + fragment);
        }
        ViewGroup viewGroup = fragment.mContainer;
        if (viewGroup != null && (view = fragment.mView) != null) {
            viewGroup.removeView(view);
        }
        fragment.performDestroyView();
        this.f2096a.n(false);
        fragment.mContainer = null;
        fragment.mView = null;
        fragment.mViewLifecycleOwner = null;
        fragment.mViewLifecycleOwnerLiveData.setValue(null);
        fragment.mInLayout = false;
    }

    public final void h() {
        boolean zI = x0.I(3);
        Fragment fragment = this.f2098c;
        if (zI) {
            Log.d("FragmentManager", "movefrom ATTACHED: " + fragment);
        }
        fragment.performDetach();
        boolean z2 = false;
        this.f2096a.e(false);
        fragment.mState = -1;
        fragment.mHost = null;
        fragment.mParentFragment = null;
        fragment.mFragmentManager = null;
        boolean z3 = true;
        if (fragment.mRemoving && !fragment.isInBackStack()) {
            z2 = true;
        }
        if (!z2) {
            b1 b1Var = this.f2097b.f2107d;
            if (b1Var.f2055e.containsKey(fragment.mWho) && b1Var.f2058j) {
                z3 = b1Var.f2059k;
            }
            if (!z3) {
                return;
            }
        }
        if (x0.I(3)) {
            Log.d("FragmentManager", "initState called for fragment: " + fragment);
        }
        fragment.initState();
    }

    public final void i() {
        Fragment fragment = this.f2098c;
        if (fragment.mFromLayout && fragment.mInLayout && !fragment.mPerformedCreateView) {
            if (x0.I(3)) {
                Log.d("FragmentManager", "moveto CREATE_VIEW: " + fragment);
            }
            fragment.performCreateView(fragment.performGetLayoutInflater(fragment.mSavedFragmentState), null, fragment.mSavedFragmentState);
            View view = fragment.mView;
            if (view != null) {
                view.setSaveFromParentEnabled(false);
                fragment.mView.setTag(R.id.fragment_container_view_tag, fragment);
                if (fragment.mHidden) {
                    fragment.mView.setVisibility(8);
                }
                fragment.performViewCreated();
                this.f2096a.m(false);
                fragment.mState = 2;
            }
        }
    }

    public final void j() {
        ViewGroup viewGroup;
        ViewGroup viewGroup2;
        ViewGroup viewGroup3;
        boolean z2 = this.f2099d;
        Fragment fragment = this.f2098c;
        if (z2) {
            if (x0.I(2)) {
                Log.v("FragmentManager", "Ignoring re-entrant call to moveToExpectedState() for " + fragment);
                return;
            }
            return;
        }
        try {
            this.f2099d = true;
            boolean z3 = false;
            while (true) {
                int iC = c();
                int i6 = fragment.mState;
                g1 g1Var = this.f2097b;
                if (iC == i6) {
                    if (!z3 && i6 == -1 && fragment.mRemoving && !fragment.isInBackStack() && !fragment.mBeingSaved) {
                        if (x0.I(3)) {
                            Log.d("FragmentManager", "Cleaning up state of never attached fragment: " + fragment);
                        }
                        g1Var.f2107d.b(fragment);
                        g1Var.h(this);
                        if (x0.I(3)) {
                            Log.d("FragmentManager", "initState called for fragment: " + fragment);
                        }
                        fragment.initState();
                    }
                    if (fragment.mHiddenChanged) {
                        if (fragment.mView != null && (viewGroup = fragment.mContainer) != null) {
                            v1 v1VarG = v1.g(viewGroup, fragment.getParentFragmentManager());
                            if (fragment.mHidden) {
                                v1VarG.getClass();
                                if (x0.I(2)) {
                                    Log.v("FragmentManager", "SpecialEffectsController: Enqueuing hide operation for fragment " + fragment);
                                }
                                v1VarG.a(3, 1, this);
                            } else {
                                v1VarG.getClass();
                                if (x0.I(2)) {
                                    Log.v("FragmentManager", "SpecialEffectsController: Enqueuing show operation for fragment " + fragment);
                                }
                                v1VarG.a(2, 1, this);
                            }
                        }
                        x0 x0Var = fragment.mFragmentManager;
                        if (x0Var != null && fragment.mAdded && x0.J(fragment)) {
                            x0Var.F = true;
                        }
                        fragment.mHiddenChanged = false;
                        fragment.onHiddenChanged(fragment.mHidden);
                        fragment.mChildFragmentManager.o();
                    }
                    return;
                }
                l0 l0Var = this.f2096a;
                if (iC <= i6) {
                    switch (i6 - 1) {
                        case -1:
                            h();
                            break;
                        case 0:
                            if (fragment.mBeingSaved) {
                                if (((d1) g1Var.f2106c.get(fragment.mWho)) == null) {
                                    m();
                                }
                            }
                            f();
                            break;
                        case 1:
                            g();
                            fragment.mState = 1;
                            break;
                        case 2:
                            fragment.mInLayout = false;
                            fragment.mState = 2;
                            break;
                        case 3:
                            if (x0.I(3)) {
                                Log.d("FragmentManager", "movefrom ACTIVITY_CREATED: " + fragment);
                            }
                            if (fragment.mBeingSaved) {
                                m();
                            } else if (fragment.mView != null && fragment.mSavedViewState == null) {
                                n();
                            }
                            if (fragment.mView != null && (viewGroup2 = fragment.mContainer) != null) {
                                v1 v1VarG2 = v1.g(viewGroup2, fragment.getParentFragmentManager());
                                v1VarG2.getClass();
                                if (x0.I(2)) {
                                    Log.v("FragmentManager", "SpecialEffectsController: Enqueuing remove operation for fragment " + fragment);
                                }
                                v1VarG2.a(1, 3, this);
                            }
                            fragment.mState = 3;
                            break;
                        case 4:
                            if (x0.I(3)) {
                                Log.d("FragmentManager", "movefrom STARTED: " + fragment);
                            }
                            fragment.performStop();
                            l0Var.l(false);
                            break;
                        case 5:
                            fragment.mState = 5;
                            break;
                        case 6:
                            if (x0.I(3)) {
                                Log.d("FragmentManager", "movefrom RESUMED: " + fragment);
                            }
                            fragment.performPause();
                            l0Var.f(false);
                            break;
                    }
                } else {
                    switch (i6 + 1) {
                        case 0:
                            b();
                            break;
                        case 1:
                            d();
                            break;
                        case 2:
                            i();
                            e();
                            break;
                        case 3:
                            if (x0.I(3)) {
                                Log.d("FragmentManager", "moveto ACTIVITY_CREATED: " + fragment);
                            }
                            fragment.performActivityCreated(fragment.mSavedFragmentState);
                            l0Var.a(false);
                            break;
                        case 4:
                            if (fragment.mView != null && (viewGroup3 = fragment.mContainer) != null) {
                                v1 v1VarG3 = v1.g(viewGroup3, fragment.getParentFragmentManager());
                                int iB = android.support.v4.media.e.b(fragment.mView.getVisibility());
                                v1VarG3.getClass();
                                if (x0.I(2)) {
                                    Log.v("FragmentManager", "SpecialEffectsController: Enqueuing add operation for fragment " + fragment);
                                }
                                v1VarG3.a(iB, 2, this);
                            }
                            fragment.mState = 4;
                            break;
                        case 5:
                            if (x0.I(3)) {
                                Log.d("FragmentManager", "moveto STARTED: " + fragment);
                            }
                            fragment.performStart();
                            l0Var.k(false);
                            break;
                        case 6:
                            fragment.mState = 6;
                            break;
                        case 7:
                            l();
                            break;
                    }
                }
                z3 = true;
            }
        } finally {
            this.f2099d = false;
        }
    }

    public final void k(ClassLoader classLoader) {
        Fragment fragment = this.f2098c;
        Bundle bundle = fragment.mSavedFragmentState;
        if (bundle == null) {
            return;
        }
        bundle.setClassLoader(classLoader);
        fragment.mSavedViewState = fragment.mSavedFragmentState.getSparseParcelableArray("android:view_state");
        fragment.mSavedViewRegistryState = fragment.mSavedFragmentState.getBundle("android:view_registry_state");
        fragment.mTargetWho = fragment.mSavedFragmentState.getString("android:target_state");
        if (fragment.mTargetWho != null) {
            fragment.mTargetRequestCode = fragment.mSavedFragmentState.getInt("android:target_req_state", 0);
        }
        Boolean bool = fragment.mSavedUserVisibleHint;
        if (bool != null) {
            fragment.mUserVisibleHint = bool.booleanValue();
            fragment.mSavedUserVisibleHint = null;
        } else {
            fragment.mUserVisibleHint = fragment.mSavedFragmentState.getBoolean("android:user_visible_hint", true);
        }
        if (fragment.mUserVisibleHint) {
            return;
        }
        fragment.mDeferStart = true;
    }

    public final void l() {
        boolean z2;
        boolean zI = x0.I(3);
        Fragment fragment = this.f2098c;
        if (zI) {
            Log.d("FragmentManager", "moveto RESUMED: " + fragment);
        }
        View focusedView = fragment.getFocusedView();
        if (focusedView != null) {
            if (focusedView != fragment.mView) {
                ViewParent parent = focusedView.getParent();
                while (true) {
                    if (parent == null) {
                        z2 = false;
                        break;
                    } else {
                        if (parent == fragment.mView) {
                            z2 = true;
                            break;
                        }
                        parent = parent.getParent();
                    }
                }
            } else {
                z2 = true;
                break;
            }
            if (z2) {
                boolean zRequestFocus = focusedView.requestFocus();
                if (x0.I(2)) {
                    StringBuilder sb2 = new StringBuilder("requestFocus: Restoring focused view ");
                    sb2.append(focusedView);
                    sb2.append(" ");
                    sb2.append(zRequestFocus ? "succeeded" : "failed");
                    sb2.append(" on Fragment ");
                    sb2.append(fragment);
                    sb2.append(" resulting in focused view ");
                    sb2.append(fragment.mView.findFocus());
                    Log.v("FragmentManager", sb2.toString());
                }
            }
        }
        fragment.setFocusedView(null);
        fragment.performResume();
        this.f2096a.i(false);
        fragment.mSavedFragmentState = null;
        fragment.mSavedViewState = null;
        fragment.mSavedViewRegistryState = null;
    }

    public final void m() {
        Fragment fragment = this.f2098c;
        d1 d1Var = new d1(fragment);
        if (fragment.mState <= -1 || d1Var.f2081s != null) {
            d1Var.f2081s = fragment.mSavedFragmentState;
        } else {
            Bundle bundle = new Bundle();
            fragment.performSaveInstanceState(bundle);
            this.f2096a.j(false);
            if (bundle.isEmpty()) {
                bundle = null;
            }
            if (fragment.mView != null) {
                n();
            }
            if (fragment.mSavedViewState != null) {
                if (bundle == null) {
                    bundle = new Bundle();
                }
                bundle.putSparseParcelableArray("android:view_state", fragment.mSavedViewState);
            }
            if (fragment.mSavedViewRegistryState != null) {
                if (bundle == null) {
                    bundle = new Bundle();
                }
                bundle.putBundle("android:view_registry_state", fragment.mSavedViewRegistryState);
            }
            if (!fragment.mUserVisibleHint) {
                if (bundle == null) {
                    bundle = new Bundle();
                }
                bundle.putBoolean("android:user_visible_hint", fragment.mUserVisibleHint);
            }
            d1Var.f2081s = bundle;
            if (fragment.mTargetWho != null) {
                if (bundle == null) {
                    d1Var.f2081s = new Bundle();
                }
                d1Var.f2081s.putString("android:target_state", fragment.mTargetWho);
                int i6 = fragment.mTargetRequestCode;
                if (i6 != 0) {
                    d1Var.f2081s.putInt("android:target_req_state", i6);
                }
            }
        }
        this.f2097b.i(fragment.mWho, d1Var);
    }

    public final void n() {
        Fragment fragment = this.f2098c;
        if (fragment.mView == null) {
            return;
        }
        if (x0.I(2)) {
            Log.v("FragmentManager", "Saving view state for fragment " + fragment + " with view " + fragment.mView);
        }
        SparseArray<Parcelable> sparseArray = new SparseArray<>();
        fragment.mView.saveHierarchyState(sparseArray);
        if (sparseArray.size() > 0) {
            fragment.mSavedViewState = sparseArray;
        }
        Bundle bundle = new Bundle();
        fragment.mViewLifecycleOwner.f2198k.c(bundle);
        if (bundle.isEmpty()) {
            return;
        }
        fragment.mSavedViewRegistryState = bundle;
    }

    public f1(l0 l0Var, g1 g1Var, ClassLoader classLoader, q0 q0Var, d1 d1Var) {
        this.f2096a = l0Var;
        this.f2097b = g1Var;
        Fragment fragmentA = q0Var.a(d1Var.f2069e);
        Bundle bundle = d1Var.f2078p;
        if (bundle != null) {
            bundle.setClassLoader(classLoader);
        }
        fragmentA.setArguments(bundle);
        fragmentA.mWho = d1Var.f2070h;
        fragmentA.mFromLayout = d1Var.f2071i;
        fragmentA.mRestored = true;
        fragmentA.mFragmentId = d1Var.f2072j;
        fragmentA.mContainerId = d1Var.f2073k;
        fragmentA.mTag = d1Var.f2074l;
        fragmentA.mRetainInstance = d1Var.f2075m;
        fragmentA.mRemoving = d1Var.f2076n;
        fragmentA.mDetached = d1Var.f2077o;
        fragmentA.mHidden = d1Var.f2079q;
        fragmentA.mMaxState = Lifecycle.State.values()[d1Var.f2080r];
        Bundle bundle2 = d1Var.f2081s;
        if (bundle2 != null) {
            fragmentA.mSavedFragmentState = bundle2;
        } else {
            fragmentA.mSavedFragmentState = new Bundle();
        }
        this.f2098c = fragmentA;
        if (x0.I(2)) {
            Log.v("FragmentManager", "Instantiated fragment " + fragmentA);
        }
    }

    public f1(l0 l0Var, g1 g1Var, Fragment fragment, d1 d1Var) {
        this.f2096a = l0Var;
        this.f2097b = g1Var;
        this.f2098c = fragment;
        fragment.mSavedViewState = null;
        fragment.mSavedViewRegistryState = null;
        fragment.mBackStackNesting = 0;
        fragment.mInLayout = false;
        fragment.mAdded = false;
        Fragment fragment2 = fragment.mTarget;
        fragment.mTargetWho = fragment2 != null ? fragment2.mWho : null;
        fragment.mTarget = null;
        Bundle bundle = d1Var.f2081s;
        if (bundle != null) {
            fragment.mSavedFragmentState = bundle;
        } else {
            fragment.mSavedFragmentState = new Bundle();
        }
    }
}
