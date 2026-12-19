package androidx.fragment.app;

import android.content.Context;
import android.content.Intent;
import android.content.IntentSender;
import android.os.Bundle;
import android.util.AttributeSet;
import android.view.MenuItem;
import android.view.View;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleRegistry;
import com.honeyspace.common.performance.BinderChecker;
import java.io.FileDescriptor;
import java.io.PrintWriter;

/* JADX INFO: loaded from: classes.dex */
public abstract class d0 extends androidx.activity.i implements n0.d, n0.e {
    static final String LIFECYCLE_TAG = "android:support:lifecycle";
    boolean mCreated;
    final LifecycleRegistry mFragmentLifecycleRegistry;
    final h0 mFragments;
    boolean mResumed;
    boolean mStopped;

    public d0() {
        this.mFragments = new h0(new c0(this));
        this.mFragmentLifecycleRegistry = new LifecycleRegistry(this);
        this.mStopped = true;
        f();
    }

    public static void d(d0 d0Var) {
        i0 i0Var = d0Var.mFragments.f2111a;
        i0Var.f2127j.b(i0Var, i0Var, null);
    }

    public static /* synthetic */ Bundle e(d0 d0Var) {
        d0Var.markFragmentsCreated();
        d0Var.mFragmentLifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_STOP);
        return new Bundle();
    }

    private void f() {
        final int i6 = 1;
        getSavedStateRegistry().c(LIFECYCLE_TAG, new androidx.activity.c(i6, this));
        final int i10 = 0;
        addOnConfigurationChangedListener(new x0.a(this) { // from class: androidx.fragment.app.b0

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ d0 f2053b;

            {
                this.f2053b = this;
            }

            @Override // x0.a
            public final void accept(Object obj) {
                int i11 = i10;
                d0 d0Var = this.f2053b;
                switch (i11) {
                    case 0:
                        d0Var.mFragments.a();
                        break;
                    default:
                        d0Var.mFragments.a();
                        break;
                }
            }
        });
        addOnNewIntentListener(new x0.a(this) { // from class: androidx.fragment.app.b0

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ d0 f2053b;

            {
                this.f2053b = this;
            }

            @Override // x0.a
            public final void accept(Object obj) {
                int i11 = i6;
                d0 d0Var = this.f2053b;
                switch (i11) {
                    case 0:
                        d0Var.mFragments.a();
                        break;
                    default:
                        d0Var.mFragments.a();
                        break;
                }
            }
        });
        addOnContextAvailableListener(new androidx.activity.d(this, 1));
    }

    public static boolean g(x0 x0Var, Lifecycle.State state) {
        boolean zG = false;
        for (Fragment fragment : x0Var.f2251c.f()) {
            if (fragment != null) {
                if (fragment.getHost() != null) {
                    zG |= g(fragment.getChildFragmentManager(), state);
                }
                r1 r1Var = fragment.mViewLifecycleOwner;
                if (r1Var != null) {
                    r1Var.b();
                    if (r1Var.f2197j.getCurrentState().isAtLeast(Lifecycle.State.STARTED)) {
                        fragment.mViewLifecycleOwner.f2197j.setCurrentState(state);
                        zG = true;
                    }
                }
                if (fragment.mLifecycleRegistry.getCurrentState().isAtLeast(Lifecycle.State.STARTED)) {
                    fragment.mLifecycleRegistry.setCurrentState(state);
                    zG = true;
                }
            }
        }
        return zG;
    }

    public final View dispatchFragmentsOnCreateView(View view, String str, Context context, AttributeSet attributeSet) {
        return this.mFragments.f2111a.f2127j.f2254f.onCreateView(view, str, context, attributeSet);
    }

    @Override // android.app.Activity
    public void dump(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        super.dump(str, fileDescriptor, printWriter, strArr);
        if (shouldDumpInternalState(strArr)) {
            printWriter.print(str);
            printWriter.print("Local FragmentActivity ");
            printWriter.print(Integer.toHexString(System.identityHashCode(this)));
            printWriter.println(" State:");
            String str2 = str + BinderChecker.LINE_PREFIX;
            printWriter.print(str2);
            printWriter.print("mCreated=");
            printWriter.print(this.mCreated);
            printWriter.print(" mResumed=");
            printWriter.print(this.mResumed);
            printWriter.print(" mStopped=");
            printWriter.print(this.mStopped);
            if (getApplication() != null) {
                p1.a.a(this).b(str2, printWriter);
            }
            this.mFragments.f2111a.f2127j.v(str, fileDescriptor, printWriter, strArr);
        }
    }

    public x0 getSupportFragmentManager() {
        return this.mFragments.f2111a.f2127j;
    }

    @Deprecated
    public p1.a getSupportLoaderManager() {
        return p1.a.a(this);
    }

    public void markFragmentsCreated() {
        while (g(getSupportFragmentManager(), Lifecycle.State.CREATED)) {
        }
    }

    @Override // androidx.activity.i, android.app.Activity
    public void onActivityResult(int i6, int i10, Intent intent) {
        this.mFragments.a();
        super.onActivityResult(i6, i10, intent);
    }

    @Deprecated
    public void onAttachFragment(Fragment fragment) {
    }

    @Override // androidx.activity.i, n0.m, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.mFragmentLifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_CREATE);
        y0 y0Var = this.mFragments.f2111a.f2127j;
        y0Var.G = false;
        y0Var.H = false;
        y0Var.N.f2060l = false;
        y0Var.u(1);
    }

    @Override // android.app.Activity, android.view.LayoutInflater.Factory2
    public View onCreateView(View view, String str, Context context, AttributeSet attributeSet) {
        View viewDispatchFragmentsOnCreateView = dispatchFragmentsOnCreateView(view, str, context, attributeSet);
        return viewDispatchFragmentsOnCreateView == null ? super.onCreateView(view, str, context, attributeSet) : viewDispatchFragmentsOnCreateView;
    }

    @Override // android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        this.mFragments.f2111a.f2127j.l();
        this.mFragmentLifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_DESTROY);
    }

    @Override // androidx.activity.i, android.app.Activity, android.view.Window.Callback
    public boolean onMenuItemSelected(int i6, MenuItem menuItem) {
        if (super.onMenuItemSelected(i6, menuItem)) {
            return true;
        }
        if (i6 == 6) {
            return this.mFragments.f2111a.f2127j.j(menuItem);
        }
        return false;
    }

    @Override // android.app.Activity
    public void onPause() {
        super.onPause();
        this.mResumed = false;
        this.mFragments.f2111a.f2127j.u(5);
        this.mFragmentLifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_PAUSE);
    }

    @Override // android.app.Activity
    public void onPostResume() {
        super.onPostResume();
        onResumeFragments();
    }

    @Override // androidx.activity.i, android.app.Activity
    public void onRequestPermissionsResult(int i6, String[] strArr, int[] iArr) {
        this.mFragments.a();
        super.onRequestPermissionsResult(i6, strArr, iArr);
    }

    @Override // android.app.Activity
    public void onResume() {
        super.onResume();
        this.mResumed = true;
        this.mFragments.a();
        this.mFragments.f2111a.f2127j.y(true);
    }

    public void onResumeFragments() {
        this.mFragmentLifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_RESUME);
        y0 y0Var = this.mFragments.f2111a.f2127j;
        y0Var.G = false;
        y0Var.H = false;
        y0Var.N.f2060l = false;
        y0Var.u(7);
    }

    @Override // android.app.Activity
    public void onStart() {
        super.onStart();
        this.mStopped = false;
        if (!this.mCreated) {
            this.mCreated = true;
            y0 y0Var = this.mFragments.f2111a.f2127j;
            y0Var.G = false;
            y0Var.H = false;
            y0Var.N.f2060l = false;
            y0Var.u(4);
        }
        this.mFragments.a();
        this.mFragments.f2111a.f2127j.y(true);
        this.mFragmentLifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_START);
        y0 y0Var2 = this.mFragments.f2111a.f2127j;
        y0Var2.G = false;
        y0Var2.H = false;
        y0Var2.N.f2060l = false;
        y0Var2.u(5);
    }

    @Override // android.app.Activity
    public void onStateNotSaved() {
        this.mFragments.a();
    }

    @Override // android.app.Activity
    public void onStop() {
        super.onStop();
        this.mStopped = true;
        markFragmentsCreated();
        y0 y0Var = this.mFragments.f2111a.f2127j;
        y0Var.H = true;
        y0Var.N.f2060l = true;
        y0Var.u(4);
        this.mFragmentLifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_STOP);
    }

    public void setEnterSharedElementCallback(n0.s sVar) {
        Object obj = n0.g.f17990a;
        n0.b.c(this, null);
    }

    public void setExitSharedElementCallback(n0.s sVar) {
        Object obj = n0.g.f17990a;
        n0.b.d(this, null);
    }

    public void startActivityFromFragment(Fragment fragment, Intent intent, int i6) {
        startActivityFromFragment(fragment, intent, i6, (Bundle) null);
    }

    @Deprecated
    public void startIntentSenderFromFragment(Fragment fragment, IntentSender intentSender, int i6, Intent intent, int i10, int i11, int i12, Bundle bundle) throws IntentSender.SendIntentException {
        if (i6 != -1) {
            fragment.startIntentSenderForResult(intentSender, i6, intent, i10, i11, i12, bundle);
        } else {
            Object obj = n0.g.f17990a;
            n0.a.c(this, intentSender, i6, intent, i10, i11, i12, bundle);
        }
    }

    public void supportFinishAfterTransition() {
        Object obj = n0.g.f17990a;
        n0.b.a(this);
    }

    public void supportPostponeEnterTransition() {
        Object obj = n0.g.f17990a;
        n0.b.b(this);
    }

    public void supportStartPostponedEnterTransition() {
        Object obj = n0.g.f17990a;
        n0.b.e(this);
    }

    @Override // n0.e
    @Deprecated
    public final void validateRequestPermissionsRequestCode(int i6) {
    }

    public void startActivityFromFragment(Fragment fragment, Intent intent, int i6, Bundle bundle) {
        if (i6 != -1) {
            fragment.startActivityForResult(intent, i6, bundle);
        } else {
            Object obj = n0.g.f17990a;
            n0.a.b(this, intent, -1, bundle);
        }
    }

    @Override // android.app.Activity, android.view.LayoutInflater.Factory
    public View onCreateView(String str, Context context, AttributeSet attributeSet) {
        View viewDispatchFragmentsOnCreateView = dispatchFragmentsOnCreateView(null, str, context, attributeSet);
        return viewDispatchFragmentsOnCreateView == null ? super.onCreateView(str, context, attributeSet) : viewDispatchFragmentsOnCreateView;
    }

    public d0(int i6) {
        super(i6);
        this.mFragments = new h0(new c0(this));
        this.mFragmentLifecycleRegistry = new LifecycleRegistry(this);
        this.mStopped = true;
        f();
    }
}
