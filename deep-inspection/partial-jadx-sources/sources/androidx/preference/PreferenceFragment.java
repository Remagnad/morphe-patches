package androidx.preference;

import android.app.DialogFragment;
import android.app.Fragment;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.util.Log;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import androidx.activity.e;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.x1;
import com.sec.android.app.launcher.R;
import i.c;
import k.f;
import s2.b0;
import s2.d0;
import s2.o;
import s2.w;
import s2.x;
import s2.y;
import s2.z;
import y0.g;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public abstract class PreferenceFragment extends Fragment implements y, w, x, s2.b {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public z f3008h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public RecyclerView f3009i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ContextThemeWrapper f3010j;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public i.b f3012l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public i.b f3013m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public c f3014n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f3015o;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public ViewTreeObserver.OnPreDrawListener f3017q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f3018r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f3019s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f3020t;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final o f3007e = new o(0, this);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f3011k = R.layout.preference_list_fragment;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final boolean f3016p = true;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final g f3021u = new g(2, this);

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final e f3022v = new e(12, this);

    @Override // s2.x
    public final void a() {
        getActivity();
    }

    @Override // s2.b
    public final Preference b(String str) {
        z zVar = this.f3008h;
        if (zVar == null) {
            return null;
        }
        return zVar.a(str);
    }

    @Override // s2.w
    public final void c(Preference preference) {
        DialogFragment multiSelectListPreferenceDialogFragment;
        getActivity();
        if (getFragmentManager().findFragmentByTag("androidx.preference.PreferenceFragment.DIALOG") != null) {
            return;
        }
        if (preference instanceof EditTextPreference) {
            String str = preference.f2984s;
            multiSelectListPreferenceDialogFragment = new EditTextPreferenceDialogFragment();
            Bundle bundle = new Bundle(1);
            bundle.putString("key", str);
            multiSelectListPreferenceDialogFragment.setArguments(bundle);
        } else if (preference instanceof ListPreference) {
            String str2 = preference.f2984s;
            multiSelectListPreferenceDialogFragment = new ListPreferenceDialogFragment();
            Bundle bundle2 = new Bundle(1);
            bundle2.putString("key", str2);
            multiSelectListPreferenceDialogFragment.setArguments(bundle2);
        } else {
            if (!(preference instanceof MultiSelectListPreference)) {
                throw new IllegalArgumentException("Tried to display dialog for unknown preference type. Did you forget to override onDisplayPreferenceDialog()?");
            }
            String str3 = preference.f2984s;
            multiSelectListPreferenceDialogFragment = new MultiSelectListPreferenceDialogFragment();
            Bundle bundle3 = new Bundle(1);
            bundle3.putString("key", str3);
            multiSelectListPreferenceDialogFragment.setArguments(bundle3);
        }
        multiSelectListPreferenceDialogFragment.setTargetFragment(this, 0);
        multiSelectListPreferenceDialogFragment.show(getFragmentManager(), "androidx.preference.PreferenceFragment.DIALOG");
    }

    public abstract void d(String str);

    @Override // s2.y
    public final boolean e(Preference preference) {
        if (preference.f2986u != null) {
            getActivity();
        }
        return false;
    }

    @Override // android.app.Fragment, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        RecyclerView recyclerView = this.f3009i;
        if (recyclerView != null) {
            if (this.f3017q == null) {
                ViewTreeObserver viewTreeObserver = recyclerView.getViewTreeObserver();
                if (this.f3009i != null) {
                    this.f3017q = new k0.g(1, this);
                }
                viewTreeObserver.addOnPreDrawListener(this.f3017q);
            }
            k1 adapter = this.f3009i.getAdapter();
            boolean z2 = configuration.screenWidthDp <= 250;
            if (z2 != this.f3020t && (adapter instanceof b)) {
                this.f3020t = z2;
                TypedArray typedArrayObtainStyledAttributes = null;
                try {
                    ContextThemeWrapper contextThemeWrapper = this.f3010j;
                    typedArrayObtainStyledAttributes = contextThemeWrapper.obtainStyledAttributes(null, d0.f21876g, k9.c.v(contextThemeWrapper, R.attr.preferenceFragmentStyle, android.R.attr.preferenceFragmentStyle), 0);
                    this.f3007e.j(typedArrayObtainStyledAttributes.getDrawable(1));
                    RecyclerView recyclerView2 = this.f3009i;
                    recyclerView2.setAdapter(recyclerView2.getAdapter());
                    x1 layoutManager = this.f3009i.getLayoutManager();
                    if (layoutManager != null) {
                        layoutManager.l0(layoutManager.m0());
                    }
                    typedArrayObtainStyledAttributes.recycle();
                } catch (Throwable th2) {
                    if (typedArrayObtainStyledAttributes != null) {
                        typedArrayObtainStyledAttributes.recycle();
                    }
                    throw th2;
                }
            }
        }
        super.onConfigurationChanged(configuration);
    }

    @Override // android.app.Fragment
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        TypedValue typedValue = new TypedValue();
        getActivity().getTheme().resolveAttribute(R.attr.preferenceTheme, typedValue, true);
        Configuration configuration = getResources().getConfiguration();
        int i6 = configuration.screenWidthDp;
        this.f3018r = ((i6 > 320 || configuration.fontScale < 1.1f) && (i6 >= 411 || configuration.fontScale < 1.3f)) ? 2 : 1;
        this.f3019s = i6;
        this.f3020t = i6 <= 250;
        int i10 = typedValue.resourceId;
        if (i10 == 0) {
            i10 = R.style.PreferenceThemeOverlay;
        }
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(getActivity(), i10);
        this.f3010j = contextThemeWrapper;
        z zVar = new z(contextThemeWrapper);
        this.f3008h = zVar;
        zVar.f21925j = this;
        d(getArguments() != null ? getArguments().getString("androidx.preference.PreferenceFragmentCompat.PREFERENCE_ROOT") : null);
    }

    @Override // android.app.Fragment
    public final View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        RecyclerView recyclerView;
        ContextThemeWrapper contextThemeWrapper = this.f3010j;
        TypedArray typedArrayObtainStyledAttributes = contextThemeWrapper.obtainStyledAttributes(null, d0.f21876g, k9.c.v(contextThemeWrapper, R.attr.preferenceFragmentStyle, android.R.attr.preferenceFragmentStyle), 0);
        this.f3011k = typedArrayObtainStyledAttributes.getResourceId(0, this.f3011k);
        Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(1);
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(2, -1);
        boolean z2 = typedArrayObtainStyledAttributes.getBoolean(3, true);
        typedArrayObtainStyledAttributes.recycle();
        TypedArray typedArrayObtainStyledAttributes2 = this.f3010j.obtainStyledAttributes(null, d.a.B, android.R.attr.listSeparatorTextViewStyle, 0);
        Drawable drawable2 = typedArrayObtainStyledAttributes2.getDrawable(1);
        if (drawable2 instanceof ColorDrawable) {
            this.f3015o = ((ColorDrawable) drawable2).getColor();
        }
        Log.d("SeslPreferenceFragment", " sub header color = " + this.f3015o);
        typedArrayObtainStyledAttributes2.recycle();
        LayoutInflater layoutInflaterCloneInContext = layoutInflater.cloneInContext(this.f3010j);
        View viewInflate = layoutInflaterCloneInContext.inflate(this.f3011k, viewGroup, false);
        View viewFindViewById = viewInflate.findViewById(android.R.id.list_container);
        if (!(viewFindViewById instanceof ViewGroup)) {
            throw new RuntimeException("Content has view with id attribute 'android.R.id.list_container' that is not a ViewGroup class");
        }
        ViewGroup viewGroup2 = (ViewGroup) viewFindViewById;
        if (!this.f3010j.getPackageManager().hasSystemFeature("android.hardware.type.automotive") || (recyclerView = (RecyclerView) viewGroup2.findViewById(R.id.recycler_view)) == null) {
            recyclerView = (RecyclerView) layoutInflaterCloneInContext.inflate(R.layout.sesl_preference_recyclerview, viewGroup2, false);
            getActivity();
            recyclerView.setLayoutManager(new LinearLayoutManager());
            recyclerView.setAccessibilityDelegateCompat(new b0(recyclerView));
        }
        this.f3009i = recyclerView;
        if (this.f3017q == null) {
            ViewTreeObserver viewTreeObserver = recyclerView.getViewTreeObserver();
            if (this.f3009i != null) {
                this.f3017q = new k0.g(1, this);
            }
            viewTreeObserver.addOnPreDrawListener(this.f3017q);
        }
        this.f3009i.addOnAttachStateChangeListener(new f(2, this));
        o oVar = this.f3007e;
        recyclerView.addItemDecoration(oVar);
        oVar.j(drawable);
        if (dimensionPixelSize != -1) {
            oVar.k(dimensionPixelSize);
        }
        switch (oVar.f21896a) {
            case 0:
                oVar.f21899d = z2;
                break;
            default:
                oVar.f21899d = z2;
                break;
        }
        this.f3009i.setItemAnimator(null);
        this.f3012l = new i.b(this.f3010j, false);
        this.f3014n = new c(this.f3010j);
        if (this.f3016p) {
            recyclerView.seslSetFillBottomEnabled(true);
            recyclerView.seslSetFillBottomColor(this.f3015o);
            i.b bVar = new i.b(this.f3010j, true);
            this.f3013m = bVar;
            bVar.d(3);
        }
        if (this.f3009i.getParent() == null) {
            viewGroup2.addView(this.f3009i);
        }
        this.f3021u.post(this.f3022v);
        return viewInflate;
    }

    @Override // android.app.Fragment
    public final void onDestroyView() {
        RecyclerView recyclerView;
        e eVar = this.f3022v;
        g gVar = this.f3021u;
        gVar.removeCallbacks(eVar);
        gVar.removeMessages(1);
        if (this.f3017q != null && (recyclerView = this.f3009i) != null) {
            recyclerView.getViewTreeObserver().removeOnPreDrawListener(this.f3017q);
        }
        this.f3009i = null;
        super.onDestroyView();
    }

    @Override // android.app.Fragment
    public final void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        PreferenceScreen preferenceScreen = this.f3008h.f21922g;
        if (preferenceScreen != null) {
            Bundle bundle2 = new Bundle();
            preferenceScreen.f(bundle2);
            bundle.putBundle("android:preferences", bundle2);
        }
    }

    @Override // android.app.Fragment
    public final void onStart() {
        super.onStart();
        z zVar = this.f3008h;
        zVar.f21923h = this;
        zVar.f21924i = this;
    }

    @Override // android.app.Fragment
    public final void onStop() {
        super.onStop();
        z zVar = this.f3008h;
        zVar.f21923h = null;
        zVar.f21924i = null;
    }

    @Override // android.app.Fragment
    public final void onViewCreated(View view, Bundle bundle) {
        Bundle bundle2;
        PreferenceScreen preferenceScreen;
        super.onViewCreated(view, bundle);
        if (bundle == null || (bundle2 = bundle.getBundle("android:preferences")) == null || (preferenceScreen = this.f3008h.f21922g) == null) {
            return;
        }
        preferenceScreen.c(bundle2);
    }
}
