package e7;

import android.app.Activity;
import android.app.Fragment;
import android.app.FragmentManager;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.TypedArray;
import android.os.Bundle;
import android.os.PersistableBundle;
import android.support.v4.media.n;
import android.util.AttributeSet;
import android.util.Log;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import com.google.android.setupcompat.internal.LifecycleFragment;
import com.google.android.setupcompat.internal.TemplateLayout;
import com.google.android.setupdesign.GlifLayout;
import com.honeyspace.common.constants.ParserConstants;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.TimeUnit;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public abstract class e extends TemplateLayout {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final j7.a f9235p = new j7.a("PartnerCustomizationLayout", 0);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f9236k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f9237l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f9238m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Activity f9239n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final d f9240o;

    /* JADX WARN: Type inference failed for: r9v1, types: [e7.d] */
    public e(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        final GlifLayout glifLayout = (GlifLayout) this;
        this.f9240o = new ViewTreeObserver.OnWindowFocusChangeListener() { // from class: e7.d
            @Override // android.view.ViewTreeObserver.OnWindowFocusChangeListener
            public final void onWindowFocusChanged(boolean z2) {
                e eVar = glifLayout;
                f7.f fVarA = f7.f.a(eVar.getContext());
                String shortString = eVar.f9239n.getComponentName().toShortString();
                Activity activity = eVar.f9239n;
                Bundle bundle = new Bundle();
                bundle.putString(ParserConstants.ATTR_PACKAGE_NAME, activity.getComponentName().getPackageName());
                bundle.putString("screenName", activity.getComponentName().getShortClassName());
                bundle.putInt("hash", eVar.hashCode());
                bundle.putBoolean("focus", z2);
                bundle.putLong("timeInMillis", System.currentTimeMillis());
                fVarA.getClass();
                try {
                    fVarA.f10398b.execute(new f7.e(fVarA, shortString, bundle, 1));
                } catch (RejectedExecutionException e3) {
                    f7.f.f10394d.b(String.format("Screen %s report focus changed failed.", shortString), e3);
                }
            }
        };
        if (isInEditMode()) {
            return;
        }
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, f.f9243c, R.attr.sucLayoutTheme, 0);
        boolean z2 = typedArrayObtainStyledAttributes.getBoolean(1, true);
        typedArrayObtainStyledAttributes.recycle();
        if (z2) {
            setSystemUiVisibility(1024);
        }
        f(i7.e.class, new i7.e(glifLayout, this.f9239n.getWindow(), attributeSet));
        f(i7.f.class, new i7.f(glifLayout, this.f9239n.getWindow()));
        f(i7.a.class, new i7.a(glifLayout, attributeSet));
        i7.f fVar = (i7.f) b(i7.f.class);
        TemplateLayout templateLayout = fVar.f14112a;
        TypedArray typedArrayObtainStyledAttributes2 = templateLayout.getContext().obtainStyledAttributes(attributeSet, f.f9245e, R.attr.sucLayoutTheme, 0);
        int color = typedArrayObtainStyledAttributes2.getColor(1, 0);
        boolean z3 = fVar.f14114c;
        Window window = fVar.f14113b;
        if (window != null) {
            if (z3 && !fVar.f14115d) {
                Context context2 = templateLayout.getContext();
                color = h7.c.a(context2).c(context2, h7.a.CONFIG_NAVIGATION_BAR_BG_COLOR);
            }
            window.setNavigationBarColor(color);
        }
        boolean zB = typedArrayObtainStyledAttributes2.getBoolean(0, window == null || (window.getDecorView().getSystemUiVisibility() & 16) == 16);
        if (window != null) {
            if (z3) {
                Context context3 = templateLayout.getContext();
                zB = h7.c.a(context3).b(context3, h7.a.CONFIG_LIGHT_NAVIGATION_BAR, false);
            }
            if (zB) {
                window.getDecorView().setSystemUiVisibility(16 | window.getDecorView().getSystemUiVisibility());
            } else {
                window.getDecorView().setSystemUiVisibility(window.getDecorView().getSystemUiVisibility() & (-17));
            }
        }
        TypedArray typedArrayObtainStyledAttributes3 = templateLayout.getContext().obtainStyledAttributes(new int[]{android.R.attr.navigationBarDividerColor});
        int color2 = typedArrayObtainStyledAttributes2.getColor(2, typedArrayObtainStyledAttributes3.getColor(0, 0));
        if (window != null) {
            if (z3) {
                Context context4 = templateLayout.getContext();
                h7.c cVarA = h7.c.a(context4);
                h7.a aVar = h7.a.CONFIG_NAVIGATION_BAR_DIVIDER_COLOR;
                if (cVarA.m(aVar)) {
                    color2 = h7.c.a(context4).c(context4, aVar);
                }
            }
            window.setNavigationBarDividerColor(color2);
        }
        typedArrayObtainStyledAttributes3.recycle();
        typedArrayObtainStyledAttributes2.recycle();
        this.f9239n.getWindow().addFlags(Integer.MIN_VALUE);
        this.f9239n.getWindow().clearFlags(67108864);
        this.f9239n.getWindow().clearFlags(134217728);
    }

    public static Activity g(Context context) {
        if (context instanceof Activity) {
            return (Activity) context;
        }
        if (context instanceof ContextWrapper) {
            return g(((ContextWrapper) context).getBaseContext());
        }
        throw new IllegalArgumentException("Cannot find instance of Activity in parent tree");
    }

    @Override // com.google.android.setupcompat.internal.TemplateLayout
    public ViewGroup a(int i6) {
        if (i6 == 0) {
            i6 = R.id.suc_layout_content;
        }
        return super.a(i6);
    }

    @Override // com.google.android.setupcompat.internal.TemplateLayout
    public final void d(AttributeSet attributeSet) {
        boolean z2 = true;
        this.f9236k = true;
        Activity activityG = g(getContext());
        this.f9239n = activityG;
        boolean zU = k9.a.U(activityG.getIntent());
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, f.f9243c, R.attr.sucLayoutTheme, 0);
        boolean zHasValue = typedArrayObtainStyledAttributes.hasValue(2);
        j7.a aVar = f9235p;
        if (!zHasValue) {
            Log.e("SetupLibrary", aVar.f14884e.concat("Attribute sucUsePartnerResource not found in " + this.f9239n.getComponentName()));
        }
        if (!zU && !typedArrayObtainStyledAttributes.getBoolean(2, true)) {
            z2 = false;
        }
        this.f9236k = z2;
        this.f9238m = typedArrayObtainStyledAttributes.hasValue(0);
        this.f9237l = typedArrayObtainStyledAttributes.getBoolean(0, false);
        typedArrayObtainStyledAttributes.recycle();
        String str = "activity=" + this.f9239n.getClass().getSimpleName() + " isSetupFlow=" + zU + " enablePartnerResourceLoading=true usePartnerResourceAttr=" + this.f9236k + " useDynamicColor=" + this.f9238m + " useFullDynamicColorAttr=" + this.f9237l;
        aVar.getClass();
        if (Log.isLoggable("SetupLibrary", 3)) {
            Log.d("SetupLibrary", aVar.f14884e.concat(str));
        }
    }

    public final boolean h() {
        return this.f9238m && h7.c.a(getContext()).l();
    }

    public final boolean i() {
        return this.f9236k && h7.c.a(getContext()).l();
    }

    public final boolean j() {
        return h() && this.f9237l;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        String str;
        super.onAttachedToWindow();
        Activity activity = this.f9239n;
        int i6 = LifecycleFragment.f5450j;
        if (k9.a.U(activity.getIntent())) {
            f7.f fVarA = f7.f.a(activity.getApplicationContext());
            String string = activity.getComponentName().toString();
            Bundle bundle = new Bundle();
            bundle.putString("screenName", activity.getComponentName().toString());
            bundle.putString("intentAction", activity.getIntent().getAction());
            fVarA.getClass();
            try {
                fVarA.f10398b.execute(new f7.e(fVarA, string, bundle, 0));
            } catch (RejectedExecutionException e3) {
                f7.f.f10394d.b(String.format("Screen %s bind back fail.", string), e3);
            }
            FragmentManager fragmentManager = activity.getFragmentManager();
            if (fragmentManager != null && !fragmentManager.isDestroyed()) {
                Fragment fragmentFindFragmentByTag = fragmentManager.findFragmentByTag("lifecycle_monitor");
                if (fragmentFindFragmentByTag == null) {
                    LifecycleFragment lifecycleFragment = new LifecycleFragment();
                    try {
                        fragmentManager.beginTransaction().add(lifecycleFragment, "lifecycle_monitor").commitNow();
                        fragmentFindFragmentByTag = lifecycleFragment;
                    } catch (IllegalStateException e10) {
                        Log.e("LifecycleFragment", "Error occurred when attach to Activity:" + activity.getComponentName(), e10);
                    }
                } else if (!(fragmentFindFragmentByTag instanceof LifecycleFragment)) {
                    Log.wtf("LifecycleFragment", activity.getClass().getSimpleName().concat(" Incorrect instance on lifecycle fragment."));
                }
            }
        }
        if (k9.a.U(this.f9239n.getIntent())) {
            getViewTreeObserver().addOnWindowFocusChangeListener(this.f9240o);
        }
        i7.a aVar = (i7.a) b(i7.a.class);
        boolean z2 = aVar.f() != null && aVar.f().getVisibility() == 0;
        n nVar = aVar.f14100q;
        String str2 = "Visible";
        if (((String) nVar.f587h).equals("Unknown")) {
            str = z2 ? "Visible" : "Invisible";
        } else {
            str = (String) nVar.f587h;
        }
        nVar.f587h = str;
        boolean z3 = aVar.g() != null && aVar.g().getVisibility() == 0;
        if (!((String) nVar.f588i).equals("Unknown")) {
            str2 = (String) nVar.f588i;
        } else if (!z3) {
            str2 = "Invisible";
        }
        nVar.f588i = str2;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (k9.a.U(this.f9239n.getIntent())) {
            i7.a aVar = (i7.a) b(i7.a.class);
            boolean z2 = aVar.f() != null && aVar.f().getVisibility() == 0;
            boolean z3 = aVar.g() != null && aVar.g().getVisibility() == 0;
            n nVar = aVar.f14100q;
            nVar.f587h = n.u((String) nVar.f587h, z2);
            nVar.f588i = n.u((String) nVar.f588i, z3);
            i7.b bVar = aVar.f14090g;
            i7.b bVar2 = aVar.f14091h;
            PersistableBundle persistableBundleA = bVar != null ? bVar.a("PrimaryFooterButton") : PersistableBundle.EMPTY;
            PersistableBundle persistableBundleA2 = bVar2 != null ? bVar2.a("SecondaryFooterButton") : PersistableBundle.EMPTY;
            nVar.getClass();
            PersistableBundle persistableBundle = new PersistableBundle();
            persistableBundle.putString("PrimaryButtonVisibility", (String) nVar.f587h);
            persistableBundle.putString("SecondaryButtonVisibility", (String) nVar.f588i);
            PersistableBundle[] persistableBundleArr = {persistableBundleA2};
            j7.a aVar2 = f7.d.f10389a;
            ArrayList<PersistableBundle> arrayList = new ArrayList();
            arrayList.addAll(Arrays.asList(persistableBundle, persistableBundleA));
            Collections.addAll(arrayList, persistableBundleArr);
            PersistableBundle persistableBundle2 = new PersistableBundle();
            for (PersistableBundle persistableBundle3 : arrayList) {
                for (String str : persistableBundle3.keySet()) {
                    s.e(String.format("Found duplicate key [%s] while attempting to merge bundles.", str), !persistableBundle2.containsKey(str));
                }
                persistableBundle2.putAll(persistableBundle3);
            }
            Context context = getContext();
            g7.b bVarB = g7.b.b(this.f9239n, "SetupCompatMetrics");
            PersistableBundle persistableBundle4 = PersistableBundle.EMPTY;
            long millis = TimeUnit.NANOSECONDS.toMillis(System.nanoTime());
            f7.d.a(persistableBundle2);
            f7.d.a(persistableBundle4);
            k9.a.f0(context, new g7.a(millis, bVarB, persistableBundle2, persistableBundle4));
        }
        getViewTreeObserver().removeOnWindowFocusChangeListener(this.f9240o);
    }
}
