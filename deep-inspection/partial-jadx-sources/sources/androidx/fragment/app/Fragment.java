package androidx.fragment.app;

import android.R;
import android.animation.Animator;
import android.app.Activity;
import android.app.Application;
import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.IntentSender;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.PorterDuff;
import android.graphics.drawable.ColorDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.util.TypedValue;
import android.view.ContextMenu;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import androidx.lifecycle.HasDefaultViewModelProviderFactory;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleEventObserver;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleRegistry;
import androidx.lifecycle.LiveData;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.SavedStateHandleSupport;
import androidx.lifecycle.SavedStateViewModelFactory;
import androidx.lifecycle.ViewModelProvider;
import androidx.lifecycle.ViewModelStore;
import androidx.lifecycle.ViewModelStoreOwner;
import androidx.lifecycle.ViewTreeLifecycleOwner;
import androidx.lifecycle.ViewTreeViewModelStoreOwner;
import androidx.lifecycle.viewmodel.CreationExtras;
import androidx.lifecycle.viewmodel.MutableCreationExtras;
import com.honeyspace.common.performance.BinderChecker;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.UUID;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes.dex */
public abstract class Fragment implements ComponentCallbacks, View.OnCreateContextMenuListener, LifecycleOwner, ViewModelStoreOwner, HasDefaultViewModelProviderFactory, h3.f, androidx.activity.result.c {
    static final int ACTIVITY_CREATED = 4;
    static final int ATTACHED = 0;
    static final int AWAITING_ENTER_EFFECTS = 6;
    static final int AWAITING_EXIT_EFFECTS = 3;
    static final int CREATED = 1;
    static final int INITIALIZING = -1;
    static final int RESUMED = 7;
    static final int STARTED = 5;
    static final Object USE_DEFAULT_TRANSITION = new Object();
    static final int VIEW_CREATED = 2;
    boolean mAdded;
    x mAnimationInfo;
    Bundle mArguments;
    int mBackStackNesting;
    boolean mBeingSaved;
    private boolean mCalled;
    x0 mChildFragmentManager;
    ViewGroup mContainer;
    int mContainerId;
    private int mContentLayoutId;
    ViewModelProvider.Factory mDefaultFactory;
    boolean mDeferStart;
    boolean mDetached;
    int mFragmentId;
    x0 mFragmentManager;
    boolean mFromLayout;
    boolean mHasMenu;
    boolean mHidden;
    boolean mHiddenChanged;
    i0 mHost;
    boolean mInLayout;
    boolean mIsCreated;
    private Boolean mIsPrimaryNavigationFragment;
    LayoutInflater mLayoutInflater;
    LifecycleRegistry mLifecycleRegistry;
    Lifecycle.State mMaxState;
    boolean mMenuVisible;
    private final AtomicInteger mNextLocalRequestCode;
    private final ArrayList<z> mOnPreAttachedListeners;
    Fragment mParentFragment;
    boolean mPerformedCreateView;
    Runnable mPostponedDurationRunnable;
    public String mPreviousWho;
    boolean mRemoving;
    boolean mRestored;
    boolean mRetainInstance;
    boolean mRetainInstanceChangedWhileDetached;
    Bundle mSavedFragmentState;
    private final z mSavedStateAttachListener;
    h3.e mSavedStateRegistryController;
    Boolean mSavedUserVisibleHint;
    Bundle mSavedViewRegistryState;
    SparseArray<Parcelable> mSavedViewState;
    int mState;
    String mTag;
    Fragment mTarget;
    int mTargetRequestCode;
    String mTargetWho;
    boolean mUserVisibleHint;
    View mView;
    r1 mViewLifecycleOwner;
    MutableLiveData<LifecycleOwner> mViewLifecycleOwnerLiveData;
    String mWho;

    public Fragment() {
        this.mState = -1;
        this.mWho = UUID.randomUUID().toString();
        this.mTargetWho = null;
        this.mIsPrimaryNavigationFragment = null;
        this.mChildFragmentManager = new y0();
        this.mMenuVisible = true;
        this.mUserVisibleHint = true;
        this.mPostponedDurationRunnable = new r(this, 0);
        this.mMaxState = Lifecycle.State.RESUMED;
        this.mViewLifecycleOwnerLiveData = new MutableLiveData<>();
        this.mNextLocalRequestCode = new AtomicInteger();
        this.mOnPreAttachedListeners = new ArrayList<>();
        this.mSavedStateAttachListener = new s(this);
        i();
    }

    @Deprecated
    public static Fragment instantiate(Context context, String str) {
        return instantiate(context, str, null);
    }

    public void callStartTransitionListener(boolean z2) {
        ViewGroup viewGroup;
        x0 x0Var;
        x xVar = this.mAnimationInfo;
        if (xVar != null) {
            xVar.f2248s = false;
        }
        if (this.mView == null || (viewGroup = this.mContainer) == null || (x0Var = this.mFragmentManager) == null) {
            return;
        }
        v1 v1VarG = v1.g(viewGroup, x0Var);
        v1VarG.h();
        if (z2) {
            this.mHost.f2126i.post(new i(1, this, v1VarG));
        } else {
            v1VarG.c();
        }
    }

    public g0 createFragmentContainer() {
        return new t(this);
    }

    public void dump(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        printWriter.print(str);
        printWriter.print("mFragmentId=#");
        printWriter.print(Integer.toHexString(this.mFragmentId));
        printWriter.print(" mContainerId=#");
        printWriter.print(Integer.toHexString(this.mContainerId));
        printWriter.print(" mTag=");
        printWriter.println(this.mTag);
        printWriter.print(str);
        printWriter.print("mState=");
        printWriter.print(this.mState);
        printWriter.print(" mWho=");
        printWriter.print(this.mWho);
        printWriter.print(" mBackStackNesting=");
        printWriter.println(this.mBackStackNesting);
        printWriter.print(str);
        printWriter.print("mAdded=");
        printWriter.print(this.mAdded);
        printWriter.print(" mRemoving=");
        printWriter.print(this.mRemoving);
        printWriter.print(" mFromLayout=");
        printWriter.print(this.mFromLayout);
        printWriter.print(" mInLayout=");
        printWriter.println(this.mInLayout);
        printWriter.print(str);
        printWriter.print("mHidden=");
        printWriter.print(this.mHidden);
        printWriter.print(" mDetached=");
        printWriter.print(this.mDetached);
        printWriter.print(" mMenuVisible=");
        printWriter.print(this.mMenuVisible);
        printWriter.print(" mHasMenu=");
        printWriter.println(this.mHasMenu);
        printWriter.print(str);
        printWriter.print("mRetainInstance=");
        printWriter.print(this.mRetainInstance);
        printWriter.print(" mUserVisibleHint=");
        printWriter.println(this.mUserVisibleHint);
        if (this.mFragmentManager != null) {
            printWriter.print(str);
            printWriter.print("mFragmentManager=");
            printWriter.println(this.mFragmentManager);
        }
        if (this.mHost != null) {
            printWriter.print(str);
            printWriter.print("mHost=");
            printWriter.println(this.mHost);
        }
        if (this.mParentFragment != null) {
            printWriter.print(str);
            printWriter.print("mParentFragment=");
            printWriter.println(this.mParentFragment);
        }
        if (this.mArguments != null) {
            printWriter.print(str);
            printWriter.print("mArguments=");
            printWriter.println(this.mArguments);
        }
        if (this.mSavedFragmentState != null) {
            printWriter.print(str);
            printWriter.print("mSavedFragmentState=");
            printWriter.println(this.mSavedFragmentState);
        }
        if (this.mSavedViewState != null) {
            printWriter.print(str);
            printWriter.print("mSavedViewState=");
            printWriter.println(this.mSavedViewState);
        }
        if (this.mSavedViewRegistryState != null) {
            printWriter.print(str);
            printWriter.print("mSavedViewRegistryState=");
            printWriter.println(this.mSavedViewRegistryState);
        }
        Fragment fragmentH = h(false);
        if (fragmentH != null) {
            printWriter.print(str);
            printWriter.print("mTarget=");
            printWriter.print(fragmentH);
            printWriter.print(" mTargetRequestCode=");
            printWriter.println(this.mTargetRequestCode);
        }
        printWriter.print(str);
        printWriter.print("mPopDirection=");
        printWriter.println(getPopDirection());
        if (getEnterAnim() != 0) {
            printWriter.print(str);
            printWriter.print("getEnterAnim=");
            printWriter.println(getEnterAnim());
        }
        if (getExitAnim() != 0) {
            printWriter.print(str);
            printWriter.print("getExitAnim=");
            printWriter.println(getExitAnim());
        }
        if (getPopEnterAnim() != 0) {
            printWriter.print(str);
            printWriter.print("getPopEnterAnim=");
            printWriter.println(getPopEnterAnim());
        }
        if (getPopExitAnim() != 0) {
            printWriter.print(str);
            printWriter.print("getPopExitAnim=");
            printWriter.println(getPopExitAnim());
        }
        if (this.mContainer != null) {
            printWriter.print(str);
            printWriter.print("mContainer=");
            printWriter.println(this.mContainer);
        }
        if (this.mView != null) {
            printWriter.print(str);
            printWriter.print("mView=");
            printWriter.println(this.mView);
        }
        if (getAnimatingAway() != null) {
            printWriter.print(str);
            printWriter.print("mAnimatingAway=");
            printWriter.println(getAnimatingAway());
        }
        if (getContext() != null) {
            p1.a.a(this).b(str, printWriter);
        }
        printWriter.print(str);
        printWriter.println("Child " + this.mChildFragmentManager + PairAppsItem.DELIMITER_USER_ID);
        this.mChildFragmentManager.v(com.honeyspace.ui.common.parser.a.j(str, BinderChecker.LINE_PREFIX), fileDescriptor, printWriter, strArr);
    }

    public final boolean equals(Object obj) {
        return super.equals(obj);
    }

    public final x f() {
        if (this.mAnimationInfo == null) {
            this.mAnimationInfo = new x();
        }
        return this.mAnimationInfo;
    }

    public Fragment findFragmentByWho(String str) {
        return str.equals(this.mWho) ? this : this.mChildFragmentManager.f2251c.c(str);
    }

    public final int g() {
        Lifecycle.State state = this.mMaxState;
        return (state == Lifecycle.State.INITIALIZED || this.mParentFragment == null) ? state.ordinal() : Math.min(state.ordinal(), this.mParentFragment.g());
    }

    public String generateActivityResultKey() {
        return "fragment_" + this.mWho + "_rq#" + this.mNextLocalRequestCode.getAndIncrement();
    }

    public final d0 getActivity() {
        i0 i0Var = this.mHost;
        if (i0Var == null) {
            return null;
        }
        return (d0) i0Var.f2124e;
    }

    public boolean getAllowEnterTransitionOverlap() {
        Boolean bool;
        x xVar = this.mAnimationInfo;
        if (xVar == null || (bool = xVar.f2245p) == null) {
            return true;
        }
        return bool.booleanValue();
    }

    public boolean getAllowReturnTransitionOverlap() {
        Boolean bool;
        x xVar = this.mAnimationInfo;
        if (xVar == null || (bool = xVar.f2244o) == null) {
            return true;
        }
        return bool.booleanValue();
    }

    public View getAnimatingAway() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return null;
        }
        xVar.getClass();
        return null;
    }

    public final Bundle getArguments() {
        return this.mArguments;
    }

    public final x0 getChildFragmentManager() {
        if (this.mHost != null) {
            return this.mChildFragmentManager;
        }
        throw new IllegalStateException(android.support.v4.media.e.o("Fragment ", this, " has not been attached yet."));
    }

    public Context getContext() {
        i0 i0Var = this.mHost;
        if (i0Var == null) {
            return null;
        }
        return i0Var.f2125h;
    }

    @Override // androidx.lifecycle.HasDefaultViewModelProviderFactory
    public CreationExtras getDefaultViewModelCreationExtras() {
        Application application;
        Context applicationContext = requireContext().getApplicationContext();
        while (true) {
            if (!(applicationContext instanceof ContextWrapper)) {
                application = null;
                break;
            }
            if (applicationContext instanceof Application) {
                application = (Application) applicationContext;
                break;
            }
            applicationContext = ((ContextWrapper) applicationContext).getBaseContext();
        }
        if (application == null && x0.I(3)) {
            Log.d("FragmentManager", "Could not find Application instance from Context " + requireContext().getApplicationContext() + ", you will not be able to use AndroidViewModel with the default ViewModelProvider.Factory");
        }
        MutableCreationExtras mutableCreationExtras = new MutableCreationExtras();
        if (application != null) {
            mutableCreationExtras.set(ViewModelProvider.AndroidViewModelFactory.APPLICATION_KEY, application);
        }
        mutableCreationExtras.set(SavedStateHandleSupport.SAVED_STATE_REGISTRY_OWNER_KEY, this);
        mutableCreationExtras.set(SavedStateHandleSupport.VIEW_MODEL_STORE_OWNER_KEY, this);
        if (getArguments() != null) {
            mutableCreationExtras.set(SavedStateHandleSupport.DEFAULT_ARGS_KEY, getArguments());
        }
        return mutableCreationExtras;
    }

    @Override // androidx.lifecycle.HasDefaultViewModelProviderFactory
    public ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        Application application;
        if (this.mFragmentManager == null) {
            throw new IllegalStateException("Can't access ViewModels from detached fragment");
        }
        if (this.mDefaultFactory == null) {
            Context applicationContext = requireContext().getApplicationContext();
            while (true) {
                if (!(applicationContext instanceof ContextWrapper)) {
                    application = null;
                    break;
                }
                if (applicationContext instanceof Application) {
                    application = (Application) applicationContext;
                    break;
                }
                applicationContext = ((ContextWrapper) applicationContext).getBaseContext();
            }
            if (application == null && x0.I(3)) {
                Log.d("FragmentManager", "Could not find Application instance from Context " + requireContext().getApplicationContext() + ", you will need CreationExtras to use AndroidViewModel with the default ViewModelProvider.Factory");
            }
            this.mDefaultFactory = new SavedStateViewModelFactory(application, this, getArguments());
        }
        return this.mDefaultFactory;
    }

    public int getEnterAnim() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return 0;
        }
        return xVar.f2231b;
    }

    public Object getEnterTransition() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return null;
        }
        return xVar.f2238i;
    }

    public n0.s getEnterTransitionCallback() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return null;
        }
        xVar.getClass();
        return null;
    }

    public int getExitAnim() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return 0;
        }
        return xVar.f2232c;
    }

    public Object getExitTransition() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return null;
        }
        return xVar.f2240k;
    }

    public n0.s getExitTransitionCallback() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return null;
        }
        xVar.getClass();
        return null;
    }

    public View getFocusedView() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return null;
        }
        return xVar.f2247r;
    }

    @Deprecated
    public final x0 getFragmentManager() {
        return this.mFragmentManager;
    }

    public final Object getHost() {
        i0 i0Var = this.mHost;
        if (i0Var == null) {
            return null;
        }
        return ((c0) i0Var).f2063k;
    }

    public final int getId() {
        return this.mFragmentId;
    }

    public final LayoutInflater getLayoutInflater() {
        LayoutInflater layoutInflater = this.mLayoutInflater;
        return layoutInflater == null ? performGetLayoutInflater(null) : layoutInflater;
    }

    @Override // androidx.lifecycle.LifecycleOwner
    public Lifecycle getLifecycle() {
        return this.mLifecycleRegistry;
    }

    @Deprecated
    public p1.a getLoaderManager() {
        return p1.a.a(this);
    }

    public int getNextTransition() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return 0;
        }
        return xVar.f2235f;
    }

    public final Fragment getParentFragment() {
        return this.mParentFragment;
    }

    public final x0 getParentFragmentManager() {
        x0 x0Var = this.mFragmentManager;
        if (x0Var != null) {
            return x0Var;
        }
        throw new IllegalStateException(android.support.v4.media.e.o("Fragment ", this, " not associated with a fragment manager."));
    }

    public boolean getPopDirection() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return false;
        }
        return xVar.f2230a;
    }

    public int getPopEnterAnim() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return 0;
        }
        return xVar.f2233d;
    }

    public int getPopExitAnim() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return 0;
        }
        return xVar.f2234e;
    }

    public float getPostOnViewCreatedAlpha() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return 1.0f;
        }
        return xVar.f2246q;
    }

    public Object getReenterTransition() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return null;
        }
        Object obj = xVar.f2241l;
        return obj == USE_DEFAULT_TRANSITION ? getExitTransition() : obj;
    }

    public final Resources getResources() {
        return requireContext().getResources();
    }

    @Deprecated
    public final boolean getRetainInstance() {
        n1.b bVar = n1.c.f18010a;
        n1.e eVar = new n1.e(this, 0);
        n1.c.c(eVar);
        n1.b bVarA = n1.c.a(this);
        if (bVarA.f18008a.contains(n1.a.DETECT_RETAIN_INSTANCE_USAGE) && n1.c.e(bVarA, getClass(), n1.e.class)) {
            n1.c.b(bVarA, eVar);
        }
        return this.mRetainInstance;
    }

    public Object getReturnTransition() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return null;
        }
        Object obj = xVar.f2239j;
        return obj == USE_DEFAULT_TRANSITION ? getEnterTransition() : obj;
    }

    @Override // h3.f
    public final h3.d getSavedStateRegistry() {
        return this.mSavedStateRegistryController.f12649b;
    }

    public Object getSharedElementEnterTransition() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return null;
        }
        return xVar.f2242m;
    }

    public Object getSharedElementReturnTransition() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return null;
        }
        Object obj = xVar.f2243n;
        return obj == USE_DEFAULT_TRANSITION ? getSharedElementEnterTransition() : obj;
    }

    public ArrayList<String> getSharedElementSourceNames() {
        ArrayList<String> arrayList;
        x xVar = this.mAnimationInfo;
        return (xVar == null || (arrayList = xVar.f2236g) == null) ? new ArrayList<>() : arrayList;
    }

    public ArrayList<String> getSharedElementTargetNames() {
        ArrayList<String> arrayList;
        x xVar = this.mAnimationInfo;
        return (xVar == null || (arrayList = xVar.f2237h) == null) ? new ArrayList<>() : arrayList;
    }

    public final String getString(int i6) {
        return getResources().getString(i6);
    }

    public final String getTag() {
        return this.mTag;
    }

    @Deprecated
    public final Fragment getTargetFragment() {
        return h(true);
    }

    @Deprecated
    public final int getTargetRequestCode() {
        n1.b bVar = n1.c.f18010a;
        n1.f fVar = new n1.f(this, 0);
        n1.c.c(fVar);
        n1.b bVarA = n1.c.a(this);
        if (bVarA.f18008a.contains(n1.a.DETECT_TARGET_FRAGMENT_USAGE) && n1.c.e(bVarA, getClass(), n1.f.class)) {
            n1.c.b(bVarA, fVar);
        }
        return this.mTargetRequestCode;
    }

    public final CharSequence getText(int i6) {
        return getResources().getText(i6);
    }

    @Deprecated
    public boolean getUserVisibleHint() {
        return this.mUserVisibleHint;
    }

    public View getView() {
        return this.mView;
    }

    public LifecycleOwner getViewLifecycleOwner() {
        r1 r1Var = this.mViewLifecycleOwner;
        if (r1Var != null) {
            return r1Var;
        }
        throw new IllegalStateException("Can't access the Fragment View's LifecycleOwner when getView() is null i.e., before onCreateView() or after onDestroyView()");
    }

    public LiveData<LifecycleOwner> getViewLifecycleOwnerLiveData() {
        return this.mViewLifecycleOwnerLiveData;
    }

    @Override // androidx.lifecycle.ViewModelStoreOwner
    public ViewModelStore getViewModelStore() {
        if (this.mFragmentManager == null) {
            throw new IllegalStateException("Can't access ViewModels from detached fragment");
        }
        if (g() == Lifecycle.State.INITIALIZED.ordinal()) {
            throw new IllegalStateException("Calling getViewModelStore() before a Fragment reaches onCreate() when using setMaxLifecycle(INITIALIZED) is not supported");
        }
        HashMap map = this.mFragmentManager.N.f2057i;
        ViewModelStore viewModelStore = (ViewModelStore) map.get(this.mWho);
        if (viewModelStore != null) {
            return viewModelStore;
        }
        ViewModelStore viewModelStore2 = new ViewModelStore();
        map.put(this.mWho, viewModelStore2);
        return viewModelStore2;
    }

    public final Fragment h(boolean z2) {
        String str;
        if (z2) {
            n1.b bVar = n1.c.f18010a;
            n1.f fVar = new n1.f(this, 1);
            n1.c.c(fVar);
            n1.b bVarA = n1.c.a(this);
            if (bVarA.f18008a.contains(n1.a.DETECT_TARGET_FRAGMENT_USAGE) && n1.c.e(bVarA, getClass(), n1.f.class)) {
                n1.c.b(bVarA, fVar);
            }
        }
        Fragment fragment = this.mTarget;
        if (fragment != null) {
            return fragment;
        }
        x0 x0Var = this.mFragmentManager;
        if (x0Var == null || (str = this.mTargetWho) == null) {
            return null;
        }
        return x0Var.B(str);
    }

    public final boolean hasOptionsMenu() {
        return this.mHasMenu;
    }

    public final int hashCode() {
        return super.hashCode();
    }

    public final void i() {
        this.mLifecycleRegistry = new LifecycleRegistry(this);
        this.mSavedStateRegistryController = new h3.e(this);
        this.mDefaultFactory = null;
        if (this.mOnPreAttachedListeners.contains(this.mSavedStateAttachListener)) {
            return;
        }
        z zVar = this.mSavedStateAttachListener;
        if (this.mState >= 0) {
            zVar.a();
        } else {
            this.mOnPreAttachedListeners.add(zVar);
        }
    }

    public void initState() {
        i();
        this.mPreviousWho = this.mWho;
        this.mWho = UUID.randomUUID().toString();
        this.mAdded = false;
        this.mRemoving = false;
        this.mFromLayout = false;
        this.mInLayout = false;
        this.mRestored = false;
        this.mBackStackNesting = 0;
        this.mFragmentManager = null;
        this.mChildFragmentManager = new y0();
        this.mHost = null;
        this.mFragmentId = 0;
        this.mContainerId = 0;
        this.mTag = null;
        this.mHidden = false;
        this.mDetached = false;
    }

    public final boolean isAdded() {
        return this.mHost != null && this.mAdded;
    }

    public final boolean isDetached() {
        return this.mDetached;
    }

    public final boolean isHidden() {
        if (!this.mHidden) {
            x0 x0Var = this.mFragmentManager;
            if (x0Var == null) {
                return false;
            }
            Fragment fragment = this.mParentFragment;
            x0Var.getClass();
            if (!(fragment == null ? false : fragment.isHidden())) {
                return false;
            }
        }
        return true;
    }

    public final boolean isInBackStack() {
        return this.mBackStackNesting > 0;
    }

    public final boolean isInLayout() {
        return this.mInLayout;
    }

    public final boolean isMenuVisible() {
        if (this.mMenuVisible) {
            if (this.mFragmentManager == null) {
                return true;
            }
            Fragment fragment = this.mParentFragment;
            if (fragment == null ? true : fragment.isMenuVisible()) {
                return true;
            }
        }
        return false;
    }

    public boolean isPostponed() {
        x xVar = this.mAnimationInfo;
        if (xVar == null) {
            return false;
        }
        return xVar.f2248s;
    }

    public final boolean isRemoving() {
        return this.mRemoving;
    }

    public final boolean isResumed() {
        return this.mState >= 7;
    }

    public final boolean isStateSaved() {
        x0 x0Var = this.mFragmentManager;
        if (x0Var == null) {
            return false;
        }
        return x0Var.G || x0Var.H;
    }

    public final boolean isVisible() {
        View view;
        return (!isAdded() || isHidden() || (view = this.mView) == null || view.getWindowToken() == null || this.mView.getVisibility() != 0) ? false : true;
    }

    public final androidx.activity.result.e j(c.a aVar, n.a aVar2, androidx.activity.result.b bVar) {
        if (this.mState > 1) {
            throw new IllegalStateException(android.support.v4.media.e.o("Fragment ", this, " is attempting to registerForActivityResult after being created. Fragments must call registerForActivityResult() before they are created (i.e. initialization, onAttach(), or onCreate())."));
        }
        AtomicReference atomicReference = new AtomicReference();
        w wVar = new w(this, aVar2, atomicReference, aVar, bVar);
        if (this.mState >= 0) {
            wVar.a();
        } else {
            this.mOnPreAttachedListeners.add(wVar);
        }
        return new androidx.activity.result.e(this, atomicReference, aVar, 2);
    }

    public void noteStateNotSaved() {
        this.mChildFragmentManager.N();
    }

    @Deprecated
    public void onActivityCreated(Bundle bundle) {
        this.mCalled = true;
    }

    @Deprecated
    public void onActivityResult(int i6, int i10, Intent intent) {
        if (x0.I(2)) {
            Log.v("FragmentManager", "Fragment " + this + " received the following in onActivityResult(): requestCode: " + i6 + " resultCode: " + i10 + " data: " + intent);
        }
    }

    public void onAttach(Context context) {
        this.mCalled = true;
        i0 i0Var = this.mHost;
        Activity activity = i0Var == null ? null : i0Var.f2124e;
        if (activity != null) {
            this.mCalled = false;
            onAttach(activity);
        }
    }

    @Deprecated
    public void onAttachFragment(Fragment fragment) {
    }

    @Override // android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        this.mCalled = true;
    }

    public boolean onContextItemSelected(MenuItem menuItem) {
        return false;
    }

    public void onCreate(Bundle bundle) {
        this.mCalled = true;
        restoreChildFragmentState(bundle);
        x0 x0Var = this.mChildFragmentManager;
        if (x0Var.f2269u >= 1) {
            return;
        }
        x0Var.G = false;
        x0Var.H = false;
        x0Var.N.f2060l = false;
        x0Var.u(1);
    }

    public Animation onCreateAnimation(int i6, boolean z2, int i10) {
        View view = getView();
        if (view == null) {
            return null;
        }
        Resources.Theme theme = view.getContext().getTheme();
        TypedValue typedValue = new TypedValue();
        theme.resolveAttribute(R.attr.colorBackground, typedValue, true);
        int i11 = typedValue.data;
        if (i10 == com.sec.android.app.launcher.R.anim.sesl_fragment_open_exit) {
            view.setTranslationZ(0.0f);
            view.setForeground(new ColorDrawable(getResources().getColor(com.sec.android.app.launcher.R.color.sesl_fragment_fgcolor)));
        } else if (i10 == com.sec.android.app.launcher.R.anim.sesl_fragment_open_enter) {
            view.setTranslationZ(1.0f);
            view.setBackgroundColor(getResources().getColor(R.color.transparent));
            view.setBackgroundTintMode(PorterDuff.Mode.SRC);
            view.setBackgroundTintList(ColorStateList.valueOf(i11));
        } else if (i10 == com.sec.android.app.launcher.R.anim.sesl_fragment_close_enter) {
            view.setForeground(new ColorDrawable(getResources().getColor(R.color.transparent)));
            view.setBackgroundColor(getResources().getColor(R.color.transparent));
            view.setBackgroundTintMode(PorterDuff.Mode.SRC);
            view.setBackgroundTintList(ColorStateList.valueOf(getResources().getColor(com.sec.android.app.launcher.R.color.sesl_fragment_bgcolor)));
            if (getActivity() != null) {
                getActivity().getWindow().getDecorView().setBackgroundColor(i11);
            }
        }
        return null;
    }

    public Animator onCreateAnimator(int i6, boolean z2, int i10) {
        return null;
    }

    @Override // android.view.View.OnCreateContextMenuListener
    public void onCreateContextMenu(ContextMenu contextMenu, View view, ContextMenu.ContextMenuInfo contextMenuInfo) {
        requireActivity().onCreateContextMenu(contextMenu, view, contextMenuInfo);
    }

    @Deprecated
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
    }

    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        int i6 = this.mContentLayoutId;
        if (i6 != 0) {
            return layoutInflater.inflate(i6, viewGroup, false);
        }
        return null;
    }

    public void onDestroy() {
        this.mCalled = true;
    }

    @Deprecated
    public void onDestroyOptionsMenu() {
    }

    public void onDestroyView() {
        this.mCalled = true;
    }

    public void onDetach() {
        this.mCalled = true;
    }

    public LayoutInflater onGetLayoutInflater(Bundle bundle) {
        return getLayoutInflater(bundle);
    }

    public void onHiddenChanged(boolean z2) {
    }

    public void onInflate(Context context, AttributeSet attributeSet, Bundle bundle) {
        this.mCalled = true;
        i0 i0Var = this.mHost;
        Activity activity = i0Var == null ? null : i0Var.f2124e;
        if (activity != null) {
            this.mCalled = false;
            onInflate(activity, attributeSet, bundle);
        }
    }

    @Override // android.content.ComponentCallbacks
    public void onLowMemory() {
        this.mCalled = true;
    }

    public void onMultiWindowModeChanged(boolean z2) {
    }

    @Deprecated
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        return false;
    }

    @Deprecated
    public void onOptionsMenuClosed(Menu menu) {
    }

    public void onPause() {
        this.mCalled = true;
    }

    public void onPictureInPictureModeChanged(boolean z2) {
    }

    @Deprecated
    public void onPrepareOptionsMenu(Menu menu) {
    }

    public void onPrimaryNavigationFragmentChanged(boolean z2) {
    }

    @Deprecated
    public void onRequestPermissionsResult(int i6, String[] strArr, int[] iArr) {
    }

    public void onResume() {
        this.mCalled = true;
    }

    public void onSaveInstanceState(Bundle bundle) {
    }

    public void onStart() {
        this.mCalled = true;
    }

    public void onStop() {
        this.mCalled = true;
    }

    public void onViewCreated(View view, Bundle bundle) {
    }

    public void onViewStateRestored(Bundle bundle) {
        this.mCalled = true;
    }

    public void performActivityCreated(Bundle bundle) {
        this.mChildFragmentManager.N();
        this.mState = 3;
        this.mCalled = false;
        onActivityCreated(bundle);
        if (!this.mCalled) {
            throw new w1(android.support.v4.media.e.o("Fragment ", this, " did not call through to super.onActivityCreated()"));
        }
        if (x0.I(3)) {
            Log.d("FragmentManager", "moveto RESTORE_VIEW_STATE: " + this);
        }
        if (this.mView != null) {
            restoreViewState(this.mSavedFragmentState);
        }
        this.mSavedFragmentState = null;
        x0 x0Var = this.mChildFragmentManager;
        x0Var.G = false;
        x0Var.H = false;
        x0Var.N.f2060l = false;
        x0Var.u(4);
    }

    public void performAttach() {
        Iterator<z> it = this.mOnPreAttachedListeners.iterator();
        while (it.hasNext()) {
            it.next().a();
        }
        this.mOnPreAttachedListeners.clear();
        this.mChildFragmentManager.b(this.mHost, createFragmentContainer(), this);
        this.mState = 0;
        this.mCalled = false;
        onAttach(this.mHost.f2125h);
        if (!this.mCalled) {
            throw new w1(android.support.v4.media.e.o("Fragment ", this, " did not call through to super.onAttach()"));
        }
        Iterator it2 = this.mFragmentManager.f2263o.iterator();
        while (it2.hasNext()) {
            ((c1) it2.next()).a(this);
        }
        x0 x0Var = this.mChildFragmentManager;
        x0Var.G = false;
        x0Var.H = false;
        x0Var.N.f2060l = false;
        x0Var.u(0);
    }

    public void performConfigurationChanged(Configuration configuration) {
        onConfigurationChanged(configuration);
    }

    public boolean performContextItemSelected(MenuItem menuItem) {
        if (this.mHidden) {
            return false;
        }
        if (onContextItemSelected(menuItem)) {
            return true;
        }
        return this.mChildFragmentManager.j(menuItem);
    }

    public void performCreate(Bundle bundle) {
        this.mChildFragmentManager.N();
        this.mState = 1;
        this.mCalled = false;
        this.mLifecycleRegistry.addObserver(new LifecycleEventObserver() { // from class: androidx.fragment.app.Fragment.6
            @Override // androidx.lifecycle.LifecycleEventObserver
            public final void onStateChanged(LifecycleOwner lifecycleOwner, Lifecycle.Event event) {
                View view;
                if (event != Lifecycle.Event.ON_STOP || (view = Fragment.this.mView) == null) {
                    return;
                }
                view.cancelPendingInputEvents();
            }
        });
        this.mSavedStateRegistryController.b(bundle);
        onCreate(bundle);
        this.mIsCreated = true;
        if (!this.mCalled) {
            throw new w1(android.support.v4.media.e.o("Fragment ", this, " did not call through to super.onCreate()"));
        }
        this.mLifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_CREATE);
    }

    public boolean performCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        boolean z2 = false;
        if (this.mHidden) {
            return false;
        }
        if (this.mHasMenu && this.mMenuVisible) {
            onCreateOptionsMenu(menu, menuInflater);
            z2 = true;
        }
        return z2 | this.mChildFragmentManager.k(menu, menuInflater);
    }

    public void performCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.mChildFragmentManager.N();
        this.mPerformedCreateView = true;
        this.mViewLifecycleOwner = new r1(this, getViewModelStore());
        View viewOnCreateView = onCreateView(layoutInflater, viewGroup, bundle);
        this.mView = viewOnCreateView;
        if (viewOnCreateView == null) {
            if (this.mViewLifecycleOwner.f2197j != null) {
                throw new IllegalStateException("Called getViewLifecycleOwner() but onCreateView() returned null");
            }
            this.mViewLifecycleOwner = null;
            return;
        }
        this.mViewLifecycleOwner.b();
        ViewTreeLifecycleOwner.set(this.mView, this.mViewLifecycleOwner);
        ViewTreeViewModelStoreOwner.set(this.mView, this.mViewLifecycleOwner);
        View view = this.mView;
        r1 r1Var = this.mViewLifecycleOwner;
        gi.k.m(view, "<this>");
        view.setTag(com.sec.android.app.launcher.R.id.view_tree_saved_state_registry_owner, r1Var);
        this.mViewLifecycleOwnerLiveData.setValue(this.mViewLifecycleOwner);
    }

    public void performDestroy() {
        this.mChildFragmentManager.l();
        this.mLifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_DESTROY);
        this.mState = 0;
        this.mCalled = false;
        this.mIsCreated = false;
        onDestroy();
        if (!this.mCalled) {
            throw new w1(android.support.v4.media.e.o("Fragment ", this, " did not call through to super.onDestroy()"));
        }
    }

    public void performDestroyView() {
        this.mChildFragmentManager.u(1);
        if (this.mView != null) {
            r1 r1Var = this.mViewLifecycleOwner;
            r1Var.b();
            if (r1Var.f2197j.getCurrentState().isAtLeast(Lifecycle.State.CREATED)) {
                this.mViewLifecycleOwner.a(Lifecycle.Event.ON_DESTROY);
            }
        }
        this.mState = 1;
        this.mCalled = false;
        onDestroyView();
        if (!this.mCalled) {
            throw new w1(android.support.v4.media.e.o("Fragment ", this, " did not call through to super.onDestroyView()"));
        }
        androidx.collection.l lVar = p1.a.a(this).f19578b.f19576e;
        if (lVar.f1438i <= 0) {
            this.mPerformedCreateView = false;
        } else {
            android.support.v4.media.e.w(lVar.f1437h[0]);
            throw null;
        }
    }

    public void performDetach() {
        this.mState = -1;
        this.mCalled = false;
        onDetach();
        this.mLayoutInflater = null;
        if (!this.mCalled) {
            throw new w1(android.support.v4.media.e.o("Fragment ", this, " did not call through to super.onDetach()"));
        }
        x0 x0Var = this.mChildFragmentManager;
        if (x0Var.I) {
            return;
        }
        x0Var.l();
        this.mChildFragmentManager = new y0();
    }

    public LayoutInflater performGetLayoutInflater(Bundle bundle) {
        LayoutInflater layoutInflaterOnGetLayoutInflater = onGetLayoutInflater(bundle);
        this.mLayoutInflater = layoutInflaterOnGetLayoutInflater;
        return layoutInflaterOnGetLayoutInflater;
    }

    public void performLowMemory() {
        onLowMemory();
    }

    public void performMultiWindowModeChanged(boolean z2) {
        onMultiWindowModeChanged(z2);
    }

    public boolean performOptionsItemSelected(MenuItem menuItem) {
        if (this.mHidden) {
            return false;
        }
        if (this.mHasMenu && this.mMenuVisible && onOptionsItemSelected(menuItem)) {
            return true;
        }
        return this.mChildFragmentManager.p(menuItem);
    }

    public void performOptionsMenuClosed(Menu menu) {
        if (this.mHidden) {
            return;
        }
        if (this.mHasMenu && this.mMenuVisible) {
            onOptionsMenuClosed(menu);
        }
        this.mChildFragmentManager.q(menu);
    }

    public void performPause() {
        this.mChildFragmentManager.u(5);
        if (this.mView != null) {
            this.mViewLifecycleOwner.a(Lifecycle.Event.ON_PAUSE);
        }
        this.mLifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_PAUSE);
        this.mState = 6;
        this.mCalled = false;
        onPause();
        if (!this.mCalled) {
            throw new w1(android.support.v4.media.e.o("Fragment ", this, " did not call through to super.onPause()"));
        }
    }

    public void performPictureInPictureModeChanged(boolean z2) {
        onPictureInPictureModeChanged(z2);
    }

    public boolean performPrepareOptionsMenu(Menu menu) {
        boolean z2 = false;
        if (this.mHidden) {
            return false;
        }
        if (this.mHasMenu && this.mMenuVisible) {
            onPrepareOptionsMenu(menu);
            z2 = true;
        }
        return z2 | this.mChildFragmentManager.t(menu);
    }

    public void performPrimaryNavigationFragmentChanged() {
        this.mFragmentManager.getClass();
        boolean zL = x0.L(this);
        Boolean bool = this.mIsPrimaryNavigationFragment;
        if (bool == null || bool.booleanValue() != zL) {
            this.mIsPrimaryNavigationFragment = Boolean.valueOf(zL);
            onPrimaryNavigationFragmentChanged(zL);
            x0 x0Var = this.mChildFragmentManager;
            x0Var.e0();
            x0Var.r(x0Var.f2272y);
        }
    }

    public void performResume() {
        this.mChildFragmentManager.N();
        this.mChildFragmentManager.y(true);
        this.mState = 7;
        this.mCalled = false;
        onResume();
        if (!this.mCalled) {
            throw new w1(android.support.v4.media.e.o("Fragment ", this, " did not call through to super.onResume()"));
        }
        LifecycleRegistry lifecycleRegistry = this.mLifecycleRegistry;
        Lifecycle.Event event = Lifecycle.Event.ON_RESUME;
        lifecycleRegistry.handleLifecycleEvent(event);
        if (this.mView != null) {
            this.mViewLifecycleOwner.a(event);
        }
        x0 x0Var = this.mChildFragmentManager;
        x0Var.G = false;
        x0Var.H = false;
        x0Var.N.f2060l = false;
        x0Var.u(7);
    }

    public void performSaveInstanceState(Bundle bundle) {
        onSaveInstanceState(bundle);
        this.mSavedStateRegistryController.c(bundle);
        bundle.putParcelable("android:support:fragments", this.mChildFragmentManager.V());
    }

    public void performStart() {
        this.mChildFragmentManager.N();
        this.mChildFragmentManager.y(true);
        this.mState = 5;
        this.mCalled = false;
        onStart();
        if (!this.mCalled) {
            throw new w1(android.support.v4.media.e.o("Fragment ", this, " did not call through to super.onStart()"));
        }
        LifecycleRegistry lifecycleRegistry = this.mLifecycleRegistry;
        Lifecycle.Event event = Lifecycle.Event.ON_START;
        lifecycleRegistry.handleLifecycleEvent(event);
        if (this.mView != null) {
            this.mViewLifecycleOwner.a(event);
        }
        x0 x0Var = this.mChildFragmentManager;
        x0Var.G = false;
        x0Var.H = false;
        x0Var.N.f2060l = false;
        x0Var.u(5);
    }

    public void performStop() {
        x0 x0Var = this.mChildFragmentManager;
        x0Var.H = true;
        x0Var.N.f2060l = true;
        x0Var.u(4);
        if (this.mView != null) {
            this.mViewLifecycleOwner.a(Lifecycle.Event.ON_STOP);
        }
        this.mLifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_STOP);
        this.mState = 4;
        this.mCalled = false;
        onStop();
        if (!this.mCalled) {
            throw new w1(android.support.v4.media.e.o("Fragment ", this, " did not call through to super.onStop()"));
        }
    }

    public void performViewCreated() {
        onViewCreated(this.mView, this.mSavedFragmentState);
        this.mChildFragmentManager.u(2);
    }

    public void postponeEnterTransition() {
        f().f2248s = true;
    }

    @Override // androidx.activity.result.c
    public final <I, O> androidx.activity.result.d registerForActivityResult(c.a aVar, androidx.activity.result.b bVar) {
        return j(aVar, new u(this), bVar);
    }

    public void registerForContextMenu(View view) {
        view.setOnCreateContextMenuListener(this);
    }

    @Deprecated
    public final void requestPermissions(String[] strArr, int i6) throws Exception {
        if (this.mHost == null) {
            throw new IllegalStateException(android.support.v4.media.e.o("Fragment ", this, " not attached to Activity"));
        }
        x0 parentFragmentManager = getParentFragmentManager();
        if (parentFragmentManager.D == null) {
            parentFragmentManager.f2270v.getClass();
            return;
        }
        parentFragmentManager.E.addLast(new u0(this.mWho, i6));
        parentFragmentManager.D.a(strArr);
    }

    public final d0 requireActivity() {
        d0 activity = getActivity();
        if (activity != null) {
            return activity;
        }
        throw new IllegalStateException(android.support.v4.media.e.o("Fragment ", this, " not attached to an activity."));
    }

    public final Bundle requireArguments() {
        Bundle arguments = getArguments();
        if (arguments != null) {
            return arguments;
        }
        throw new IllegalStateException(android.support.v4.media.e.o("Fragment ", this, " does not have any arguments."));
    }

    public final Context requireContext() {
        Context context = getContext();
        if (context != null) {
            return context;
        }
        throw new IllegalStateException(android.support.v4.media.e.o("Fragment ", this, " not attached to a context."));
    }

    @Deprecated
    public final x0 requireFragmentManager() {
        return getParentFragmentManager();
    }

    public final Object requireHost() {
        Object host = getHost();
        if (host != null) {
            return host;
        }
        throw new IllegalStateException(android.support.v4.media.e.o("Fragment ", this, " not attached to a host."));
    }

    public final Fragment requireParentFragment() {
        Fragment parentFragment = getParentFragment();
        if (parentFragment != null) {
            return parentFragment;
        }
        if (getContext() == null) {
            throw new IllegalStateException(android.support.v4.media.e.o("Fragment ", this, " is not attached to any Fragment or host"));
        }
        throw new IllegalStateException("Fragment " + this + " is not a child Fragment, it is directly attached to " + getContext());
    }

    public final View requireView() {
        View view = getView();
        if (view != null) {
            return view;
        }
        throw new IllegalStateException(android.support.v4.media.e.o("Fragment ", this, " did not return a View from onCreateView() or this was called before onCreateView()."));
    }

    public void restoreChildFragmentState(Bundle bundle) {
        Parcelable parcelable;
        if (bundle == null || (parcelable = bundle.getParcelable("android:support:fragments")) == null) {
            return;
        }
        this.mChildFragmentManager.U(parcelable);
        x0 x0Var = this.mChildFragmentManager;
        x0Var.G = false;
        x0Var.H = false;
        x0Var.N.f2060l = false;
        x0Var.u(1);
    }

    public final void restoreViewState(Bundle bundle) {
        SparseArray<Parcelable> sparseArray = this.mSavedViewState;
        if (sparseArray != null) {
            this.mView.restoreHierarchyState(sparseArray);
            this.mSavedViewState = null;
        }
        if (this.mView != null) {
            r1 r1Var = this.mViewLifecycleOwner;
            r1Var.f2198k.b(this.mSavedViewRegistryState);
            this.mSavedViewRegistryState = null;
        }
        this.mCalled = false;
        onViewStateRestored(bundle);
        if (!this.mCalled) {
            throw new w1(android.support.v4.media.e.o("Fragment ", this, " did not call through to super.onViewStateRestored()"));
        }
        if (this.mView != null) {
            this.mViewLifecycleOwner.a(Lifecycle.Event.ON_CREATE);
        }
    }

    public void setAllowEnterTransitionOverlap(boolean z2) {
        f().f2245p = Boolean.valueOf(z2);
    }

    public void setAllowReturnTransitionOverlap(boolean z2) {
        f().f2244o = Boolean.valueOf(z2);
    }

    public void setAnimations(int i6, int i10, int i11, int i12) {
        if (this.mAnimationInfo == null && i6 == 0 && i10 == 0 && i11 == 0 && i12 == 0) {
            return;
        }
        f().f2231b = i6;
        f().f2232c = i10;
        f().f2233d = i11;
        f().f2234e = i12;
    }

    public void setArguments(Bundle bundle) {
        if (this.mFragmentManager != null && isStateSaved()) {
            throw new IllegalStateException("Fragment already added and state has been saved");
        }
        this.mArguments = bundle;
    }

    public void setEnterSharedElementCallback(n0.s sVar) {
        f().getClass();
    }

    public void setEnterTransition(Object obj) {
        f().f2238i = obj;
    }

    public void setExitSharedElementCallback(n0.s sVar) {
        f().getClass();
    }

    public void setExitTransition(Object obj) {
        f().f2240k = obj;
    }

    public void setFocusedView(View view) {
        f().f2247r = view;
    }

    @Deprecated
    public void setHasOptionsMenu(boolean z2) {
        if (this.mHasMenu != z2) {
            this.mHasMenu = z2;
            if (!isAdded() || isHidden()) {
                return;
            }
            ((c0) this.mHost).f2063k.invalidateOptionsMenu();
        }
    }

    public void setInitialSavedState(a0 a0Var) {
        Bundle bundle;
        if (this.mFragmentManager != null) {
            throw new IllegalStateException("Fragment already added");
        }
        if (a0Var == null || (bundle = a0Var.f2037e) == null) {
            bundle = null;
        }
        this.mSavedFragmentState = bundle;
    }

    public void setMenuVisibility(boolean z2) {
        if (this.mMenuVisible != z2) {
            this.mMenuVisible = z2;
            if (this.mHasMenu && isAdded() && !isHidden()) {
                ((c0) this.mHost).f2063k.invalidateOptionsMenu();
            }
        }
    }

    public void setNextTransition(int i6) {
        if (this.mAnimationInfo == null && i6 == 0) {
            return;
        }
        f();
        this.mAnimationInfo.f2235f = i6;
    }

    public void setPopDirection(boolean z2) {
        if (this.mAnimationInfo == null) {
            return;
        }
        f().f2230a = z2;
    }

    public void setPostOnViewCreatedAlpha(float f10) {
        f().f2246q = f10;
    }

    public void setReenterTransition(Object obj) {
        f().f2241l = obj;
    }

    @Deprecated
    public void setRetainInstance(boolean z2) {
        n1.b bVar = n1.c.f18010a;
        n1.e eVar = new n1.e(this, 1);
        n1.c.c(eVar);
        n1.b bVarA = n1.c.a(this);
        if (bVarA.f18008a.contains(n1.a.DETECT_RETAIN_INSTANCE_USAGE) && n1.c.e(bVarA, getClass(), n1.e.class)) {
            n1.c.b(bVarA, eVar);
        }
        this.mRetainInstance = z2;
        x0 x0Var = this.mFragmentManager;
        if (x0Var == null) {
            this.mRetainInstanceChangedWhileDetached = true;
        } else if (z2) {
            x0Var.N.a(this);
        } else {
            x0Var.N.d(this);
        }
    }

    public void setReturnTransition(Object obj) {
        f().f2239j = obj;
    }

    public void setSharedElementEnterTransition(Object obj) {
        f().f2242m = obj;
    }

    public void setSharedElementNames(ArrayList<String> arrayList, ArrayList<String> arrayList2) {
        f();
        x xVar = this.mAnimationInfo;
        xVar.f2236g = arrayList;
        xVar.f2237h = arrayList2;
    }

    public void setSharedElementReturnTransition(Object obj) {
        f().f2243n = obj;
    }

    @Deprecated
    public void setTargetFragment(Fragment fragment, int i6) {
        if (fragment != null) {
            n1.b bVar = n1.c.f18010a;
            n1.h hVar = new n1.h(this, fragment, i6);
            n1.c.c(hVar);
            n1.b bVarA = n1.c.a(this);
            if (bVarA.f18008a.contains(n1.a.DETECT_TARGET_FRAGMENT_USAGE) && n1.c.e(bVarA, getClass(), n1.h.class)) {
                n1.c.b(bVarA, hVar);
            }
        }
        x0 x0Var = this.mFragmentManager;
        x0 x0Var2 = fragment != null ? fragment.mFragmentManager : null;
        if (x0Var != null && x0Var2 != null && x0Var != x0Var2) {
            throw new IllegalArgumentException(android.support.v4.media.e.o("Fragment ", fragment, " must share the same FragmentManager to be set as a target fragment"));
        }
        for (Fragment fragmentH = fragment; fragmentH != null; fragmentH = fragmentH.h(false)) {
            if (fragmentH.equals(this)) {
                throw new IllegalArgumentException("Setting " + fragment + " as the target of " + this + " would create a target cycle");
            }
        }
        if (fragment == null) {
            this.mTargetWho = null;
            this.mTarget = null;
        } else if (this.mFragmentManager == null || fragment.mFragmentManager == null) {
            this.mTargetWho = null;
            this.mTarget = fragment;
        } else {
            this.mTargetWho = fragment.mWho;
            this.mTarget = null;
        }
        this.mTargetRequestCode = i6;
    }

    @Deprecated
    public void setUserVisibleHint(boolean z2) {
        n1.b bVar = n1.c.f18010a;
        n1.i iVar = new n1.i(this, z2);
        n1.c.c(iVar);
        n1.b bVarA = n1.c.a(this);
        if (bVarA.f18008a.contains(n1.a.DETECT_SET_USER_VISIBLE_HINT) && n1.c.e(bVarA, getClass(), n1.i.class)) {
            n1.c.b(bVarA, iVar);
        }
        if (!this.mUserVisibleHint && z2 && this.mState < 5 && this.mFragmentManager != null && isAdded() && this.mIsCreated) {
            x0 x0Var = this.mFragmentManager;
            f1 f1VarG = x0Var.g(this);
            Fragment fragment = f1VarG.f2098c;
            if (fragment.mDeferStart) {
                if (x0Var.f2250b) {
                    x0Var.J = true;
                } else {
                    fragment.mDeferStart = false;
                    f1VarG.j();
                }
            }
        }
        this.mUserVisibleHint = z2;
        this.mDeferStart = this.mState < 5 && !z2;
        if (this.mSavedFragmentState != null) {
            this.mSavedUserVisibleHint = Boolean.valueOf(z2);
        }
    }

    public boolean shouldShowRequestPermissionRationale(String str) {
        i0 i0Var = this.mHost;
        if (i0Var == null) {
            return false;
        }
        c0 c0Var = (c0) i0Var;
        c0Var.getClass();
        Object obj = n0.g.f17990a;
        return n0.c.c(c0Var.f2063k, str);
    }

    public void startActivity(Intent intent) {
        startActivity(intent, null);
    }

    @Deprecated
    public void startActivityForResult(Intent intent, int i6) {
        startActivityForResult(intent, i6, null);
    }

    @Deprecated
    public void startIntentSenderForResult(IntentSender intentSender, int i6, Intent intent, int i10, int i11, int i12, Bundle bundle) {
        Intent intent2 = intent;
        if (this.mHost == null) {
            throw new IllegalStateException(android.support.v4.media.e.o("Fragment ", this, " not attached to Activity"));
        }
        if (x0.I(2)) {
            Log.v("FragmentManager", "Fragment " + this + " received the following in startIntentSenderForResult() requestCode: " + i6 + " IntentSender: " + intentSender + " fillInIntent: " + intent + " options: " + bundle);
        }
        x0 parentFragmentManager = getParentFragmentManager();
        if (parentFragmentManager.C == null) {
            i0 i0Var = parentFragmentManager.f2270v;
            if (i6 != -1) {
                i0Var.getClass();
                throw new IllegalStateException("Starting intent sender with a requestCode requires a FragmentActivity host");
            }
            Activity activity = i0Var.f2124e;
            Object obj = n0.g.f17990a;
            n0.a.c(activity, intentSender, i6, intent, i10, i11, i12, bundle);
            return;
        }
        if (bundle != null) {
            if (intent2 == null) {
                intent2 = new Intent();
                intent2.putExtra("androidx.fragment.extra.ACTIVITY_OPTIONS_BUNDLE", true);
            }
            if (x0.I(2)) {
                Log.v("FragmentManager", "ActivityOptions " + bundle + " were added to fillInIntent " + intent2 + " for fragment " + this);
            }
            intent2.putExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE", bundle);
        }
        androidx.activity.result.k kVar = new androidx.activity.result.k(intentSender, intent2, i10, i11);
        parentFragmentManager.E.addLast(new u0(this.mWho, i6));
        if (x0.I(2)) {
            Log.v("FragmentManager", "Fragment " + this + "is launching an IntentSender for result ");
        }
        parentFragmentManager.C.a(kVar);
    }

    public void startPostponedEnterTransition() {
        if (this.mAnimationInfo == null || !f().f2248s) {
            return;
        }
        if (this.mHost == null) {
            f().f2248s = false;
        } else if (Looper.myLooper() != this.mHost.f2126i.getLooper()) {
            this.mHost.f2126i.postAtFrontOfQueue(new r(this, 1));
        } else {
            callStartTransitionListener(true);
        }
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder(128);
        sb2.append(getClass().getSimpleName());
        sb2.append("{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append("} (");
        sb2.append(this.mWho);
        if (this.mFragmentId != 0) {
            sb2.append(" id=0x");
            sb2.append(Integer.toHexString(this.mFragmentId));
        }
        if (this.mTag != null) {
            sb2.append(" tag=");
            sb2.append(this.mTag);
        }
        sb2.append(")");
        return sb2.toString();
    }

    public void unregisterForContextMenu(View view) {
        view.setOnCreateContextMenuListener(null);
    }

    @Deprecated
    public static Fragment instantiate(Context context, String str, Bundle bundle) {
        try {
            Fragment fragment = (Fragment) q0.c(context.getClassLoader(), str).getConstructor(new Class[0]).newInstance(new Object[0]);
            if (bundle != null) {
                bundle.setClassLoader(fragment.getClass().getClassLoader());
                fragment.setArguments(bundle);
            }
            return fragment;
        } catch (IllegalAccessException e3) {
            throw new y(android.support.v4.media.e.r("Unable to instantiate fragment ", str, ": make sure class name exists, is public, and has an empty constructor that is public"), e3);
        } catch (InstantiationException e10) {
            throw new y(android.support.v4.media.e.r("Unable to instantiate fragment ", str, ": make sure class name exists, is public, and has an empty constructor that is public"), e10);
        } catch (NoSuchMethodException e11) {
            throw new y(android.support.v4.media.e.r("Unable to instantiate fragment ", str, ": could not find Fragment constructor"), e11);
        } catch (InvocationTargetException e12) {
            throw new y(android.support.v4.media.e.r("Unable to instantiate fragment ", str, ": calling Fragment constructor caused an exception"), e12);
        }
    }

    public final String getString(int i6, Object... objArr) {
        return getResources().getString(i6, objArr);
    }

    public final void postponeEnterTransition(long j10, TimeUnit timeUnit) {
        f().f2248s = true;
        x0 x0Var = this.mFragmentManager;
        Handler handler = x0Var != null ? x0Var.f2270v.f2126i : new Handler(Looper.getMainLooper());
        handler.removeCallbacks(this.mPostponedDurationRunnable);
        handler.postDelayed(this.mPostponedDurationRunnable, timeUnit.toMillis(j10));
    }

    public final <I, O> androidx.activity.result.d registerForActivityResult(c.a aVar, androidx.activity.result.h hVar, androidx.activity.result.b bVar) {
        return j(aVar, new v(hVar), bVar);
    }

    public void startActivity(Intent intent, Bundle bundle) {
        i0 i0Var = this.mHost;
        if (i0Var == null) {
            throw new IllegalStateException(android.support.v4.media.e.o("Fragment ", this, " not attached to Activity"));
        }
        Object obj = n0.g.f17990a;
        o0.a.b(i0Var.f2125h, intent, bundle);
    }

    @Deprecated
    public void startActivityForResult(Intent intent, int i6, Bundle bundle) {
        if (this.mHost == null) {
            throw new IllegalStateException(android.support.v4.media.e.o("Fragment ", this, " not attached to Activity"));
        }
        x0 parentFragmentManager = getParentFragmentManager();
        if (parentFragmentManager.B != null) {
            parentFragmentManager.E.addLast(new u0(this.mWho, i6));
            if (intent != null && bundle != null) {
                intent.putExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE", bundle);
            }
            parentFragmentManager.B.a(intent);
            return;
        }
        i0 i0Var = parentFragmentManager.f2270v;
        i0Var.getClass();
        if (i6 != -1) {
            throw new IllegalStateException("Starting activity with a requestCode requires a FragmentActivity host");
        }
        Object obj = n0.g.f17990a;
        o0.a.b(i0Var.f2125h, intent, bundle);
    }

    @Deprecated
    public LayoutInflater getLayoutInflater(Bundle bundle) {
        i0 i0Var = this.mHost;
        if (i0Var != null) {
            d0 d0Var = ((c0) i0Var).f2063k;
            LayoutInflater layoutInflaterCloneInContext = d0Var.getLayoutInflater().cloneInContext(d0Var);
            layoutInflaterCloneInContext.setFactory2(this.mChildFragmentManager.f2254f);
            return layoutInflaterCloneInContext;
        }
        throw new IllegalStateException("onGetLayoutInflater() cannot be executed until the Fragment is attached to the FragmentManager.");
    }

    @Deprecated
    public void onAttach(Activity activity) {
        this.mCalled = true;
    }

    @Deprecated
    public void onInflate(Activity activity, AttributeSet attributeSet, Bundle bundle) {
        this.mCalled = true;
    }

    public Fragment(int i6) {
        this();
        this.mContentLayoutId = i6;
    }
}
