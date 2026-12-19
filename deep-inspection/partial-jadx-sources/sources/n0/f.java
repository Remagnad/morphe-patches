package n0;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Bundle;
import android.provider.Settings;
import android.util.Log;
import android.view.MenuItem;
import android.widget.Toast;
import androidx.appcompat.widget.d2;
import androidx.appcompat.widget.e2;
import androidx.appcompat.widget.f2;
import androidx.preference.Preference;
import com.android.quickstep.RecentsSettingsFragment;
import com.android.systemui.shared.launcher.RemoteCallbackCompat;
import com.android.systemui.shared.launcher.ViewTreeObserverWrapper;
import com.google.api.client.http.HttpRequest;
import com.google.api.client.http.HttpRequestInitializer;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.search.ui.setting.CategoryPreferenceFragment;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.taskbar.TaskbarControllerImpl;
import com.honeyspace.ui.common.util.PackageUtils;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.EdgeScreenSettingsMainFragment;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.ColorSelectorPreference;
import com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider;
import com.sec.android.app.launcher.R;
import com.sec.android.app.launcher.apppicker.AppPickerActivity;
import com.sec.android.app.launcher.search.SearchActivity;
import f9.k2;
import g9.k3;
import java.io.Serializable;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import ra.g0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f implements s2.i, z0.d, HttpRequestInitializer, ViewTreeObserverWrapper.OnComputeInsetsListener, d2, e2, RemoteCallbackCompat.OnResultListener, androidx.activity.result.b, qj.d, androidx.picker3.widget.k {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17988e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f17989h;

    public /* synthetic */ f(int i6, Object obj) {
        this.f17988e = i6;
        this.f17989h = obj;
    }

    @Override // androidx.appcompat.widget.d2
    public final void a() {
        g0 g0Var = (g0) this.f17989h;
        gi.k.m(g0Var, "this$0");
        if (g0Var.f21499x != null) {
            g0Var.g().C = false;
        }
        g0Var.f21499x = null;
    }

    @Override // androidx.activity.result.b
    public final void b(Object obj) {
        int i6 = this.f17988e;
        Object obj2 = this.f17989h;
        switch (i6) {
            case 13:
                oj.k kVar = (oj.k) obj2;
                androidx.activity.result.a aVar = (androidx.activity.result.a) obj;
                gi.k.m(kVar, "this$0");
                LogTagBuildersKt.info(kVar, "Activity Result: code = " + aVar.f672e);
                kVar.f19467v.invoke(aVar);
                break;
            case 18:
                qk.c cVar = (qk.c) obj2;
                androidx.activity.result.a aVar2 = (androidx.activity.result.a) obj;
                bn.o[] oVarArr = qk.c.f20978u;
                gi.k.m(cVar, "this$0");
                LogTagBuildersKt.info(cVar, "Activity Result: code = " + aVar2.f672e);
                cVar.f20992t.invoke(aVar2);
                break;
            case 19:
                AppPickerActivity.h((AppPickerActivity) obj2, (androidx.activity.result.a) obj);
                break;
            default:
                SearchActivity searchActivity = (SearchActivity) obj2;
                androidx.activity.result.a aVar3 = (androidx.activity.result.a) obj;
                int i10 = SearchActivity.f8179t;
                gi.k.m(searchActivity, "this$0");
                Log.i(searchActivity.f8180j, "searchLauncher: result=" + aVar3);
                um.c cVar2 = searchActivity.f8183m;
                if (cVar2 != null) {
                    cVar2.invoke(aVar3);
                }
                break;
        }
    }

    @Override // s2.i
    public final boolean c(Preference preference, Serializable serializable) {
        ContentResolver contentResolver;
        SharedPreferences sharedPreferences;
        SharedPreferences.Editor editorEdit;
        int i6 = this.f17988e;
        Object obj = this.f17989h;
        switch (i6) {
            case 1:
                RecentsSettingsFragment recentsSettingsFragment = (RecentsSettingsFragment) obj;
                int i10 = RecentsSettingsFragment.A;
                gi.k.m(recentsSettingsFragment, "this$0");
                gi.k.m(preference, "<anonymous parameter 0>");
                Context context = recentsSettingsFragment.getContext();
                if (context != null && (sharedPreferences = context.getSharedPreferences(BnrUtils.RECENTS_SHARED_PREF_KEY, 0)) != null && (editorEdit = sharedPreferences.edit()) != null) {
                    gi.k.k(serializable, "null cannot be cast to non-null type kotlin.Boolean");
                    SharedPreferences.Editor editorPutBoolean = editorEdit.putBoolean(PreferenceDataSource.Constants.KEY_SUGGESTED_APPS, ((Boolean) serializable).booleanValue());
                    if (editorPutBoolean != null) {
                        editorPutBoolean.apply();
                    }
                }
                gi.k.k(serializable, "null cannot be cast to non-null type kotlin.Boolean");
                Boolean bool = (Boolean) serializable;
                boolean zBooleanValue = bool.booleanValue();
                Context context2 = recentsSettingsFragment.getContext();
                if (zBooleanValue != Settings.Secure.getInt(context2 != null ? context2.getContentResolver() : null, "task_changer_key_suggested_apps", zBooleanValue ? 1 : 0)) {
                    Context context3 = recentsSettingsFragment.getContext();
                    Settings.Secure.putInt(context3 != null ? context3.getContentResolver() : null, "task_changer_key_suggested_apps", zBooleanValue ? 1 : 0);
                    Context context4 = recentsSettingsFragment.getContext();
                    if (context4 != null && (contentResolver = context4.getContentResolver()) != null) {
                        contentResolver.notifyChange(Uri.parse("content://settings/secure/task_changer_key_suggested_apps"), null);
                    }
                }
                if (serializable instanceof Boolean) {
                    Context contextRequireContext = recentsSettingsFragment.requireContext();
                    gi.k.l(contextRequireContext, "requireContext()");
                    Object[] objArr = {Integer.valueOf(bool.booleanValue() ? 1 : 0)};
                    tf.d dVar = new tf.d(contextRequireContext);
                    tf.a aVar = new tf.a();
                    aVar.f23049a = "Suggested apps setting";
                    aVar.f23050b = objArr;
                    tf.d.a(dVar, aVar);
                }
                return true;
            case 4:
                CategoryPreferenceFragment categoryPreferenceFragment = (CategoryPreferenceFragment) obj;
                int i11 = CategoryPreferenceFragment.G;
                gi.k.m(categoryPreferenceFragment, "this$0");
                gi.k.m(preference, "preference");
                gi.k.k(serializable, "null cannot be cast to non-null type kotlin.Boolean");
                Boolean bool2 = (Boolean) serializable;
                if (bool2.booleanValue()) {
                    if (categoryPreferenceFragment.v().a() && categoryPreferenceFragment.v().f10608a.getSharedPreferences("pref_default", 0).getBoolean("key_oem_pregrant_confirmed", false)) {
                        final ca.m mVar = categoryPreferenceFragment.searchBranchManager;
                        if (mVar == null) {
                            gi.k.Z("searchBranchManager");
                            throw null;
                        }
                        LogTagBuildersKt.info(mVar, "verifyIfBranchServiceIsDisabled");
                        String str = (String) mVar.f4328h.getValue();
                        if (str != null) {
                            fm.m.a(str, new fm.p() { // from class: ca.l

                                /* JADX INFO: renamed from: h, reason: collision with root package name */
                                public final /* synthetic */ boolean f4326h = true;

                                @Override // fm.p
                                public final void a(sh.d dVar2) {
                                    m mVar2 = mVar;
                                    gi.k.m(mVar2, "this$0");
                                    boolean z2 = dVar2.f22559b;
                                    StringBuilder sb2 = new StringBuilder("is branch key enabled : ");
                                    sb2.append(z2);
                                    sb2.append(", updatePref: ");
                                    boolean z3 = this.f4326h;
                                    sb2.append(z3);
                                    LogTagBuildersKt.info(mVar2, sb2.toString());
                                    if (!dVar2.f22559b && z3) {
                                        k2 k2Var = new k2(mVar2.f4327e);
                                        k2Var.f10608a.getSharedPreferences("pref_default", 0).edit().putBoolean("branch_key_feature_disabled_state", true).commit();
                                        k2Var.b(false);
                                    }
                                }
                            });
                        }
                    }
                    categoryPreferenceFragment.s().X(false);
                    Context context5 = categoryPreferenceFragment.getContext();
                    if (context5 != null) {
                        AlertDialog alertDialogQ = k9.c.q(context5, new androidx.compose.ui.platform.e(25, categoryPreferenceFragment), new r9.b(2, categoryPreferenceFragment));
                        if (alertDialogQ != null) {
                            alertDialogQ.show();
                        }
                        i9.c.f14208e.i(SALogging.Constants.Event.NAVIGATE_PAGE, "TNC_AGREE");
                    }
                } else {
                    categoryPreferenceFragment.s().X(false);
                    categoryPreferenceFragment.v().b(false);
                    categoryPreferenceFragment.u().setSearchableEnable("BRANCH", false);
                }
                boolean zBooleanValue2 = bool2.booleanValue();
                i9.c cVar = i9.c.f14208e;
                String str2 = preference.f2984s;
                gi.k.l(str2, "preference.key");
                cVar.getClass();
                i9.c.e(SALogging.Constants.Screen.WIDGET_EXPANDED_LIST, zBooleanValue2 ? 1 : 0, str2);
                return false;
            default:
                EdgeScreenSettingsMainFragment edgeScreenSettingsMainFragment = (EdgeScreenSettingsMainFragment) obj;
                int i12 = EdgeScreenSettingsMainFragment.S;
                edgeScreenSettingsMainFragment.getClass();
                edgeScreenSettingsMainFragment.P = Integer.parseInt((String) serializable);
                edgeScreenSettingsMainFragment.q();
                Context context6 = edgeScreenSettingsMainFragment.f7938x;
                int i13 = edgeScreenSettingsMainFragment.P;
                oc.a.r().getClass();
                oc.a.D(context6, "Edge.SettingProviderUtils", "setEdgeShowScreen showScreen : " + i13);
                ContentValues contentValues = new ContentValues();
                contentValues.put("edge_show_screen_key", Integer.valueOf(i13));
                context6.getContentResolver().insert(EdgeSettingProvider.f8078s, contentValues);
                return true;
        }
    }

    public final void d(String str, sh.c cVar) {
        wh.b bVar = (wh.b) this.f17989h;
        int i6 = wh.b.f25042o;
        bVar.getClass();
        androidx.emoji2.text.l lVar = new androidx.emoji2.text.l(bVar, str, 8, cVar);
        tm.a.R("CommandView", "ViewHolderListener: click command");
        y0.g gVar = bVar.f25049m;
        gVar.removeMessages(1);
        gVar.removeMessages(0);
        gVar.sendMessageDelayed(gVar.obtainMessage(0, lVar), 200L);
    }

    public final void e(int i6) {
        ColorSelectorPreference colorSelectorPreference = (ColorSelectorPreference) this.f17989h;
        colorSelectorPreference.getClass();
        Log.i("Edge.ColorSelectorPreference", "Color changed Listener");
        colorSelectorPreference.f7982i0 = Integer.valueOf(i6);
        ((qj.e) colorSelectorPreference.f7983j0).c(i6, false);
    }

    @Override // com.google.api.client.http.HttpRequestInitializer
    public final void initialize(HttpRequest httpRequest) {
        k3 k3Var = (k3) this.f17989h;
        gi.k.m(k3Var, "this$0");
        int i6 = k3Var.f11834l;
        httpRequest.setReadTimeout(i6);
        httpRequest.setConnectTimeout(i6);
    }

    @Override // com.android.systemui.shared.launcher.ViewTreeObserverWrapper.OnComputeInsetsListener
    public final void onComputeInsets(ViewTreeObserverWrapper.InsetsInfo insetsInfo) {
        TaskbarControllerImpl.taskbarInsetsComputer$lambda$1((TaskbarControllerImpl) this.f17989h, insetsInfo);
    }

    @Override // androidx.appcompat.widget.e2
    public final boolean onMenuItemClick(MenuItem menuItem) {
        int i6 = this.f17988e;
        Object obj = this.f17989h;
        switch (i6) {
            case 7:
                xb.a aVar = (xb.a) obj;
                gi.k.m(aVar, "this$0");
                gi.k.m(menuItem, ParserConstants.TAG_ITEM);
                int itemId = menuItem.getItemId();
                if (itemId == R.id.context_menu_edit) {
                    HoneyScreenManager honeyScreenManager = aVar.honeyScreenManager;
                    if (honeyScreenManager != null) {
                        honeyScreenManager.gotoScreen(HomeScreen.Edit.INSTANCE);
                        return true;
                    }
                    gi.k.Z("honeyScreenManager");
                    throw null;
                }
                Context context = aVar.f25289e;
                if (itemId != R.id.context_menu_wallpapers) {
                    if (itemId == R.id.context_menu_widgets) {
                        um.c cVar = aVar.f25293k;
                        if (cVar != null) {
                            cVar.invoke(HomeScreen.WidgetList.INSTANCE);
                            return true;
                        }
                        gi.k.Z("showWidgetList");
                        throw null;
                    }
                    if (itemId != R.id.context_menu_settings) {
                        return false;
                    }
                    gi.k.k(context, "null cannot be cast to non-null type android.app.Activity");
                    Intent intent = new Intent();
                    intent.setClassName(context, ComponentConstants.HOMESCREEN_SETTING_CLASS);
                    intent.addFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
                    ((Activity) context).startActivity(intent);
                    return true;
                }
                if (!PackageUtils.INSTANCE.isPackageExist(context, "com.samsung.android.app.dressroom")) {
                    return true;
                }
                gi.k.k(context, "null cannot be cast to non-null type android.app.Activity");
                Activity activity = (Activity) context;
                Intent intent2 = new Intent("com.samsung.intent.action.WALLPAPER_SETTING");
                intent2.addFlags(268468224);
                try {
                    activity.startActivityForResult(intent2, 10);
                    return true;
                } catch (ActivityNotFoundException unused) {
                    Toast.makeText(activity, R.string.activity_not_found, 0).show();
                    return true;
                } catch (SecurityException unused2) {
                    Toast.makeText(activity, R.string.activity_not_found, 0).show();
                    LogTagBuildersKt.errorInfo(aVar, "Launcher does not have the permission to launch " + intent2 + ". Make sure to create a MAIN intent-filter for the corresponding activity or use the exported attribute for this activity.");
                    return true;
                }
            default:
                vc.i iVar = (vc.i) obj;
                gi.k.m(iVar, "this$0");
                f2 f2Var = iVar.f24462o;
                if (f2Var == null) {
                    gi.k.Z("popupMenu");
                    throw null;
                }
                f2Var.a();
                if (menuItem.getItemId() == R.id.menu_settings) {
                    Intent className = new Intent().setClassName(iVar.getContext(), "com.android.quickstep.RecentsSettingsActivity");
                    gi.k.l(className, "Intent().setClassName(co…ASS_NAME_RECENTS_SETTING)");
                    className.addFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
                    iVar.getContext().startActivity(className);
                    Context context2 = iVar.getContext();
                    gi.k.m(context2, "context");
                    tf.d dVar = new tf.d(context2);
                    tf.a aVar2 = new tf.a();
                    aVar2.f23049a = "More Settings";
                    tf.d.a(dVar, aVar2);
                }
                return true;
        }
    }

    @Override // com.android.systemui.shared.launcher.RemoteCallbackCompat.OnResultListener
    public final void onResult(Bundle bundle) {
        ue.i iVar = (ue.i) this.f17989h;
        gi.k.m(iVar, "this$0");
        BuildersKt__Builders_commonKt.launch$default(iVar.f23866e, null, null, new ue.g(iVar, null), 3, null);
    }
}
