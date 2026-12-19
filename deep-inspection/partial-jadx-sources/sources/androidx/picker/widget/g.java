package androidx.picker.widget;

import android.app.Activity;
import android.app.FragmentTransaction;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.view.MenuItem;
import android.view.View;
import androidx.appcompat.widget.e2;
import androidx.appcompat.widget.f2;
import androidx.databinding.DataBindingUtil;
import androidx.preference.Preference;
import androidx.preference.SwitchPreferenceCompat;
import androidx.window.extensions.core.util.function.Consumer;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.search.ui.setting.CategoryPreferenceFragment;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.honeypots.appscreen.presentation.CleanUpPageConfirmDialog;
import com.sec.android.app.launcher.R;
import java.io.Serializable;
import java.lang.ref.WeakReference;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements a, Consumer, e2, s2.i, w3.m, wh.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2605e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f2606h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f2607i;

    public /* synthetic */ g(int i6, Object obj, Object obj2) {
        this.f2605e = i6;
        this.f2606h = obj;
        this.f2607i = obj2;
    }

    @Override // w3.m
    public final void a(View view, float f10) {
        fd.k kVar = (fd.k) this.f2606h;
        fd.j jVar = (fd.j) this.f2607i;
        gi.k.m(kVar, "this$0");
        gi.k.m(jVar, "$animInfo");
        float width = ((kVar.f11084i.getWidth() - kVar.f11082e.n().getWidth()) - jVar.f11078h) * f10;
        if (!kVar.f11086k) {
            width = -width;
        }
        view.setTranslationX(width);
    }

    @Override // androidx.window.extensions.core.util.function.Consumer
    public final void accept(Object obj) {
        y3.l lVar = (y3.l) this.f2606h;
        y3.i iVar = (y3.i) this.f2607i;
        List list = (List) obj;
        gi.k.m(lVar, "$embeddingCallback");
        gi.k.m(iVar, "this$0");
        gi.k.l(list, "splitInfoList");
        lVar.a(iVar.f25929b.a(list));
    }

    @Override // s2.i
    public final boolean c(Preference preference, Serializable serializable) {
        CategoryPreferenceFragment categoryPreferenceFragment = (CategoryPreferenceFragment) this.f2606h;
        SwitchPreferenceCompat switchPreferenceCompat = (SwitchPreferenceCompat) this.f2607i;
        int i6 = CategoryPreferenceFragment.G;
        gi.k.m(categoryPreferenceFragment, "this$0");
        gi.k.m(switchPreferenceCompat, "$it");
        gi.k.m(preference, "<anonymous parameter 0>");
        if (serializable instanceof Boolean) {
            Boolean bool = (Boolean) serializable;
            boolean zBooleanValue = bool.booleanValue();
            int iA0 = categoryPreferenceFragment.t().a0();
            for (int i10 = 0; i10 < iA0; i10++) {
                Preference preferenceZ = categoryPreferenceFragment.t().Z(i10);
                gi.k.l(preferenceZ, "prefsCategoryApps.getPreference(i)");
                if ((preferenceZ instanceof SwitchPreferenceCompat) && preferenceZ.n()) {
                    SwitchPreferenceCompat switchPreferenceCompat2 = (SwitchPreferenceCompat) preferenceZ;
                    if (!switchPreferenceCompat2.f2984s.equals("pref_search_locations") && switchPreferenceCompat2.f3071d0 != zBooleanValue) {
                        if (zBooleanValue && gi.k.d(switchPreferenceCompat2.f2984s, "WEB_SEARCH")) {
                            androidx.fragment.app.d0 d0VarRequireActivity = categoryPreferenceFragment.requireActivity();
                            gi.k.l(d0VarRequireActivity, "requireActivity()");
                            aa.p.c(d0VarRequireActivity, new a2.c(14, switchPreferenceCompat2, categoryPreferenceFragment), f9.y1.f10797s);
                        } else {
                            switchPreferenceCompat2.X(zBooleanValue);
                            f9.p1 p1VarU = categoryPreferenceFragment.u();
                            String str = switchPreferenceCompat2.f2984s;
                            gi.k.l(str, "preference.key");
                            p1VarU.setSearchableEnable(str, zBooleanValue);
                        }
                    }
                }
            }
            i9.c cVar = i9.c.f14208e;
            boolean zBooleanValue2 = bool.booleanValue();
            cVar.getClass();
            i9.c.e(SALogging.Constants.Screen.WIDGET_EXPANDED_LIST, zBooleanValue2 ? 1 : 0, "all_apps");
        }
        categoryPreferenceFragment.x(switchPreferenceCompat);
        return false;
    }

    @Override // androidx.appcompat.widget.e2
    public final boolean onMenuItemClick(MenuItem menuItem) {
        oa.q qVar;
        oa.s sVar;
        View root;
        int i6 = this.f2605e;
        View root2 = null;
        Object obj = this.f2607i;
        Object obj2 = this.f2606h;
        switch (i6) {
            case 3:
                s9.i0 i0Var = (s9.i0) obj2;
                String str = (String) obj;
                gi.k.m(i0Var, "this$0");
                gi.k.m(str, "$informantKey");
                Context context = i0Var.f22180e;
                gi.k.m(context, "context");
                SharedPreferences.Editor editorEdit = context.getSharedPreferences("pref_search_locations", 0).edit();
                gi.k.l(editorEdit, "context.getSharedPrefere…)\n                .edit()");
                editorEdit.putBoolean(str, false);
                editorEdit.apply();
                i0Var.f22183j.setSearchableEnable(str, false);
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new s9.f0(i0Var, str, null), 3, null);
                i9.c.f14208e.f("312", str);
                break;
            default:
                f2 f2Var = (f2) obj2;
                ra.g0 g0Var = (ra.g0) obj;
                gi.k.m(f2Var, "$this_apply");
                gi.k.m(g0Var, "this$0");
                f2Var.a();
                int itemId = menuItem.getItemId();
                if (itemId != R.id.options_menu_sort) {
                    if (itemId != R.id.options_menu_clean_up_pages) {
                        if (itemId == R.id.options_menu_settings) {
                            Intent intent = new Intent();
                            intent.setClassName(g0Var.getContext(), ComponentConstants.HOMESCREEN_SETTING_CLASS);
                            intent.addFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
                            g0Var.getContext().startActivity(intent);
                            g0Var.getHoneyScreenManager().setPreviousState(g0Var.f21494r);
                            g0Var.f().b(SALogging.Constants.Screen.APPS_PAGE, SALogging.Constants.Event.APPS_SETTINGS, "1");
                        } else if (itemId == R.id.options_menu_discover_settings && Rune.Companion.getAPPS_SUPPORT_DISCOVER_TAB()) {
                            PackageUtils.INSTANCE.startDiscoverSettingsActivity(g0Var.getContext());
                        }
                    } else if ((g0Var.getContext() instanceof Activity) && g0Var.getContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getBoolean("CleanUpPageAlert", true)) {
                        Context context2 = g0Var.getContext();
                        gi.k.k(context2, "null cannot be cast to non-null type android.app.Activity");
                        ra.s sVar2 = new ra.s(g0Var, 2);
                        um.c cVar = CleanUpPageConfirmDialog.f6718e;
                        FragmentTransaction fragmentTransactionBeginTransaction = ((Activity) context2).getFragmentManager().beginTransaction();
                        CleanUpPageConfirmDialog cleanUpPageConfirmDialog = new CleanUpPageConfirmDialog();
                        fragmentTransactionBeginTransaction.add(cleanUpPageConfirmDialog, "CleanUpPageConfirmDialog");
                        fragmentTransactionBeginTransaction.commitAllowingStateLoss();
                        CleanUpPageConfirmDialog.f6718e = sVar2;
                        CleanUpPageConfirmDialog.f6719h = new WeakReference(cleanUpPageConfirmDialog);
                        ta.d dVarF = g0Var.f();
                        SettingsKey settingsKey = ta.d.f22951e;
                        dVarF.b(SALogging.Constants.Screen.APPS_PAGE, SALogging.Constants.Event.APPS_CLEAN_UP_PAGES, "");
                    } else {
                        BuildersKt__Builders_commonKt.launch$default(g0Var.getHoneyPotScope(), null, null, new ra.c0(g0Var, null), 3, null);
                        ta.d dVarF2 = g0Var.f();
                        SettingsKey settingsKey2 = ta.d.f22951e;
                        dVarF2.b(SALogging.Constants.Screen.APPS_PAGE, SALogging.Constants.Event.APPS_CLEAN_UP_PAGES, "");
                    }
                } else if (((oa.e) DataBindingUtil.getBinding(g0Var.getView())) != null) {
                    oa.c cVar2 = g0Var.F;
                    if (cVar2 == null || (sVar = cVar2.f18773h) == null || (root = sVar.getRoot()) == null) {
                        oa.a aVar = g0Var.G;
                        if (aVar != null && (qVar = aVar.f18764j) != null) {
                            root2 = qVar.getRoot();
                        }
                    } else {
                        root2 = root;
                    }
                    if (root2 != null) {
                        g0Var.c(root2);
                    }
                }
                break;
        }
        return true;
    }
}
