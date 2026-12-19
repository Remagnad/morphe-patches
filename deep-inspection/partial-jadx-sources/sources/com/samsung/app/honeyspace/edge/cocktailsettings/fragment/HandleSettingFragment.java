package com.samsung.app.honeyspace.edge.cocktailsettings.fragment;

import android.app.Activity;
import android.content.ContentValues;
import android.content.Context;
import android.content.res.Configuration;
import android.database.Cursor;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.Log;
import androidx.preference.DropDownPreference;
import androidx.preference.Preference;
import androidx.preference.PreferenceFragmentCompat;
import androidx.preference.PreferenceScreen;
import androidx.preference.SwitchPreferenceCompat;
import androidx.recyclerview.widget.RecyclerView;
import com.samsung.app.honeyspace.edge.cocktailsettings.HandleSettings;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.HandleSettingFragment;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.ColorSelectorPreference;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.SeekBarPreference;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingUtils;
import com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider;
import com.sec.android.app.launcher.R;
import gi.k;
import hi.a;
import hk.y;
import java.io.Serializable;
import java.util.ArrayList;
import k9.c;
import qj.e;
import s2.i;
import zj.b;

/* JADX INFO: loaded from: classes2.dex */
public class HandleSettingFragment extends PreferenceFragmentCompat {
    public static final /* synthetic */ int P = 0;
    public b A;
    public int B;
    public int C;
    public boolean D;
    public DropDownPreference E;
    public SeekBarPreference F;
    public SeekBarPreference G;
    public SeekBarPreference H;
    public SwitchPreferenceCompat I;
    public SwitchPreferenceCompat J;
    public ColorSelectorPreference K;
    public int L;
    public int M;
    public int N;
    public String O;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public Context f7941x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Activity f7942y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public Handler f7943z;

    @Override // androidx.preference.PreferenceFragmentCompat
    public final void l(String str) {
        PreferenceScreen preferenceScreen = this.f3024h.f21922g;
        if (preferenceScreen != null) {
            preferenceScreen.b0();
        }
        try {
            k(R.xml.edge_handler_setting_preference);
            SwitchPreferenceCompat switchPreferenceCompat = (SwitchPreferenceCompat) b(getString(R.string.edge_handler_preference_move_side_key));
            this.J = switchPreferenceCompat;
            final int i6 = 2;
            if (switchPreferenceCompat != null) {
                switchPreferenceCompat.f2976k = new i(this) { // from class: rj.c

                    /* JADX INFO: renamed from: h, reason: collision with root package name */
                    public final /* synthetic */ HandleSettingFragment f21784h;

                    {
                        this.f21784h = this;
                    }

                    @Override // s2.i
                    public final boolean c(Preference preference, Serializable serializable) {
                        int i10 = i6;
                        HandleSettingFragment handleSettingFragment = this.f21784h;
                        switch (i10) {
                            case 0:
                                int i11 = HandleSettingFragment.P;
                                handleSettingFragment.getClass();
                                if (serializable instanceof Integer) {
                                    k.Q(handleSettingFragment.f7941x, SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.WIDTH, SALoggingUtils.getHandlerWidthDetail(((Integer) serializable).intValue()));
                                }
                                break;
                            case 1:
                                int i12 = HandleSettingFragment.P;
                                handleSettingFragment.getClass();
                                handleSettingFragment.B = Integer.parseInt((String) serializable);
                                handleSettingFragment.o();
                                zj.b bVar = handleSettingFragment.A;
                                if (bVar != null) {
                                    int i13 = handleSettingFragment.B;
                                    HandleSettings handleSettings = ((e) bVar).f20945a;
                                    handleSettings.f7893o = i13;
                                    if (i13 != 0) {
                                        int handlePos = handleSettings.f7885e.getHandlePos();
                                        handleSettings.f7892n = handlePos;
                                        handleSettings.f7887i.setHandlePos(handlePos);
                                        handleSettings.f7885e.setVisibility(8);
                                        handleSettings.f7887i.setVisibility(0);
                                        k.Q(handleSettings.getBaseContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.AREA, "1");
                                    } else {
                                        int handlePos2 = handleSettings.f7887i.getHandlePos();
                                        handleSettings.f7892n = handlePos2;
                                        handleSettings.f7885e.setHandlePos(handlePos2);
                                        handleSettings.f7885e.setVisibility(0);
                                        handleSettings.f7887i.setVisibility(8);
                                        k.Q(handleSettings.getBaseContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.AREA, "2");
                                    }
                                }
                                break;
                            case 2:
                                int i14 = HandleSettingFragment.P;
                                handleSettingFragment.getClass();
                                boolean z2 = !((Boolean) serializable).booleanValue();
                                Context context = handleSettingFragment.f7941x;
                                ContentValues contentValues = new ContentValues();
                                contentValues.put("handler_long_press", Boolean.valueOf(z2));
                                context.getContentResolver().insert(EdgeSettingProvider.f8070k, contentValues);
                                k.Q(handleSettingFragment.f7941x, SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.CHANGE_POSITION, z2 ? "1" : "0");
                                break;
                            default:
                                Context context2 = handleSettingFragment.f7941x;
                                boolean zBooleanValue = ((Boolean) serializable).booleanValue();
                                ContentValues contentValues2 = new ContentValues();
                                contentValues2.put("handler_vibration", Boolean.valueOf(zBooleanValue));
                                context2.getContentResolver().insert(EdgeSettingProvider.f8071l, contentValues2);
                                break;
                        }
                        return true;
                    }
                };
            }
            this.B = c.F(this.f7941x);
            DropDownPreference dropDownPreference = (DropDownPreference) b(getString(R.string.edge_handler_preference_side_position_key));
            this.E = dropDownPreference;
            final int i10 = 1;
            final int i11 = 0;
            if (dropDownPreference != null) {
                ArrayList arrayList = new ArrayList();
                ArrayList arrayList2 = new ArrayList();
                arrayList.add(getString(R.string.settings_active_area_left));
                arrayList.add(getString(R.string.settings_active_area_right));
                arrayList2.add(Integer.toString(0));
                arrayList2.add(Integer.toString(1));
                CharSequence[] charSequenceArr = (CharSequence[]) arrayList.toArray(new CharSequence[arrayList.size()]);
                CharSequence[] charSequenceArr2 = (CharSequence[]) arrayList2.toArray(new CharSequence[arrayList.size()]);
                this.E.b0(charSequenceArr);
                DropDownPreference dropDownPreference2 = this.E;
                dropDownPreference2.f2948k0 = charSequenceArr2;
                dropDownPreference2.G(getResources().getColor(R.color.settings_edit_btn_color));
                this.E.f2976k = new i(this) { // from class: rj.c

                    /* JADX INFO: renamed from: h, reason: collision with root package name */
                    public final /* synthetic */ HandleSettingFragment f21784h;

                    {
                        this.f21784h = this;
                    }

                    @Override // s2.i
                    public final boolean c(Preference preference, Serializable serializable) {
                        int i12 = i10;
                        HandleSettingFragment handleSettingFragment = this.f21784h;
                        switch (i12) {
                            case 0:
                                int i13 = HandleSettingFragment.P;
                                handleSettingFragment.getClass();
                                if (serializable instanceof Integer) {
                                    k.Q(handleSettingFragment.f7941x, SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.WIDTH, SALoggingUtils.getHandlerWidthDetail(((Integer) serializable).intValue()));
                                }
                                break;
                            case 1:
                                int i14 = HandleSettingFragment.P;
                                handleSettingFragment.getClass();
                                handleSettingFragment.B = Integer.parseInt((String) serializable);
                                handleSettingFragment.o();
                                zj.b bVar = handleSettingFragment.A;
                                if (bVar != null) {
                                    int i15 = handleSettingFragment.B;
                                    HandleSettings handleSettings = ((e) bVar).f20945a;
                                    handleSettings.f7893o = i15;
                                    if (i15 != 0) {
                                        int handlePos = handleSettings.f7885e.getHandlePos();
                                        handleSettings.f7892n = handlePos;
                                        handleSettings.f7887i.setHandlePos(handlePos);
                                        handleSettings.f7885e.setVisibility(8);
                                        handleSettings.f7887i.setVisibility(0);
                                        k.Q(handleSettings.getBaseContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.AREA, "1");
                                    } else {
                                        int handlePos2 = handleSettings.f7887i.getHandlePos();
                                        handleSettings.f7892n = handlePos2;
                                        handleSettings.f7885e.setHandlePos(handlePos2);
                                        handleSettings.f7885e.setVisibility(0);
                                        handleSettings.f7887i.setVisibility(8);
                                        k.Q(handleSettings.getBaseContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.AREA, "2");
                                    }
                                }
                                break;
                            case 2:
                                int i16 = HandleSettingFragment.P;
                                handleSettingFragment.getClass();
                                boolean z2 = !((Boolean) serializable).booleanValue();
                                Context context = handleSettingFragment.f7941x;
                                ContentValues contentValues = new ContentValues();
                                contentValues.put("handler_long_press", Boolean.valueOf(z2));
                                context.getContentResolver().insert(EdgeSettingProvider.f8070k, contentValues);
                                k.Q(handleSettingFragment.f7941x, SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.CHANGE_POSITION, z2 ? "1" : "0");
                                break;
                            default:
                                Context context2 = handleSettingFragment.f7941x;
                                boolean zBooleanValue = ((Boolean) serializable).booleanValue();
                                ContentValues contentValues2 = new ContentValues();
                                contentValues2.put("handler_vibration", Boolean.valueOf(zBooleanValue));
                                context2.getContentResolver().insert(EdgeSettingProvider.f8071l, contentValues2);
                                break;
                        }
                        return true;
                    }
                };
            }
            this.G = (SeekBarPreference) b(getString(R.string.edge_handler_preference_transparency_key));
            Preference preferenceB = b(getString(R.string.edge_handler_preference_transparency_category));
            if (preferenceB != null) {
                preferenceB.W = true;
                preferenceB.Y = 0;
                preferenceB.X = true;
                preferenceB.Z = true;
            }
            SeekBarPreference seekBarPreference = this.G;
            if (seekBarPreference != null) {
                seekBarPreference.f7996l0 = this.A;
                if (100 != seekBarPreference.f7990e0) {
                    seekBarPreference.f7990e0 = 100;
                    seekBarPreference.q();
                }
                this.G.f2976k = new com.android.systemui.plugins.omni.b(11);
            }
            this.F = (SeekBarPreference) b(getString(R.string.edge_handler_preference_size_key));
            Preference preferenceB2 = b(getString(R.string.edge_handler_preference_size_category));
            if (preferenceB2 != null) {
                preferenceB2.W = true;
                preferenceB2.Y = 0;
                preferenceB2.X = true;
                preferenceB2.Z = true;
            }
            SeekBarPreference seekBarPreference2 = this.F;
            if (100 != seekBarPreference2.f7990e0) {
                seekBarPreference2.f7990e0 = 100;
                seekBarPreference2.q();
            }
            SeekBarPreference seekBarPreference3 = this.F;
            seekBarPreference3.f7996l0 = this.A;
            seekBarPreference3.f2976k = new com.android.systemui.plugins.omni.b(10);
            if (a.b0(this.f7941x)) {
                SwitchPreferenceCompat switchPreferenceCompat2 = (SwitchPreferenceCompat) b(getString(R.string.edge_handler_preference_vibration_key));
                this.I = switchPreferenceCompat2;
                if (switchPreferenceCompat2 != null) {
                    final int i12 = 3;
                    switchPreferenceCompat2.f2976k = new i(this) { // from class: rj.c

                        /* JADX INFO: renamed from: h, reason: collision with root package name */
                        public final /* synthetic */ HandleSettingFragment f21784h;

                        {
                            this.f21784h = this;
                        }

                        @Override // s2.i
                        public final boolean c(Preference preference, Serializable serializable) {
                            int i13 = i12;
                            HandleSettingFragment handleSettingFragment = this.f21784h;
                            switch (i13) {
                                case 0:
                                    int i14 = HandleSettingFragment.P;
                                    handleSettingFragment.getClass();
                                    if (serializable instanceof Integer) {
                                        k.Q(handleSettingFragment.f7941x, SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.WIDTH, SALoggingUtils.getHandlerWidthDetail(((Integer) serializable).intValue()));
                                    }
                                    break;
                                case 1:
                                    int i15 = HandleSettingFragment.P;
                                    handleSettingFragment.getClass();
                                    handleSettingFragment.B = Integer.parseInt((String) serializable);
                                    handleSettingFragment.o();
                                    zj.b bVar = handleSettingFragment.A;
                                    if (bVar != null) {
                                        int i16 = handleSettingFragment.B;
                                        HandleSettings handleSettings = ((e) bVar).f20945a;
                                        handleSettings.f7893o = i16;
                                        if (i16 != 0) {
                                            int handlePos = handleSettings.f7885e.getHandlePos();
                                            handleSettings.f7892n = handlePos;
                                            handleSettings.f7887i.setHandlePos(handlePos);
                                            handleSettings.f7885e.setVisibility(8);
                                            handleSettings.f7887i.setVisibility(0);
                                            k.Q(handleSettings.getBaseContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.AREA, "1");
                                        } else {
                                            int handlePos2 = handleSettings.f7887i.getHandlePos();
                                            handleSettings.f7892n = handlePos2;
                                            handleSettings.f7885e.setHandlePos(handlePos2);
                                            handleSettings.f7885e.setVisibility(0);
                                            handleSettings.f7887i.setVisibility(8);
                                            k.Q(handleSettings.getBaseContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.AREA, "2");
                                        }
                                    }
                                    break;
                                case 2:
                                    int i17 = HandleSettingFragment.P;
                                    handleSettingFragment.getClass();
                                    boolean z2 = !((Boolean) serializable).booleanValue();
                                    Context context = handleSettingFragment.f7941x;
                                    ContentValues contentValues = new ContentValues();
                                    contentValues.put("handler_long_press", Boolean.valueOf(z2));
                                    context.getContentResolver().insert(EdgeSettingProvider.f8070k, contentValues);
                                    k.Q(handleSettingFragment.f7941x, SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.CHANGE_POSITION, z2 ? "1" : "0");
                                    break;
                                default:
                                    Context context2 = handleSettingFragment.f7941x;
                                    boolean zBooleanValue = ((Boolean) serializable).booleanValue();
                                    ContentValues contentValues2 = new ContentValues();
                                    contentValues2.put("handler_vibration", Boolean.valueOf(zBooleanValue));
                                    context2.getContentResolver().insert(EdgeSettingProvider.f8071l, contentValues2);
                                    break;
                            }
                            return true;
                        }
                    };
                    switchPreferenceCompat2.F(12);
                }
            } else {
                this.f3024h.f21922g.c0(b(getString(R.string.edge_handler_preference_vibration_category)));
            }
            this.K = (ColorSelectorPreference) b(getString(R.string.edge_handler_preference_color_key));
            Preference preferenceB3 = b(getString(R.string.edge_handler_preference_color_category));
            if (preferenceB3 != null) {
                preferenceB3.W = true;
                preferenceB3.Y = 15;
                preferenceB3.X = true;
                preferenceB3.Z = true;
            }
            if (xj.a.f25719e) {
                this.K.T(true);
                this.K.f7983j0 = this.A;
            } else {
                this.K.T(false);
            }
            this.H = (SeekBarPreference) b(getString(R.string.edge_handler_preference_width_key));
            Preference preferenceB4 = b(getString(R.string.edge_handler_preference_width_category));
            if (preferenceB4 != null) {
                preferenceB4.W = true;
                preferenceB4.Y = 0;
                preferenceB4.X = true;
                preferenceB4.Z = true;
            }
            SeekBarPreference seekBarPreference4 = this.H;
            if (seekBarPreference4 != null) {
                seekBarPreference4.f7996l0 = this.A;
                if (2 != seekBarPreference4.f7990e0) {
                    seekBarPreference4.f7990e0 = 2;
                    seekBarPreference4.q();
                }
                SeekBarPreference seekBarPreference5 = this.H;
                seekBarPreference5.f2976k = new i(this) { // from class: rj.c

                    /* JADX INFO: renamed from: h, reason: collision with root package name */
                    public final /* synthetic */ HandleSettingFragment f21784h;

                    {
                        this.f21784h = this;
                    }

                    @Override // s2.i
                    public final boolean c(Preference preference, Serializable serializable) {
                        int i13 = i11;
                        HandleSettingFragment handleSettingFragment = this.f21784h;
                        switch (i13) {
                            case 0:
                                int i14 = HandleSettingFragment.P;
                                handleSettingFragment.getClass();
                                if (serializable instanceof Integer) {
                                    k.Q(handleSettingFragment.f7941x, SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.WIDTH, SALoggingUtils.getHandlerWidthDetail(((Integer) serializable).intValue()));
                                }
                                break;
                            case 1:
                                int i15 = HandleSettingFragment.P;
                                handleSettingFragment.getClass();
                                handleSettingFragment.B = Integer.parseInt((String) serializable);
                                handleSettingFragment.o();
                                zj.b bVar = handleSettingFragment.A;
                                if (bVar != null) {
                                    int i16 = handleSettingFragment.B;
                                    HandleSettings handleSettings = ((e) bVar).f20945a;
                                    handleSettings.f7893o = i16;
                                    if (i16 != 0) {
                                        int handlePos = handleSettings.f7885e.getHandlePos();
                                        handleSettings.f7892n = handlePos;
                                        handleSettings.f7887i.setHandlePos(handlePos);
                                        handleSettings.f7885e.setVisibility(8);
                                        handleSettings.f7887i.setVisibility(0);
                                        k.Q(handleSettings.getBaseContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.AREA, "1");
                                    } else {
                                        int handlePos2 = handleSettings.f7887i.getHandlePos();
                                        handleSettings.f7892n = handlePos2;
                                        handleSettings.f7885e.setHandlePos(handlePos2);
                                        handleSettings.f7885e.setVisibility(0);
                                        handleSettings.f7887i.setVisibility(8);
                                        k.Q(handleSettings.getBaseContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.AREA, "2");
                                    }
                                }
                                break;
                            case 2:
                                int i17 = HandleSettingFragment.P;
                                handleSettingFragment.getClass();
                                boolean z2 = !((Boolean) serializable).booleanValue();
                                Context context = handleSettingFragment.f7941x;
                                ContentValues contentValues = new ContentValues();
                                contentValues.put("handler_long_press", Boolean.valueOf(z2));
                                context.getContentResolver().insert(EdgeSettingProvider.f8070k, contentValues);
                                k.Q(handleSettingFragment.f7941x, SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.CHANGE_POSITION, z2 ? "1" : "0");
                                break;
                            default:
                                Context context2 = handleSettingFragment.f7941x;
                                boolean zBooleanValue = ((Boolean) serializable).booleanValue();
                                ContentValues contentValues2 = new ContentValues();
                                contentValues2.put("handler_vibration", Boolean.valueOf(zBooleanValue));
                                context2.getContentResolver().insert(EdgeSettingProvider.f8071l, contentValues2);
                                break;
                        }
                        return true;
                    }
                };
                seekBarPreference5.F(12);
            }
        } catch (NullPointerException e3) {
            Log.e("Edge.HandleSettingFragment", "Failed to add preference. " + e3);
        }
    }

    public final void o() {
        this.E.c0(this.B);
        if (this.B == 0) {
            this.E.Q(getString(R.string.settings_active_area_left));
        } else {
            this.E.Q(getString(R.string.settings_active_area_right));
        }
    }

    @Override // androidx.fragment.app.Fragment
    public final void onAttach(Context context) {
        super.onAttach(context);
        this.f7941x = context;
        if (context instanceof Activity) {
            this.f7942y = (Activity) context;
        }
    }

    @Override // androidx.preference.PreferenceFragmentCompat, androidx.fragment.app.Fragment, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        ColorSelectorPreference colorSelectorPreference = this.K;
        if (colorSelectorPreference != null) {
            colorSelectorPreference.Y(colorSelectorPreference.f0);
            r2.b bVar = colorSelectorPreference.f7980g0;
            if (bVar == null || !bVar.isShowing()) {
                return;
            }
            colorSelectorPreference.f7980g0.hide();
            colorSelectorPreference.Z();
        }
    }

    @Override // androidx.preference.PreferenceFragmentCompat, androidx.fragment.app.Fragment
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.D = this.f7942y.isInMultiWindowMode();
        Bundle arguments = getArguments();
        if (arguments != null) {
            String string = arguments.getString("preferenceKey");
            String string2 = null;
            if (!TextUtils.isEmpty(string)) {
                string.getClass();
                switch (string) {
                    case "key_handle_lock":
                        string2 = getString(R.string.edge_handler_preference_move_side_key);
                        break;
                    case "key_handle_size":
                        string2 = getString(R.string.edge_handler_preference_size_key);
                        break;
                    case "key_handle_transparency":
                        string2 = getString(R.string.edge_handler_preference_transparency_key);
                        break;
                    case "key_handle_position":
                        string2 = getString(R.string.edge_handler_preference_side_position_key);
                        break;
                    case "key_handle_vibration":
                        string2 = getString(R.string.edge_handler_preference_vibration_key);
                        break;
                }
            }
            this.O = string2;
        }
        this.f7943z = new Handler(Looper.getMainLooper());
    }

    @Override // androidx.fragment.app.Fragment
    public final void onDetach() {
        this.f7942y = null;
        this.f7941x = null;
        super.onDetach();
    }

    @Override // androidx.fragment.app.Fragment
    public final void onPause() {
        Context context = this.f7941x;
        int i6 = this.B;
        ContentValues contentValues = new ContentValues();
        contentValues.put("handler_area", Integer.valueOf(i6));
        context.getContentResolver().insert(EdgeSettingProvider.f8066e, contentValues);
        super.onPause();
    }

    /* JADX WARN: Code duplicated, block: B:54:0x0146 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:55:0x0148  */
    @Override // androidx.fragment.app.Fragment
    public final void onResume() {
        boolean z2;
        super.onResume();
        this.D = this.f7942y.isInMultiWindowMode();
        if (this.f3024h.f21922g != null) {
            this.B = c.F(this.f7941x);
            this.C = c.O(this.f7941x);
            Context context = this.f7941x;
            this.L = y.n(context, uh.a.w(context, "largest"));
            Context context2 = this.f7941x;
            this.M = y.n(context2, uh.a.w(context2, "smallest"));
            this.N = uh.a.x(this.f7941x);
            if (this.D) {
                this.J.H(false);
            } else {
                this.J.H(true);
            }
            if (uh.a.t(this.f7941x)) {
                this.J.X(false);
            } else {
                this.J.X(true);
            }
            if (this.D) {
                this.E.H(false);
            } else {
                this.E.H(true);
            }
            o();
            if (this.D) {
                this.G.H(false);
            } else {
                this.G.H(true);
            }
            this.G.X(this.C, true);
            if (this.D) {
                this.F.H(false);
            } else {
                this.F.H(true);
            }
            Context context3 = this.f7941x;
            int iN = y.n(context3, uh.a.v(context3));
            int i6 = this.M;
            this.F.X(Math.round(((iN - i6) * 100.0f) / (this.L - i6)), true);
            b bVar = this.A;
            if (bVar != null) {
                int i10 = this.B;
                HandleSettings handleSettings = ((e) bVar).f20945a;
                handleSettings.f7893o = i10;
                handleSettings.f7885e.b(handleSettings.f7886h, 0, handleSettings.f7892n, handleSettings.f7895q, handleSettings.f7894p, handleSettings.w);
                handleSettings.f7887i.b(handleSettings.f7888j, 1, handleSettings.f7892n, handleSettings.f7895q, handleSettings.f7894p, handleSettings.w);
                handleSettings.j();
            }
            SwitchPreferenceCompat switchPreferenceCompat = this.I;
            if (switchPreferenceCompat != null) {
                if (this.D) {
                    switchPreferenceCompat.H(false);
                } else {
                    switchPreferenceCompat.H(true);
                }
                if (a.b0(this.f7941x)) {
                    Cursor cursorQuery = this.f7941x.getContentResolver().query(EdgeSettingProvider.f8071l, null, null, null, null);
                    if (cursorQuery != null) {
                        try {
                            if (cursorQuery.getCount() == 0 || !cursorQuery.moveToFirst()) {
                                if (cursorQuery != null) {
                                    cursorQuery.close();
                                }
                                z2 = false;
                            } else {
                                z2 = cursorQuery.getInt(0) != 0;
                                cursorQuery.close();
                            }
                        } catch (Throwable th2) {
                            try {
                                cursorQuery.close();
                                throw th2;
                            } catch (Throwable th3) {
                                th2.addSuppressed(th3);
                                throw th2;
                            }
                        }
                    } else {
                        if (cursorQuery != null) {
                            cursorQuery.close();
                        }
                        z2 = false;
                    }
                    if (z2) {
                        this.I.X(true);
                    } else {
                        this.I.X(false);
                    }
                }
            }
            ColorSelectorPreference colorSelectorPreference = this.K;
            colorSelectorPreference.f7984k0 = this.D;
            wj.b bVar2 = colorSelectorPreference.f7978d0;
            if (bVar2 != null) {
                bVar2.notifyDataSetChanged();
            }
            SeekBarPreference seekBarPreference = this.H;
            if (seekBarPreference != null) {
                seekBarPreference.H(!this.D);
                this.H.X(this.N, true);
            }
        }
        String str = this.O;
        RecyclerView recyclerView = this.f3025i;
        if (recyclerView != null && recyclerView.getAdapter() != null && !TextUtils.isEmpty(str)) {
            int iD = ((androidx.preference.b) this.f3025i.getAdapter()).d(str);
            if (iD >= 0) {
                this.f3025i.smoothScrollToPosition(iD);
            }
            this.f7943z.postDelayed(new t2.a(this, str, iD, 4), 600L);
        }
        this.O = null;
    }
}
