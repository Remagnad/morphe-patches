package com.honeyspace.search.ui.setting;

import android.content.ActivityNotFoundException;
import android.content.ContextWrapper;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import androidx.preference.Preference;
import androidx.preference.PreferenceGroup;
import androidx.preference.SwitchPreferenceCompat;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.search.ui.honeypot.presentation.privacy.SearchPrivacyPolicyDetailsActivity;
import com.honeyspace.search.ui.setting.SettingsPreferenceFragment;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.samsung.android.rubin.sdk.RunestoneSDK;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.AndroidEntryPoint;
import f9.o;
import f9.p1;
import f9.t0;
import f9.u0;
import f9.y;
import gi.k;
import i9.c;
import java.io.Serializable;
import javax.inject.Inject;
import qh.a;
import s2.i;
import s2.j;

/* JADX INFO: loaded from: classes.dex */
@AndroidEntryPoint
public final class SettingsPreferenceFragment extends Hilt_SettingsPreferenceFragment implements j {
    public static final /* synthetic */ int F = 0;
    public final String C = "SettingsPreferenceFragment";
    public Preference D;
    public int E;

    @Inject
    public y historyManager;

    @Inject
    public u0 runeStoneManager;

    @Inject
    public p1 searchableManager;

    @Inject
    public t0 sharedPreferenceManager;

    @Inject
    public SettingsPreferenceFragment() {
    }

    @Override // s2.j
    public final boolean d(Preference preference) {
        k.m(preference, "preference");
        String str = preference.f2984s;
        if (str == null) {
            return false;
        }
        int iHashCode = str.hashCode();
        String str2 = this.C;
        if (iHashCode == -249966487) {
            if (!str.equals("key_customization_service")) {
                return false;
            }
            Intent intent = new Intent();
            intent.setAction("com.samsung.android.rubin.CS_SETTINGS");
            int i6 = this.E;
            if (i6 == 3 || i6 == 2) {
                intent.putExtra("targetPage", 2);
            } else {
                intent.putExtra("targetPage", 1);
            }
            intent.putExtra("uiPackageName", WidgetSearchProvider.LAUNCHER_PACKAGE);
            intent.putExtra(ParserConstants.ATTR_PACKAGE_NAME, WidgetSearchProvider.LAUNCHER_PACKAGE);
            try {
                c.f14208e.d("512");
                startActivity(intent);
                return false;
            } catch (ActivityNotFoundException unused) {
                Log.e(str2, "activity not found : intent = " + intent);
                return false;
            }
        }
        if (iHashCode == 641027407) {
            if (!str.equals("key_privacy_notice")) {
                return false;
            }
            startActivity(new Intent(getActivity(), (Class<?>) SearchPrivacyPolicyDetailsActivity.class));
            return false;
        }
        if (iHashCode != 1838199037 || !str.equals("key_contact_us") || !a.y((ContextWrapper) getContext())) {
            return false;
        }
        Intent intent2 = new Intent("android.intent.action.VIEW", Uri.parse("voc://view/contactUs"));
        intent2.putExtra(ParserConstants.ATTR_PACKAGE_NAME, "com.samsung.android.app.galaxyfinder");
        intent2.putExtra("appId", "8qlx97lj1g");
        intent2.putExtra("appName", "S Finder");
        intent2.putExtra("feedbackType", "ask");
        if (intent2.resolveActivity(requireContext().getPackageManager()) != null) {
            requireContext().startActivity(intent2);
        } else {
            Log.e(str2, "resolveActivity for contactUs is null");
        }
        c.f14208e.d("113");
        return false;
    }

    @Override // androidx.preference.PreferenceFragmentCompat
    public final void l(String str) {
        Preference preferenceA;
        Preference preferenceA2;
        SwitchPreferenceCompat switchPreferenceCompat;
        n(R.xml.settings_layout, str);
        SwitchPreferenceCompat switchPreferenceCompat2 = (SwitchPreferenceCompat) this.f3024h.a("key_show_suggested_apps");
        if (switchPreferenceCompat2 != null) {
            switchPreferenceCompat2.X(q().f());
            final int i6 = 5;
            switchPreferenceCompat2.f2976k = new i(this) { // from class: ca.x

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ SettingsPreferenceFragment f4346h;

                {
                    this.f4346h = this;
                }

                /* JADX WARN: Type inference fix 'apply assigned field type' failed
                java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                 */
                @Override // s2.i
                public final boolean c(Preference preference, Serializable serializable) {
                    int i10 = i6;
                    SettingsPreferenceFragment settingsPreferenceFragment = this.f4346h;
                    switch (i10) {
                        case 0:
                            int i11 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool = (Boolean) serializable;
                                settingsPreferenceFragment.q().k(bool.booleanValue());
                                i9.c.f14208e.c(bool.booleanValue() ? 1 : 0, "510");
                            }
                            break;
                        case 1:
                            int i12 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool2 = (Boolean) serializable;
                                settingsPreferenceFragment.q().h(bool2.booleanValue());
                                i9.c.f14208e.c(bool2.booleanValue() ? 1 : 0, "509");
                            }
                            break;
                        case 2:
                            int i13 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool3 = (Boolean) serializable;
                                settingsPreferenceFragment.q().l(bool3.booleanValue());
                                i9.c.f14208e.c(bool3.booleanValue() ? 1 : 0, "505");
                            }
                            break;
                        case 3:
                            int i14 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool4 = (Boolean) serializable;
                                settingsPreferenceFragment.q().i(bool4.booleanValue());
                                i9.c.f14208e.c(bool4.booleanValue() ? 1 : 0, "511");
                            }
                            break;
                        case 4:
                            int i15 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().g(((Boolean) serializable).booleanValue());
                            }
                            break;
                        case 5:
                            int i16 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool5 = (Boolean) serializable;
                                settingsPreferenceFragment.q().n(bool5.booleanValue());
                                i9.c.f14208e.c(bool5.booleanValue() ? 1 : 0, SALogging.Constants.Screen.WIDGET_LIST);
                            }
                            break;
                        case 6:
                            int i17 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool6 = (Boolean) serializable;
                                settingsPreferenceFragment.q().m(bool6.booleanValue());
                                i9.c.f14208e.c(bool6.booleanValue() ? 1 : 0, "508");
                            }
                            break;
                        default:
                            int i18 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().j(((Boolean) serializable).booleanValue());
                            }
                            break;
                    }
                    return true;
                }
            };
        }
        SwitchPreferenceCompat switchPreferenceCompat3 = (SwitchPreferenceCompat) this.f3024h.a("key_show_search_suggestion");
        final int i10 = 2;
        if (switchPreferenceCompat3 != null) {
            switchPreferenceCompat3.X(q().d());
            switchPreferenceCompat3.f2976k = new i(this) { // from class: ca.x

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ SettingsPreferenceFragment f4346h;

                {
                    this.f4346h = this;
                }

                /* JADX WARN: Type inference fix 'apply assigned field type' failed
                java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                 */
                @Override // s2.i
                public final boolean c(Preference preference, Serializable serializable) {
                    int i11 = i10;
                    SettingsPreferenceFragment settingsPreferenceFragment = this.f4346h;
                    switch (i11) {
                        case 0:
                            int i12 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool = (Boolean) serializable;
                                settingsPreferenceFragment.q().k(bool.booleanValue());
                                i9.c.f14208e.c(bool.booleanValue() ? 1 : 0, "510");
                            }
                            break;
                        case 1:
                            int i13 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool2 = (Boolean) serializable;
                                settingsPreferenceFragment.q().h(bool2.booleanValue());
                                i9.c.f14208e.c(bool2.booleanValue() ? 1 : 0, "509");
                            }
                            break;
                        case 2:
                            int i14 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool3 = (Boolean) serializable;
                                settingsPreferenceFragment.q().l(bool3.booleanValue());
                                i9.c.f14208e.c(bool3.booleanValue() ? 1 : 0, "505");
                            }
                            break;
                        case 3:
                            int i15 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool4 = (Boolean) serializable;
                                settingsPreferenceFragment.q().i(bool4.booleanValue());
                                i9.c.f14208e.c(bool4.booleanValue() ? 1 : 0, "511");
                            }
                            break;
                        case 4:
                            int i16 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().g(((Boolean) serializable).booleanValue());
                            }
                            break;
                        case 5:
                            int i17 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool5 = (Boolean) serializable;
                                settingsPreferenceFragment.q().n(bool5.booleanValue());
                                i9.c.f14208e.c(bool5.booleanValue() ? 1 : 0, SALogging.Constants.Screen.WIDGET_LIST);
                            }
                            break;
                        case 6:
                            int i18 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool6 = (Boolean) serializable;
                                settingsPreferenceFragment.q().m(bool6.booleanValue());
                                i9.c.f14208e.c(bool6.booleanValue() ? 1 : 0, "508");
                            }
                            break;
                        default:
                            int i19 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().j(((Boolean) serializable).booleanValue());
                            }
                            break;
                    }
                    return true;
                }
            };
        }
        SwitchPreferenceCompat switchPreferenceCompat4 = (SwitchPreferenceCompat) this.f3024h.a("key_show_suggested_settings");
        if (switchPreferenceCompat4 != null) {
            switchPreferenceCompat4.X(q().e());
            final int i11 = 6;
            switchPreferenceCompat4.f2976k = new i(this) { // from class: ca.x

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ SettingsPreferenceFragment f4346h;

                {
                    this.f4346h = this;
                }

                /* JADX WARN: Type inference fix 'apply assigned field type' failed
                java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                 */
                @Override // s2.i
                public final boolean c(Preference preference, Serializable serializable) {
                    int i12 = i11;
                    SettingsPreferenceFragment settingsPreferenceFragment = this.f4346h;
                    switch (i12) {
                        case 0:
                            int i13 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool = (Boolean) serializable;
                                settingsPreferenceFragment.q().k(bool.booleanValue());
                                i9.c.f14208e.c(bool.booleanValue() ? 1 : 0, "510");
                            }
                            break;
                        case 1:
                            int i14 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool2 = (Boolean) serializable;
                                settingsPreferenceFragment.q().h(bool2.booleanValue());
                                i9.c.f14208e.c(bool2.booleanValue() ? 1 : 0, "509");
                            }
                            break;
                        case 2:
                            int i15 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool3 = (Boolean) serializable;
                                settingsPreferenceFragment.q().l(bool3.booleanValue());
                                i9.c.f14208e.c(bool3.booleanValue() ? 1 : 0, "505");
                            }
                            break;
                        case 3:
                            int i16 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool4 = (Boolean) serializable;
                                settingsPreferenceFragment.q().i(bool4.booleanValue());
                                i9.c.f14208e.c(bool4.booleanValue() ? 1 : 0, "511");
                            }
                            break;
                        case 4:
                            int i17 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().g(((Boolean) serializable).booleanValue());
                            }
                            break;
                        case 5:
                            int i18 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool5 = (Boolean) serializable;
                                settingsPreferenceFragment.q().n(bool5.booleanValue());
                                i9.c.f14208e.c(bool5.booleanValue() ? 1 : 0, SALogging.Constants.Screen.WIDGET_LIST);
                            }
                            break;
                        case 6:
                            int i19 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool6 = (Boolean) serializable;
                                settingsPreferenceFragment.q().m(bool6.booleanValue());
                                i9.c.f14208e.c(bool6.booleanValue() ? 1 : 0, "508");
                            }
                            break;
                        default:
                            int i110 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().j(((Boolean) serializable).booleanValue());
                            }
                            break;
                    }
                    return true;
                }
            };
        }
        SwitchPreferenceCompat switchPreferenceCompat5 = (SwitchPreferenceCompat) this.f3024h.a("key_show_app_options_searches");
        if (switchPreferenceCompat5 != null) {
            switchPreferenceCompat5.X(q().a());
            final int i12 = 4;
            switchPreferenceCompat5.f2976k = new i(this) { // from class: ca.x

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ SettingsPreferenceFragment f4346h;

                {
                    this.f4346h = this;
                }

                /* JADX WARN: Type inference fix 'apply assigned field type' failed
                java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                 */
                @Override // s2.i
                public final boolean c(Preference preference, Serializable serializable) {
                    int i13 = i12;
                    SettingsPreferenceFragment settingsPreferenceFragment = this.f4346h;
                    switch (i13) {
                        case 0:
                            int i14 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool = (Boolean) serializable;
                                settingsPreferenceFragment.q().k(bool.booleanValue());
                                i9.c.f14208e.c(bool.booleanValue() ? 1 : 0, "510");
                            }
                            break;
                        case 1:
                            int i15 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool2 = (Boolean) serializable;
                                settingsPreferenceFragment.q().h(bool2.booleanValue());
                                i9.c.f14208e.c(bool2.booleanValue() ? 1 : 0, "509");
                            }
                            break;
                        case 2:
                            int i16 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool3 = (Boolean) serializable;
                                settingsPreferenceFragment.q().l(bool3.booleanValue());
                                i9.c.f14208e.c(bool3.booleanValue() ? 1 : 0, "505");
                            }
                            break;
                        case 3:
                            int i17 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool4 = (Boolean) serializable;
                                settingsPreferenceFragment.q().i(bool4.booleanValue());
                                i9.c.f14208e.c(bool4.booleanValue() ? 1 : 0, "511");
                            }
                            break;
                        case 4:
                            int i18 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().g(((Boolean) serializable).booleanValue());
                            }
                            break;
                        case 5:
                            int i19 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool5 = (Boolean) serializable;
                                settingsPreferenceFragment.q().n(bool5.booleanValue());
                                i9.c.f14208e.c(bool5.booleanValue() ? 1 : 0, SALogging.Constants.Screen.WIDGET_LIST);
                            }
                            break;
                        case 6:
                            int i110 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool6 = (Boolean) serializable;
                                settingsPreferenceFragment.q().m(bool6.booleanValue());
                                i9.c.f14208e.c(bool6.booleanValue() ? 1 : 0, "508");
                            }
                            break;
                        default:
                            int i111 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().j(((Boolean) serializable).booleanValue());
                            }
                            break;
                    }
                    return true;
                }
            };
        }
        SwitchPreferenceCompat switchPreferenceCompat6 = (SwitchPreferenceCompat) this.f3024h.a("key_show_downloads_screenshots");
        final int i13 = 1;
        if (switchPreferenceCompat6 != null) {
            switchPreferenceCompat6.X(q().b());
            switchPreferenceCompat6.f2976k = new i(this) { // from class: ca.x

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ SettingsPreferenceFragment f4346h;

                {
                    this.f4346h = this;
                }

                /* JADX WARN: Type inference fix 'apply assigned field type' failed
                java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                 */
                @Override // s2.i
                public final boolean c(Preference preference, Serializable serializable) {
                    int i14 = i13;
                    SettingsPreferenceFragment settingsPreferenceFragment = this.f4346h;
                    switch (i14) {
                        case 0:
                            int i15 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool = (Boolean) serializable;
                                settingsPreferenceFragment.q().k(bool.booleanValue());
                                i9.c.f14208e.c(bool.booleanValue() ? 1 : 0, "510");
                            }
                            break;
                        case 1:
                            int i16 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool2 = (Boolean) serializable;
                                settingsPreferenceFragment.q().h(bool2.booleanValue());
                                i9.c.f14208e.c(bool2.booleanValue() ? 1 : 0, "509");
                            }
                            break;
                        case 2:
                            int i17 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool3 = (Boolean) serializable;
                                settingsPreferenceFragment.q().l(bool3.booleanValue());
                                i9.c.f14208e.c(bool3.booleanValue() ? 1 : 0, "505");
                            }
                            break;
                        case 3:
                            int i18 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool4 = (Boolean) serializable;
                                settingsPreferenceFragment.q().i(bool4.booleanValue());
                                i9.c.f14208e.c(bool4.booleanValue() ? 1 : 0, "511");
                            }
                            break;
                        case 4:
                            int i19 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().g(((Boolean) serializable).booleanValue());
                            }
                            break;
                        case 5:
                            int i110 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool5 = (Boolean) serializable;
                                settingsPreferenceFragment.q().n(bool5.booleanValue());
                                i9.c.f14208e.c(bool5.booleanValue() ? 1 : 0, SALogging.Constants.Screen.WIDGET_LIST);
                            }
                            break;
                        case 6:
                            int i111 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool6 = (Boolean) serializable;
                                settingsPreferenceFragment.q().m(bool6.booleanValue());
                                i9.c.f14208e.c(bool6.booleanValue() ? 1 : 0, "508");
                            }
                            break;
                        default:
                            int i112 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().j(((Boolean) serializable).booleanValue());
                            }
                            break;
                    }
                    return true;
                }
            };
        }
        SwitchPreferenceCompat switchPreferenceCompat7 = (SwitchPreferenceCompat) this.f3024h.a("key_show_search_history");
        final int i14 = 0;
        if (switchPreferenceCompat7 != null) {
            switchPreferenceCompat7.X(q().c());
            switchPreferenceCompat7.f2976k = new i(this) { // from class: ca.x

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ SettingsPreferenceFragment f4346h;

                {
                    this.f4346h = this;
                }

                /* JADX WARN: Type inference fix 'apply assigned field type' failed
                java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                 */
                @Override // s2.i
                public final boolean c(Preference preference, Serializable serializable) {
                    int i15 = i14;
                    SettingsPreferenceFragment settingsPreferenceFragment = this.f4346h;
                    switch (i15) {
                        case 0:
                            int i16 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool = (Boolean) serializable;
                                settingsPreferenceFragment.q().k(bool.booleanValue());
                                i9.c.f14208e.c(bool.booleanValue() ? 1 : 0, "510");
                            }
                            break;
                        case 1:
                            int i17 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool2 = (Boolean) serializable;
                                settingsPreferenceFragment.q().h(bool2.booleanValue());
                                i9.c.f14208e.c(bool2.booleanValue() ? 1 : 0, "509");
                            }
                            break;
                        case 2:
                            int i18 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool3 = (Boolean) serializable;
                                settingsPreferenceFragment.q().l(bool3.booleanValue());
                                i9.c.f14208e.c(bool3.booleanValue() ? 1 : 0, "505");
                            }
                            break;
                        case 3:
                            int i19 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool4 = (Boolean) serializable;
                                settingsPreferenceFragment.q().i(bool4.booleanValue());
                                i9.c.f14208e.c(bool4.booleanValue() ? 1 : 0, "511");
                            }
                            break;
                        case 4:
                            int i110 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().g(((Boolean) serializable).booleanValue());
                            }
                            break;
                        case 5:
                            int i111 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool5 = (Boolean) serializable;
                                settingsPreferenceFragment.q().n(bool5.booleanValue());
                                i9.c.f14208e.c(bool5.booleanValue() ? 1 : 0, SALogging.Constants.Screen.WIDGET_LIST);
                            }
                            break;
                        case 6:
                            int i112 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool6 = (Boolean) serializable;
                                settingsPreferenceFragment.q().m(bool6.booleanValue());
                                i9.c.f14208e.c(bool6.booleanValue() ? 1 : 0, "508");
                            }
                            break;
                        default:
                            int i113 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().j(((Boolean) serializable).booleanValue());
                            }
                            break;
                    }
                    return true;
                }
            };
        }
        if (o.a() && (switchPreferenceCompat = (SwitchPreferenceCompat) this.f3024h.a("key_show_hot_words")) != null) {
            switchPreferenceCompat.T(true);
            switchPreferenceCompat.X(q().f10712a.getSharedPreferences("pref_default", 0).getBoolean("show_hot_words", true));
            final int i15 = 7;
            switchPreferenceCompat.f2976k = new i(this) { // from class: ca.x

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ SettingsPreferenceFragment f4346h;

                {
                    this.f4346h = this;
                }

                /* JADX WARN: Type inference fix 'apply assigned field type' failed
                java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                 */
                @Override // s2.i
                public final boolean c(Preference preference, Serializable serializable) {
                    int i16 = i15;
                    SettingsPreferenceFragment settingsPreferenceFragment = this.f4346h;
                    switch (i16) {
                        case 0:
                            int i17 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool = (Boolean) serializable;
                                settingsPreferenceFragment.q().k(bool.booleanValue());
                                i9.c.f14208e.c(bool.booleanValue() ? 1 : 0, "510");
                            }
                            break;
                        case 1:
                            int i18 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool2 = (Boolean) serializable;
                                settingsPreferenceFragment.q().h(bool2.booleanValue());
                                i9.c.f14208e.c(bool2.booleanValue() ? 1 : 0, "509");
                            }
                            break;
                        case 2:
                            int i19 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool3 = (Boolean) serializable;
                                settingsPreferenceFragment.q().l(bool3.booleanValue());
                                i9.c.f14208e.c(bool3.booleanValue() ? 1 : 0, "505");
                            }
                            break;
                        case 3:
                            int i110 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool4 = (Boolean) serializable;
                                settingsPreferenceFragment.q().i(bool4.booleanValue());
                                i9.c.f14208e.c(bool4.booleanValue() ? 1 : 0, "511");
                            }
                            break;
                        case 4:
                            int i111 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().g(((Boolean) serializable).booleanValue());
                            }
                            break;
                        case 5:
                            int i112 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool5 = (Boolean) serializable;
                                settingsPreferenceFragment.q().n(bool5.booleanValue());
                                i9.c.f14208e.c(bool5.booleanValue() ? 1 : 0, SALogging.Constants.Screen.WIDGET_LIST);
                            }
                            break;
                        case 6:
                            int i113 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool6 = (Boolean) serializable;
                                settingsPreferenceFragment.q().m(bool6.booleanValue());
                                i9.c.f14208e.c(bool6.booleanValue() ? 1 : 0, "508");
                            }
                            break;
                        default:
                            int i114 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().j(((Boolean) serializable).booleanValue());
                            }
                            break;
                    }
                    return true;
                }
            };
        }
        SwitchPreferenceCompat switchPreferenceCompat8 = (SwitchPreferenceCompat) this.f3024h.a("key_show_hidden_apps");
        if (switchPreferenceCompat8 != null) {
            switchPreferenceCompat8.X(q().f10712a.getSharedPreferences("pref_default", 0).getBoolean("show_hidden_apps", false));
            final int i16 = 3;
            switchPreferenceCompat8.f2976k = new i(this) { // from class: ca.x

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ SettingsPreferenceFragment f4346h;

                {
                    this.f4346h = this;
                }

                /* JADX WARN: Type inference fix 'apply assigned field type' failed
                java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                 */
                @Override // s2.i
                public final boolean c(Preference preference, Serializable serializable) {
                    int i17 = i16;
                    SettingsPreferenceFragment settingsPreferenceFragment = this.f4346h;
                    switch (i17) {
                        case 0:
                            int i18 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool = (Boolean) serializable;
                                settingsPreferenceFragment.q().k(bool.booleanValue());
                                i9.c.f14208e.c(bool.booleanValue() ? 1 : 0, "510");
                            }
                            break;
                        case 1:
                            int i19 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool2 = (Boolean) serializable;
                                settingsPreferenceFragment.q().h(bool2.booleanValue());
                                i9.c.f14208e.c(bool2.booleanValue() ? 1 : 0, "509");
                            }
                            break;
                        case 2:
                            int i110 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool3 = (Boolean) serializable;
                                settingsPreferenceFragment.q().l(bool3.booleanValue());
                                i9.c.f14208e.c(bool3.booleanValue() ? 1 : 0, "505");
                            }
                            break;
                        case 3:
                            int i111 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool4 = (Boolean) serializable;
                                settingsPreferenceFragment.q().i(bool4.booleanValue());
                                i9.c.f14208e.c(bool4.booleanValue() ? 1 : 0, "511");
                            }
                            break;
                        case 4:
                            int i112 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().g(((Boolean) serializable).booleanValue());
                            }
                            break;
                        case 5:
                            int i113 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool5 = (Boolean) serializable;
                                settingsPreferenceFragment.q().n(bool5.booleanValue());
                                i9.c.f14208e.c(bool5.booleanValue() ? 1 : 0, SALogging.Constants.Screen.WIDGET_LIST);
                            }
                            break;
                        case 6:
                            int i114 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                Boolean bool6 = (Boolean) serializable;
                                settingsPreferenceFragment.q().m(bool6.booleanValue());
                                i9.c.f14208e.c(bool6.booleanValue() ? 1 : 0, "508");
                            }
                            break;
                        default:
                            int i115 = SettingsPreferenceFragment.F;
                            gi.k.m(settingsPreferenceFragment, "this$0");
                            gi.k.m(preference, "preference");
                            if (serializable instanceof Boolean) {
                                settingsPreferenceFragment.q().j(((Boolean) serializable).booleanValue());
                            }
                            break;
                    }
                    return true;
                }
            };
        }
        Preference preferenceA3 = this.f3024h.a("key_reset_settings");
        if (preferenceA3 != null) {
            preferenceA3.f2977l = new x4.i(this, i10);
        }
        Preference preferenceA4 = this.f3024h.a("key_customization_service");
        if (preferenceA4 != null) {
            u0 u0Var = this.runeStoneManager;
            if (u0Var == null) {
                k.Z("runeStoneManager");
                throw null;
            }
            if (RunestoneSDK.INSTANCE.isRunestonePackageAvailable(u0Var.f10724e)) {
                preferenceA4.T(true);
                preferenceA4.f2977l = this;
            }
        } else {
            preferenceA4 = null;
        }
        this.D = preferenceA4;
        r();
        if (o.a() && (preferenceA2 = this.f3024h.a("key_privacy_notice")) != null) {
            preferenceA2.T(true);
            PreferenceGroup preferenceGroup = preferenceA2.R;
            if (preferenceGroup != null) {
                preferenceGroup.T(true);
            }
            PreferenceGroup preferenceGroup2 = preferenceA2.R;
            if (preferenceGroup2 != null) {
                preferenceGroup2.S(getResources().getString(R.string.search_settings_personal_information_agreements));
            }
            preferenceA2.f2977l = this;
        }
        if (a.y((ContextWrapper) getContext()) && (preferenceA = this.f3024h.a("key_contact_us")) != null) {
            preferenceA.T(true);
            preferenceA.f2977l = this;
        }
    }

    @Override // androidx.fragment.app.Fragment
    public final void onResume() {
        super.onResume();
        r();
    }

    public final t0 q() {
        t0 t0Var = this.sharedPreferenceManager;
        if (t0Var != null) {
            return t0Var;
        }
        k.Z("sharedPreferenceManager");
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x003b  */
    public final void r() {
        Preference preference = this.D;
        if (preference == null || !preference.E) {
            return;
        }
        u0 u0Var = this.runeStoneManager;
        if (u0Var == null) {
            k.Z("runeStoneManager");
            throw null;
        }
        u0Var.c();
        u0 u0Var2 = this.runeStoneManager;
        if (u0Var2 == null) {
            k.Z("runeStoneManager");
            throw null;
        }
        if (u0Var2.A == u0Var2.f10725h) {
            u0Var2.c();
        }
        int i6 = u0Var2.A;
        this.E = i6;
        if (i6 == 0) {
            Preference preference2 = this.D;
            k.j(preference2);
            preference2.P(R.string.search_settings_customization_service_desc_not_in_use);
        } else if (i6 == 1) {
            Preference preference3 = this.D;
            k.j(preference3);
            preference3.P(R.string.search_settings_customization_service_desc_off);
        } else if (i6 == 2) {
            Preference preference4 = this.D;
            k.j(preference4);
            preference4.P(R.string.search_settings_customization_service_desc_on);
        } else if (i6 == 3) {
            Preference preference5 = this.D;
            k.j(preference5);
            preference5.P(R.string.search_settings_customization_service_desc_off);
        }
        Preference preference6 = this.D;
        k.j(preference6);
        preference6.G(getResources().getColor(R.color.settings_summary_text_setting_value_color, null));
    }

    @Override // androidx.fragment.app.Fragment
    public final void setArguments(Bundle bundle) {
        super.setArguments(bundle);
        if (bundle != null) {
            bundle.getBoolean(":is_from_settings");
        }
    }
}
