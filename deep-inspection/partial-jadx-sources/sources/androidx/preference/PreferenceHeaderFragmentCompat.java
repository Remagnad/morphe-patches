package androidx.preference;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.provider.Settings;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.activity.q;
import androidx.appcompat.widget.o2;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentContainerView;
import androidx.fragment.app.q0;
import androidx.fragment.app.s0;
import androidx.fragment.app.x0;
import androidx.lifecycle.LifecycleOwner;
import com.samsung.android.service.EngineeringMode.EngineeringModeManager;
import com.sec.android.app.launcher.R;
import gi.k;
import j3.d;
import j3.h;
import java.util.ArrayList;
import java.util.WeakHashMap;
import s2.p;
import s2.t;
import s2.u;
import y0.n0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public abstract class PreferenceHeaderFragmentCompat extends Fragment implements p {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final /* synthetic */ int f3046h = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public u f3047e;

    public final h k() {
        View viewRequireView = requireView();
        k.k(viewRequireView, "null cannot be cast to non-null type androidx.slidingpanelayout.widget.SlidingPaneLayout");
        return (h) viewRequireView;
    }

    public abstract PreferenceFragmentCompat l();

    public final boolean m(PreferenceFragmentCompat preferenceFragmentCompat, Preference preference) {
        k.m(preferenceFragmentCompat, "caller");
        k.m(preference, "pref");
        int id2 = preferenceFragmentCompat.getId();
        String str = preference.f2986u;
        if (id2 != R.id.preferences_header) {
            if (preferenceFragmentCompat.getId() != R.id.preferences_detail) {
                return false;
            }
            q0 q0VarF = getChildFragmentManager().F();
            requireContext().getClassLoader();
            k.j(str);
            Fragment fragmentA = q0VarF.a(str);
            k.l(fragmentA, "childFragmentManager.fra….fragment!!\n            )");
            fragmentA.setArguments(preference.g());
            x0 childFragmentManager = getChildFragmentManager();
            k.l(childFragmentManager, "childFragmentManager");
            androidx.fragment.app.a aVar = new androidx.fragment.app.a(childFragmentManager);
            aVar.f2143p = true;
            aVar.d(fragmentA, R.id.preferences_detail);
            aVar.f2133f = EngineeringModeManager.EmPacketManager.EmType.ISSU_MAC;
            if (!aVar.f2135h) {
                throw new IllegalStateException("This FragmentTransaction is not allowed to be added to the back stack.");
            }
            aVar.f2134g = true;
            aVar.f2136i = null;
            aVar.g();
            return true;
        }
        if (str == null) {
            Intent intent = preference.f2985t;
            if (intent != null) {
                startActivity(intent);
            }
        } else {
            q0 q0VarF2 = getChildFragmentManager().F();
            requireContext().getClassLoader();
            Fragment fragmentA2 = q0VarF2.a(str);
            if (fragmentA2 != null) {
                fragmentA2.setArguments(preference.g());
            }
            ArrayList arrayList = getChildFragmentManager().f2252d;
            if ((arrayList != null ? arrayList.size() : 0) > 0) {
                s0 s0Var = (s0) getChildFragmentManager().f2252d.get(0);
                k.l(s0Var, "childFragmentManager.getBackStackEntryAt(0)");
                getChildFragmentManager().O(((androidx.fragment.app.a) s0Var).f2036s, false);
            }
            x0 childFragmentManager2 = getChildFragmentManager();
            k.l(childFragmentManager2, "childFragmentManager");
            androidx.fragment.app.a aVar2 = new androidx.fragment.app.a(childFragmentManager2);
            aVar2.f2143p = true;
            k.j(fragmentA2);
            aVar2.d(fragmentA2, R.id.preferences_detail);
            if (k().e()) {
                aVar2.f2133f = EngineeringModeManager.EmPacketManager.EmType.ISSU_MAC;
            }
            h hVarK = k();
            hVarK.D = true;
            hVarK.C = false;
            hVarK.g(true ^ (Settings.System.getInt(hVarK.getContext().getContentResolver(), "remove_animations", 0) == 1));
            aVar2.g();
        }
        return true;
    }

    @Override // androidx.fragment.app.Fragment
    public final void onAttach(Context context) {
        k.m(context, "context");
        super.onAttach(context);
        x0 parentFragmentManager = getParentFragmentManager();
        k.l(parentFragmentManager, "parentFragmentManager");
        androidx.fragment.app.a aVar = new androidx.fragment.app.a(parentFragmentManager);
        aVar.j(this);
        aVar.g();
    }

    @Override // androidx.fragment.app.Fragment
    public final View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        k.m(layoutInflater, "inflater");
        h hVar = new h(layoutInflater.getContext());
        hVar.setId(R.id.preferences_sliding_pane_layout);
        Context context = layoutInflater.getContext();
        k.l(context, "inflater.context");
        FragmentContainerView fragmentContainerView = new FragmentContainerView(context);
        fragmentContainerView.setId(R.id.preferences_header);
        d dVar = new d(getResources().getDimensionPixelSize(R.dimen.preferences_header_width));
        dVar.f14725a = getResources().getInteger(R.integer.preferences_header_pane_weight);
        hVar.addView(fragmentContainerView, dVar);
        Context context2 = layoutInflater.getContext();
        k.l(context2, "inflater.context");
        FragmentContainerView fragmentContainerView2 = new FragmentContainerView(context2);
        fragmentContainerView2.setId(R.id.preferences_detail);
        d dVar2 = new d(getResources().getDimensionPixelSize(R.dimen.preferences_detail_width));
        dVar2.f14725a = getResources().getInteger(R.integer.preferences_detail_pane_weight);
        hVar.addView(fragmentContainerView2, dVar2);
        if (getChildFragmentManager().C(R.id.preferences_header) == null) {
            PreferenceFragmentCompat preferenceFragmentCompatL = l();
            x0 childFragmentManager = getChildFragmentManager();
            k.l(childFragmentManager, "childFragmentManager");
            androidx.fragment.app.a aVar = new androidx.fragment.app.a(childFragmentManager);
            aVar.f2143p = true;
            aVar.c(R.id.preferences_header, preferenceFragmentCompatL, null, 1);
            aVar.g();
        }
        hVar.setLockMode(3);
        return hVar;
    }

    @Override // androidx.fragment.app.Fragment
    public final void onViewCreated(View view, Bundle bundle) {
        k.m(view, "view");
        super.onViewCreated(view, bundle);
        this.f3047e = new u(this);
        h hVarK = k();
        WeakHashMap weakHashMap = y0.f25901a;
        if (!n0.c(hVarK) || hVarK.isLayoutRequested()) {
            hVarK.addOnLayoutChangeListener(new o2(2, this));
        } else {
            u uVar = this.f3047e;
            k.j(uVar);
            uVar.b(k().f14746l && k().e());
        }
        x0 childFragmentManager = getChildFragmentManager();
        t tVar = new t(this);
        if (childFragmentManager.f2261m == null) {
            childFragmentManager.f2261m = new ArrayList();
        }
        childFragmentManager.f2261m.add(tVar);
        Object objRequireContext = requireContext();
        q qVar = objRequireContext instanceof q ? (q) objRequireContext : null;
        if (qVar != null) {
            androidx.activity.p onBackPressedDispatcher = qVar.getOnBackPressedDispatcher();
            LifecycleOwner viewLifecycleOwner = getViewLifecycleOwner();
            u uVar2 = this.f3047e;
            k.j(uVar2);
            onBackPressedDispatcher.a(viewLifecycleOwner, uVar2);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public final void onViewStateRestored(Bundle bundle) {
        Fragment fragmentA;
        super.onViewStateRestored(bundle);
        if (bundle == null) {
            Fragment fragmentC = getChildFragmentManager().C(R.id.preferences_header);
            k.k(fragmentC, "null cannot be cast to non-null type androidx.preference.PreferenceFragmentCompat");
            PreferenceFragmentCompat preferenceFragmentCompat = (PreferenceFragmentCompat) fragmentC;
            if (preferenceFragmentCompat.f3024h.f21922g.a0() > 0) {
                int iA0 = preferenceFragmentCompat.f3024h.f21922g.a0();
                int i6 = 0;
                while (true) {
                    if (i6 >= iA0) {
                        fragmentA = null;
                        break;
                    }
                    Preference preferenceZ = preferenceFragmentCompat.f3024h.f21922g.Z(i6);
                    k.l(preferenceZ, "headerFragment.preferenc…reen.getPreference(index)");
                    String str = preferenceZ.f2986u;
                    if (str != null) {
                        q0 q0VarF = getChildFragmentManager().F();
                        requireContext().getClassLoader();
                        fragmentA = q0VarF.a(str);
                        break;
                    }
                    i6++;
                }
            } else {
                fragmentA = null;
                break;
            }
            if (fragmentA != null) {
                x0 childFragmentManager = getChildFragmentManager();
                k.l(childFragmentManager, "childFragmentManager");
                androidx.fragment.app.a aVar = new androidx.fragment.app.a(childFragmentManager);
                aVar.f2143p = true;
                aVar.d(fragmentA, R.id.preferences_detail);
                aVar.g();
            }
        }
    }
}
