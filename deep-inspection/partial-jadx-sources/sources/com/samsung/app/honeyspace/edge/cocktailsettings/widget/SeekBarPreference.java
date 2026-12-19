package com.samsung.app.honeyspace.edge.cocktailsettings.widget;

import ai.f;
import android.content.ContentValues;
import android.content.Context;
import android.content.res.TypedArray;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.AbsSavedState;
import android.view.KeyEvent;
import android.view.View;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.widget.SeslSeekBar;
import androidx.appcompat.widget.u3;
import androidx.preference.Preference;
import com.samsung.app.honeyspace.edge.cocktailsettings.HandleSettings;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider;
import com.sec.android.app.launcher.R;
import gi.k;
import hk.y;
import k9.c;
import oc.a;
import qj.e;
import s2.c0;
import wj.d;
import zj.b;

/* JADX INFO: loaded from: classes2.dex */
public class SeekBarPreference extends Preference implements u3, View.OnKeyListener {

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public int f7989d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public int f7990e0;
    public final String f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final String f7991g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public Toast f7992h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public View f7993i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public SeslSeekBar f7994j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final String f7995k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public b f7996l0;

    public SeekBarPreference(Context context, AttributeSet attributeSet, int i6, int i10) {
        super(context, attributeSet, i6, i10);
        this.M = R.layout.layout_seekbar_preference;
        TypedArray typedArrayObtainStyledAttributes = this.f2972e.obtainStyledAttributes(attributeSet, f.f451a, 0, 0);
        this.f7991g0 = typedArrayObtainStyledAttributes.getString(5);
        this.f0 = typedArrayObtainStyledAttributes.getString(3);
        this.f7995k0 = typedArrayObtainStyledAttributes.getString(8);
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // androidx.preference.Preference
    public final void B(Object obj, boolean z2) {
        X(z2 ? k(this.f7989d0) : ((Integer) obj).intValue(), true);
    }

    public final void X(int i6, boolean z2) {
        int i10 = this.f7990e0;
        if (i6 > i10) {
            i6 = i10;
        }
        if (i6 < 0) {
            i6 = 0;
        }
        if (i6 != this.f7989d0) {
            this.f7989d0 = i6;
            D(i6);
            if (z2) {
                q();
            }
        }
    }

    public final void Y(SeslSeekBar seslSeekBar) {
        int progress = seslSeekBar.getProgress();
        if (progress != this.f7989d0) {
            if (a(Integer.valueOf(progress))) {
                X(progress, false);
            } else {
                seslSeekBar.setProgress(this.f7989d0);
            }
        }
    }

    @Override // androidx.appcompat.widget.u3
    public final void d() {
        b bVar = this.f7996l0;
        if (bVar != null) {
            String str = this.f2984s;
            HandleSettings handleSettings = ((e) bVar).f20945a;
            if (handleSettings.getString(R.string.edge_handler_preference_size_key).equals(str)) {
                if (handleSettings.f7893o == 0) {
                    handleSettings.f7885e.d();
                } else {
                    handleSettings.f7887i.d();
                }
            }
        }
    }

    @Override // androidx.appcompat.widget.u3
    public final void e(SeslSeekBar seslSeekBar) {
        int i6;
        if (seslSeekBar.getProgress() != this.f7989d0) {
            Y(seslSeekBar);
        }
        b bVar = this.f7996l0;
        if (bVar != null) {
            String str = this.f2984s;
            HandleSettings handleSettings = ((e) bVar).f20945a;
            if (!handleSettings.getString(R.string.edge_handler_preference_size_key).equals(str)) {
                if (handleSettings.getString(R.string.edge_handler_preference_transparency_key).equals(str)) {
                    Context applicationContext = handleSettings.getApplicationContext();
                    int i10 = handleSettings.f7895q;
                    ContentValues contentValues = new ContentValues();
                    contentValues.put("handler_transparency", Integer.valueOf(i10));
                    applicationContext.getContentResolver().insert(EdgeSettingProvider.f8069j, contentValues);
                    k.P(handleSettings.getBaseContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.TRANSPARENCY, handleSettings.f7895q);
                    return;
                }
                if (!handleSettings.getString(R.string.edge_handler_preference_width_key).equals(str) || (i6 = handleSettings.w) == handleSettings.f7901x) {
                    return;
                }
                handleSettings.f7901x = i6;
                Context baseContext = handleSettings.getBaseContext();
                int i11 = handleSettings.w;
                ContentValues contentValues2 = new ContentValues();
                contentValues2.put("handler_width_key", Integer.valueOf(i11));
                baseContext.getContentResolver().insert(EdgeSettingProvider.f8076q, contentValues2);
                return;
            }
            int i12 = HandleSettings.F;
            if (handleSettings.f7893o == 0) {
                handleSettings.f7892n = handleSettings.f7885e.getHandlePos();
            } else {
                handleSettings.f7892n = handleSettings.f7887i.getHandlePos();
            }
            int iB0 = c.b0(handleSettings.getBaseContext(), handleSettings.f7892n, handleSettings.f7894p);
            if (iB0 != handleSettings.f7892n) {
                handleSettings.f7892n = iB0;
                handleSettings.f7885e.setHandlePos(iB0);
                handleSettings.f7887i.setHandlePos(handleSettings.f7892n);
            }
            k.P(handleSettings.getBaseContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.SIZE, handleSettings.f7894p);
            handleSettings.f7885e.setHandleTransparency(handleSettings.f7895q);
            handleSettings.f7887i.setHandleTransparency(handleSettings.f7895q);
            if (handleSettings.f7893o == 0) {
                handleSettings.f7885e.c();
            } else {
                handleSettings.f7887i.c();
            }
            int i13 = handleSettings.f7896r;
            handleSettings.f7885e.setHandleColor(i13);
            handleSettings.f7887i.setHandleColor(i13);
            if (handleSettings.f7894p != handleSettings.f7891m) {
                handleSettings.A = y.o(handleSettings.getBaseContext(), handleSettings.f7894p);
                Context applicationContext2 = handleSettings.getApplicationContext();
                float f10 = handleSettings.A;
                a.r().getClass();
                a.D(applicationContext2, "Edge.SettingProviderUtils", "setHandlerSize size : " + f10);
                ContentValues contentValues3 = new ContentValues();
                contentValues3.put("handler_size", Float.valueOf(f10));
                applicationContext2.getContentResolver().insert(EdgeSettingProvider.f8068i, contentValues3);
                handleSettings.f7891m = handleSettings.f7894p;
            }
        }
    }

    @Override // androidx.appcompat.widget.u3
    public final void j(SeslSeekBar seslSeekBar, int i6, boolean z2) {
        if (z2) {
            Y(seslSeekBar);
            b bVar = this.f7996l0;
            if (bVar != null) {
                String str = this.f2984s;
                HandleSettings handleSettings = ((e) bVar).f20945a;
                if (handleSettings.getString(R.string.edge_handler_preference_size_key).equals(str)) {
                    int i10 = handleSettings.f7898t;
                    int i11 = handleSettings.f7899u;
                    int i12 = (((i10 - i11) * i6) / 100) + i11;
                    handleSettings.f7894p = i12;
                    handleSettings.f7885e.setHandleSize(i12);
                    handleSettings.f7887i.setHandleSize(handleSettings.f7894p);
                } else if (handleSettings.getString(R.string.edge_handler_preference_transparency_key).equals(str)) {
                    handleSettings.f7895q = i6;
                    handleSettings.f7885e.setHandleTransparency(i6);
                    handleSettings.f7887i.setHandleTransparency(handleSettings.f7895q);
                } else if (handleSettings.getString(R.string.edge_handler_preference_width_key).equals(str)) {
                    handleSettings.w = i6;
                    handleSettings.f7885e.setHandleWidth(i6);
                    handleSettings.f7887i.setHandleWidth(handleSettings.w);
                }
                if (hk.a.a(this.f2972e).f13844b) {
                    seslSeekBar.setContentDescription(this.f7995k0);
                } else {
                    seslSeekBar.setContentDescription(Integer.toString(seslSeekBar.getProgress()));
                }
            }
        }
    }

    @Override // androidx.preference.Preference
    public final CharSequence m() {
        return null;
    }

    @Override // android.view.View.OnKeyListener
    public final boolean onKey(View view, int i6, KeyEvent keyEvent) {
        SeekBar seekBar;
        if (keyEvent.getAction() == 0 && (seekBar = (SeekBar) view.findViewById(R.id.seekbar)) != null) {
            return seekBar.onKeyDown(i6, keyEvent);
        }
        return false;
    }

    @Override // androidx.preference.Preference
    public void u(c0 c0Var) {
        super.u(c0Var);
        this.f7993i0 = c0Var.q(R.id.root_container);
        SeslSeekBar seslSeekBar = (SeslSeekBar) c0Var.q(R.id.seekbar);
        this.f7994j0 = seslSeekBar;
        if (seslSeekBar == null) {
            return;
        }
        seslSeekBar.setMode(5);
        this.f7994j0.setOnSeekBarChangeListener(this);
        this.f7994j0.setMax(this.f7990e0);
        this.f7994j0.setProgress(this.f7989d0);
        this.f7994j0.setEnabled(o());
        TextView textView = (TextView) c0Var.q(R.id.left_title);
        TextView textView2 = (TextView) c0Var.q(R.id.right_title);
        textView.setText(this.f0);
        textView2.setText(this.f7991g0);
        SeslSeekBar seslSeekBar2 = this.f7994j0;
        if (hk.a.a(this.f2972e).f13844b) {
            seslSeekBar2.setContentDescription(this.f7995k0);
        } else {
            seslSeekBar2.setContentDescription(Integer.toString(seslSeekBar2.getProgress()));
        }
    }

    @Override // androidx.preference.Preference
    public final Object x(TypedArray typedArray, int i6) {
        return Integer.valueOf(typedArray.getInt(i6, 0));
    }

    @Override // androidx.preference.Preference
    public final void y(Parcelable parcelable) {
        if (!parcelable.getClass().equals(d.class)) {
            super.y(parcelable);
            return;
        }
        d dVar = (d) parcelable;
        super.y(dVar.getSuperState());
        this.f7989d0 = dVar.f25066e;
        this.f7990e0 = dVar.f25067h;
        q();
    }

    @Override // androidx.preference.Preference
    public final Parcelable z() {
        this.S = true;
        AbsSavedState absSavedState = AbsSavedState.EMPTY_STATE;
        if (this.f2990z) {
            return absSavedState;
        }
        d dVar = new d(absSavedState);
        dVar.f25066e = this.f7989d0;
        dVar.f25067h = this.f7990e0;
        return dVar;
    }

    public SeekBarPreference(Context context, AttributeSet attributeSet, int i6) {
        this(context, attributeSet, i6, 0);
    }

    public SeekBarPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public SeekBarPreference(Context context) {
        this(context, null);
    }
}
