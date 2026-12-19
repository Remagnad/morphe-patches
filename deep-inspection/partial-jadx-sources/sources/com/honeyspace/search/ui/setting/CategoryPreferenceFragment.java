package com.honeyspace.search.ui.setting;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.UserHandle;
import android.text.TextUtils;
import android.util.Log;
import android.view.ContextThemeWrapper;
import androidx.picker.widget.g;
import androidx.preference.Preference;
import androidx.preference.PreferenceCategory;
import androidx.preference.SwitchPreference;
import androidx.preference.SwitchPreferenceCompat;
import ca.b;
import ca.c;
import ca.e;
import ca.f;
import ca.m;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.search.ui.setting.CategoryPreferenceFragment;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.AndroidEntryPoint;
import f9.c1;
import f9.k2;
import f9.p1;
import gi.k;
import java.util.ArrayList;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import mm.n;
import s2.j;
import s2.z;
import v0.a;
import x4.i;

/* JADX INFO: loaded from: classes.dex */
@AndroidEntryPoint
public final class CategoryPreferenceFragment extends Hilt_CategoryPreferenceFragment {
    public static final /* synthetic */ int G = 0;
    public SwitchPreference D;
    public PreferenceCategory E;

    @Inject
    public HoneySystemSource honeySystemSource;

    @Inject
    public m searchBranchManager;

    @Inject
    public p1 searchableManager;

    @Inject
    public k2 sharedPreferenceManager;
    public final String C = "CategoryPreferenceFragment";
    public final a F = new a(1);

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object q(CategoryPreferenceFragment categoryPreferenceFragment, ContextThemeWrapper contextThemeWrapper, c1 c1Var, Continuation continuation) {
        b bVar;
        categoryPreferenceFragment.getClass();
        if (continuation instanceof b) {
            bVar = (b) continuation;
            int i6 = bVar.f4289j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                bVar.f4289j = i6 - Integer.MIN_VALUE;
            } else {
                bVar = new b(categoryPreferenceFragment, continuation);
            }
        } else {
            bVar = new b(categoryPreferenceFragment, continuation);
        }
        Object obj = bVar.f4287h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = bVar.f4289j;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            SwitchPreferenceCompat switchPreferenceCompat = bVar.f4286e;
            uh.a.l0(obj);
            return switchPreferenceCompat;
        }
        uh.a.l0(obj);
        SwitchPreferenceCompat switchPreferenceCompat2 = new SwitchPreferenceCompat(contextThemeWrapper);
        bVar.f4286e = switchPreferenceCompat2;
        bVar.f4289j = 1;
        return categoryPreferenceFragment.w(switchPreferenceCompat2, c1Var, bVar) == coroutine_suspended ? coroutine_suspended : switchPreferenceCompat2;
    }

    @Override // androidx.preference.PreferenceFragmentCompat
    public final void l(String str) {
        n(R.xml.settings_search_locations, str);
        z zVar = this.f3024h;
        zVar.f21921f = "pref_search_locations";
        zVar.f21918c = null;
        Preference preferenceY = zVar.f21922g.Y("pref_category_apps");
        k.j(preferenceY);
        this.E = (PreferenceCategory) preferenceY;
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(getContext(), R.style.PreferenceThemeOverlay);
        PreferenceCategory preferenceCategoryT = t();
        SwitchPreferenceCompat switchPreferenceCompat = new SwitchPreferenceCompat(contextThemeWrapper);
        switchPreferenceCompat.R(R.string.search_settings_apps_to_search_in_all_apps);
        switchPreferenceCompat.F(3);
        switchPreferenceCompat.K("all_apps");
        switchPreferenceCompat.f2976k = new g(4, this, switchPreferenceCompat);
        preferenceCategoryT.X(switchPreferenceCompat);
        ArrayList arrayList = new ArrayList();
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new e(this, new kotlin.jvm.internal.z(), arrayList, contextThemeWrapper, null), 3, null);
    }

    /* JADX WARN: Code duplicated, block: B:55:0x0121 A[Catch: Exception -> 0x0148, TryCatch #0 {Exception -> 0x0148, blocks: (B:13:0x0042, B:53:0x011d, B:55:0x0121, B:57:0x0138, B:59:0x013e, B:85:0x01a6, B:87:0x01b2, B:18:0x0058, B:37:0x00bb, B:39:0x00bf, B:41:0x00d6, B:43:0x00dc, B:45:0x00e4, B:47:0x00e8, B:49:0x00f0, B:64:0x014b, B:65:0x014f, B:66:0x0150, B:67:0x0154, B:26:0x007b, B:31:0x008d, B:33:0x0091, B:68:0x0155, B:69:0x0159, B:70:0x015a, B:76:0x016d, B:78:0x0182, B:81:0x0199), top: B:91:0x0034 }] */
    /* JADX WARN: Code duplicated, block: B:57:0x0138 A[Catch: Exception -> 0x0148, TryCatch #0 {Exception -> 0x0148, blocks: (B:13:0x0042, B:53:0x011d, B:55:0x0121, B:57:0x0138, B:59:0x013e, B:85:0x01a6, B:87:0x01b2, B:18:0x0058, B:37:0x00bb, B:39:0x00bf, B:41:0x00d6, B:43:0x00dc, B:45:0x00e4, B:47:0x00e8, B:49:0x00f0, B:64:0x014b, B:65:0x014f, B:66:0x0150, B:67:0x0154, B:26:0x007b, B:31:0x008d, B:33:0x0091, B:68:0x0155, B:69:0x0159, B:70:0x015a, B:76:0x016d, B:78:0x0182, B:81:0x0199), top: B:91:0x0034 }] */
    /* JADX WARN: Code duplicated, block: B:58:0x013d  */
    /* JADX WARN: Code duplicated, block: B:61:0x0146  */
    /* JADX WARN: Code duplicated, block: B:7:0x001f  */
    /* JADX WARN: Code duplicated, block: B:85:0x01a6 A[Catch: Exception -> 0x0148, TryCatch #0 {Exception -> 0x0148, blocks: (B:13:0x0042, B:53:0x011d, B:55:0x0121, B:57:0x0138, B:59:0x013e, B:85:0x01a6, B:87:0x01b2, B:18:0x0058, B:37:0x00bb, B:39:0x00bf, B:41:0x00d6, B:43:0x00dc, B:45:0x00e4, B:47:0x00e8, B:49:0x00f0, B:64:0x014b, B:65:0x014f, B:66:0x0150, B:67:0x0154, B:26:0x007b, B:31:0x008d, B:33:0x0091, B:68:0x0155, B:69:0x0159, B:70:0x015a, B:76:0x016d, B:78:0x0182, B:81:0x0199), top: B:91:0x0034 }] */
    /* JADX WARN: Code duplicated, block: B:86:0x01b1  */
    /* JADX WARN: Instruction removed from duplicated block: B:55:0x0121, please report this as an issue */
    public final Object r(c1 c1Var, Continuation continuation) {
        c cVar;
        PackageManager packageManager;
        ComponentName componentNameD;
        c1 c1Var2;
        PackageManager packageManager2;
        CategoryPreferenceFragment categoryPreferenceFragment;
        ComponentName componentName;
        Drawable drawableSemGetApplicationIconForIconTray;
        IconAndLabel iconAndLabel;
        Context context;
        Resources resources;
        CategoryPreferenceFragment categoryPreferenceFragment2 = this;
        if (continuation instanceof c) {
            cVar = (c) continuation;
            int i6 = cVar.f4296m;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                cVar.f4296m = i6 - Integer.MIN_VALUE;
            } else {
                cVar = new c(categoryPreferenceFragment2, continuation);
            }
        } else {
            cVar = new c(categoryPreferenceFragment2, continuation);
        }
        Object appIconAndLabel = cVar.f4294k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = cVar.f4296m;
        boolean z2 = true;
        try {
            if (i10 != 0) {
                if (i10 == 1) {
                    ComponentName componentName2 = cVar.f4293j;
                    packageManager2 = cVar.f4292i;
                    c1 c1Var3 = cVar.f4291h;
                    CategoryPreferenceFragment categoryPreferenceFragment3 = cVar.f4290e;
                    uh.a.l0(appIconAndLabel);
                    c1Var2 = c1Var3;
                    componentNameD = componentName2;
                    categoryPreferenceFragment2 = categoryPreferenceFragment3;
                } else {
                    if (i10 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    componentName = cVar.f4293j;
                    packageManager2 = cVar.f4292i;
                    c1 c1Var4 = cVar.f4291h;
                    categoryPreferenceFragment = cVar.f4290e;
                    uh.a.l0(appIconAndLabel);
                    c1Var2 = c1Var4;
                }
                iconAndLabel = (IconAndLabel) appIconAndLabel;
                if (iconAndLabel != null) {
                    Log.i("getAppIcon", "second honey cn: " + componentName);
                    context = categoryPreferenceFragment.getContext();
                    if (context != null) {
                        resources = context.getResources();
                    } else {
                        resources = null;
                    }
                    return new BitmapDrawable(resources, iconAndLabel.getIcon());
                }
                packageManager = packageManager2;
                if (packageManager != null) {
                    drawableSemGetApplicationIconForIconTray = packageManager.semGetApplicationIconForIconTray(c1Var2.g(), 48);
                } else {
                    drawableSemGetApplicationIconForIconTray = null;
                }
                Log.i("getAppIcon", "pm application : " + c1Var2.g());
                return drawableSemGetApplicationIconForIconTray;
            }
            uh.a.l0(appIconAndLabel);
            Context context2 = getContext();
            packageManager = context2 != null ? context2.getPackageManager() : null;
            int iSemGetMyUserId = UserHandle.semGetMyUserId();
            componentNameD = c1Var.d();
            if (componentNameD != null) {
                String packageName = componentNameD.getPackageName();
                k.l(packageName, "componentName.packageName");
                if (packageName.length() > 0) {
                    HoneySystemSource honeySystemSource = categoryPreferenceFragment2.honeySystemSource;
                    if (honeySystemSource == null) {
                        k.Z("honeySystemSource");
                        throw null;
                    }
                    IconSource iconSource = honeySystemSource.getIconSource();
                    UserHandle userHandleForUid = UserHandle.getUserHandleForUid(iSemGetMyUserId);
                    k.l(userHandleForUid, "getUserHandleForUid(userId)");
                    ComponentKey componentKey = new ComponentKey(componentNameD, userHandleForUid);
                    cVar.f4290e = categoryPreferenceFragment2;
                    c1Var2 = c1Var;
                    cVar.f4291h = c1Var2;
                    cVar.f4292i = packageManager;
                    cVar.f4293j = componentNameD;
                    cVar.f4296m = 1;
                    Object appIconAndLabel2 = iconSource.getAppIconAndLabel(componentKey, cVar);
                    if (appIconAndLabel2 == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    packageManager2 = packageManager;
                    appIconAndLabel = appIconAndLabel2;
                }
                if (packageManager != null) {
                    drawableSemGetApplicationIconForIconTray = packageManager.semGetApplicationIconForIconTray(c1Var2.g(), 48);
                } else {
                    drawableSemGetApplicationIconForIconTray = null;
                }
                Log.i("getAppIcon", "pm application : " + c1Var2.g());
                return drawableSemGetApplicationIconForIconTray;
            }
            c1Var2 = c1Var;
            if (c1Var.a().length() <= 0) {
                z2 = false;
            }
            if (z2) {
                Drawable drawableSemGetActivityIconForIconTray = packageManager != null ? packageManager.semGetActivityIconForIconTray(new ComponentName(c1Var.g(), c1Var.a()), 48) : null;
                Log.i("getAppIcon", "pm activity : " + c1Var.g());
                if (drawableSemGetActivityIconForIconTray == null || packageManager == null) {
                    return null;
                }
                return packageManager.getUserBadgedIcon(drawableSemGetActivityIconForIconTray, UserHandle.semOf(iSemGetMyUserId));
            }
            if (packageManager != null) {
                drawableSemGetApplicationIconForIconTray = packageManager.semGetApplicationIconForIconTray(c1Var2.g(), 48);
            } else {
                drawableSemGetApplicationIconForIconTray = null;
            }
            Log.i("getAppIcon", "pm application : " + c1Var2.g());
            return drawableSemGetApplicationIconForIconTray;
            IconAndLabel iconAndLabel2 = (IconAndLabel) appIconAndLabel;
            if (iconAndLabel2 != null) {
                Log.i("getAppIcon", "first honey cn: " + componentNameD);
                Context context3 = categoryPreferenceFragment2.getContext();
                return new BitmapDrawable(context3 != null ? context3.getResources() : null, iconAndLabel2.getIcon());
            }
            HoneySystemSource honeySystemSource2 = categoryPreferenceFragment2.honeySystemSource;
            if (honeySystemSource2 == null) {
                k.Z("honeySystemSource");
                throw null;
            }
            IconSource iconSource2 = honeySystemSource2.getIconSource();
            HoneySystemSource honeySystemSource3 = categoryPreferenceFragment2.honeySystemSource;
            if (honeySystemSource3 == null) {
                k.Z("honeySystemSource");
                throw null;
            }
            IconSource iconSource3 = honeySystemSource3.getIconSource();
            String packageName2 = componentNameD.getPackageName();
            k.l(packageName2, "componentName.packageName");
            UserHandle userHandleForUid2 = UserHandle.getUserHandleForUid(0);
            k.l(userHandleForUid2, "getUserHandleForUid(0)");
            ComponentKey packageKey = iconSource3.getPackageKey(packageName2, userHandleForUid2);
            cVar.f4290e = categoryPreferenceFragment2;
            cVar.f4291h = c1Var2;
            cVar.f4292i = packageManager2;
            cVar.f4293j = componentNameD;
            cVar.f4296m = 2;
            appIconAndLabel = iconSource2.getAppIconAndLabel(packageKey, true, cVar);
            if (appIconAndLabel == coroutine_suspended) {
                return coroutine_suspended;
            }
            categoryPreferenceFragment = categoryPreferenceFragment2;
            componentName = componentNameD;
            iconAndLabel = (IconAndLabel) appIconAndLabel;
            if (iconAndLabel != null) {
                Log.i("getAppIcon", "second honey cn: " + componentName);
                context = categoryPreferenceFragment.getContext();
                if (context != null) {
                    resources = context.getResources();
                } else {
                    resources = null;
                }
                return new BitmapDrawable(resources, iconAndLabel.getIcon());
            }
            packageManager = packageManager2;
            if (packageManager != null) {
                drawableSemGetApplicationIconForIconTray = packageManager.semGetApplicationIconForIconTray(c1Var2.g(), 48);
            } else {
                drawableSemGetApplicationIconForIconTray = null;
            }
            Log.i("getAppIcon", "pm application : " + c1Var2.g());
            return drawableSemGetApplicationIconForIconTray;
        } catch (Exception e3) {
            Log.i("pm exception", e3.toString());
            return null;
        }
    }

    public final SwitchPreference s() {
        SwitchPreference switchPreference = this.D;
        if (switchPreference != null) {
            return switchPreference;
        }
        k.Z("placesPreference");
        throw null;
    }

    public final PreferenceCategory t() {
        PreferenceCategory preferenceCategory = this.E;
        if (preferenceCategory != null) {
            return preferenceCategory;
        }
        k.Z("prefsCategoryApps");
        throw null;
    }

    public final p1 u() {
        p1 p1Var = this.searchableManager;
        if (p1Var != null) {
            return p1Var;
        }
        k.Z("searchableManager");
        throw null;
    }

    public final k2 v() {
        k2 k2Var = this.sharedPreferenceManager;
        if (k2Var != null) {
            return k2Var;
        }
        k.Z("sharedPreferenceManager");
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0087  */
    /* JADX WARN: Code duplicated, block: B:28:0x008d  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object w(SwitchPreferenceCompat switchPreferenceCompat, c1 c1Var, Continuation continuation) {
        f fVar;
        Drawable drawable;
        final c1 c1Var2;
        SwitchPreferenceCompat switchPreferenceCompat2;
        Object obj;
        j iVar;
        if (continuation instanceof f) {
            fVar = (f) continuation;
            int i6 = fVar.f4316m;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                fVar.f4316m = i6 - Integer.MIN_VALUE;
            } else {
                fVar = new f(this, continuation);
            }
        } else {
            fVar = new f(this, continuation);
        }
        Object obj2 = fVar.f4314k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = fVar.f4316m;
        int i11 = 1;
        if (i10 == 0) {
            uh.a.l0(obj2);
            boolean zIsEmpty = TextUtils.isEmpty(c1Var.f10464a);
            String str = c1Var.f10464a;
            if (!zIsEmpty) {
                switchPreferenceCompat.f2979n = str.hashCode();
            }
            switchPreferenceCompat.K(str);
            switchPreferenceCompat.S(c1Var.f10470g);
            Drawable drawable2 = c1Var.f10471h;
            if (drawable2 == null) {
                fVar.f4310e = this;
                fVar.f4311h = switchPreferenceCompat;
                fVar.f4312i = c1Var;
                fVar.f4313j = switchPreferenceCompat;
                fVar.f4316m = 1;
                Object objR = r(c1Var, fVar);
                if (objR == coroutine_suspended) {
                    return coroutine_suspended;
                }
                obj = objR;
                c1Var2 = c1Var;
                switchPreferenceCompat2 = switchPreferenceCompat;
            } else {
                drawable = drawable2;
                c1Var2 = c1Var;
                switchPreferenceCompat2 = switchPreferenceCompat;
            }
            switchPreferenceCompat.J(drawable);
            this.getClass();
            if (k.d(c1Var2.f10464a, "WEB_SEARCH")) {
                iVar = new i(this, i11);
            } else {
                iVar = new j() { // from class: ca.a
                    @Override // s2.j
                    public final boolean d(Preference preference) {
                        int i12 = CategoryPreferenceFragment.G;
                        CategoryPreferenceFragment categoryPreferenceFragment = this.f4284e;
                        gi.k.m(categoryPreferenceFragment, "this$0");
                        c1 c1Var3 = c1Var2;
                        gi.k.m(c1Var3, "$data");
                        gi.k.m(preference, "it");
                        SwitchPreferenceCompat switchPreferenceCompat3 = (SwitchPreferenceCompat) preference;
                        boolean z2 = switchPreferenceCompat3.f3071d0;
                        i9.c cVar = i9.c.f14208e;
                        String str2 = preference.f2984s;
                        gi.k.l(str2, "preference.key");
                        cVar.getClass();
                        i9.c.e(SALogging.Constants.Screen.WIDGET_EXPANDED_LIST, z2 ? 1 : 0, str2);
                        boolean z3 = switchPreferenceCompat3.f3071d0;
                        categoryPreferenceFragment.x((SwitchPreferenceCompat) categoryPreferenceFragment.t().Y("all_apps"));
                        categoryPreferenceFragment.u().setSearchableEnable(c1Var3.f10464a, z3);
                        return true;
                    }
                };
            }
            switchPreferenceCompat2.f2977l = iVar;
            switchPreferenceCompat2.B = Boxing.boxBoolean(c1Var2.f10473j);
            return n.f17980a;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        SwitchPreferenceCompat switchPreferenceCompat3 = fVar.f4313j;
        c1 c1Var3 = fVar.f4312i;
        switchPreferenceCompat2 = fVar.f4311h;
        CategoryPreferenceFragment categoryPreferenceFragment = fVar.f4310e;
        uh.a.l0(obj2);
        switchPreferenceCompat = switchPreferenceCompat3;
        this = categoryPreferenceFragment;
        obj = obj2;
        c1Var2 = c1Var3;
        drawable = (Drawable) obj;
        switchPreferenceCompat.J(drawable);
        this.getClass();
        if (k.d(c1Var2.f10464a, "WEB_SEARCH")) {
            iVar = new i(this, i11);
        } else {
            iVar = new j() { // from class: ca.a
                @Override // s2.j
                public final boolean d(Preference preference) {
                    int i12 = CategoryPreferenceFragment.G;
                    CategoryPreferenceFragment categoryPreferenceFragment2 = this.f4284e;
                    gi.k.m(categoryPreferenceFragment2, "this$0");
                    c1 c1Var4 = c1Var2;
                    gi.k.m(c1Var4, "$data");
                    gi.k.m(preference, "it");
                    SwitchPreferenceCompat switchPreferenceCompat4 = (SwitchPreferenceCompat) preference;
                    boolean z2 = switchPreferenceCompat4.f3071d0;
                    i9.c cVar = i9.c.f14208e;
                    String str2 = preference.f2984s;
                    gi.k.l(str2, "preference.key");
                    cVar.getClass();
                    i9.c.e(SALogging.Constants.Screen.WIDGET_EXPANDED_LIST, z2 ? 1 : 0, str2);
                    boolean z3 = switchPreferenceCompat4.f3071d0;
                    categoryPreferenceFragment2.x((SwitchPreferenceCompat) categoryPreferenceFragment2.t().Y("all_apps"));
                    categoryPreferenceFragment2.u().setSearchableEnable(c1Var4.f10464a, z3);
                    return true;
                }
            };
        }
        switchPreferenceCompat2.f2977l = iVar;
        switchPreferenceCompat2.B = Boxing.boxBoolean(c1Var2.f10473j);
        return n.f17980a;
    }

    public final void x(SwitchPreferenceCompat switchPreferenceCompat) {
        if (switchPreferenceCompat == null) {
            return;
        }
        int iA0 = t().a0();
        boolean z2 = false;
        for (int i6 = 0; i6 < iA0; i6++) {
            Preference preferenceZ = t().Z(i6);
            k.l(preferenceZ, "prefsCategoryApps.getPreference(i)");
            if ((preferenceZ instanceof SwitchPreferenceCompat) && preferenceZ.n()) {
                SwitchPreferenceCompat switchPreferenceCompat2 = (SwitchPreferenceCompat) preferenceZ;
                if (!switchPreferenceCompat2.f2984s.equals("all_apps") && !switchPreferenceCompat2.f3071d0) {
                    switchPreferenceCompat.X(z2);
                }
            }
        }
        z2 = true;
        switchPreferenceCompat.X(z2);
    }
}
