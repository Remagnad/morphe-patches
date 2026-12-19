package androidx.preference;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.AbsSavedState;
import androidx.appcompat.widget.SeslSeekBar;
import com.sec.android.app.launcher.R;
import f.u0;
import s2.c0;
import s2.d0;
import s2.e0;
import s2.f0;

/* JADX INFO: loaded from: classes.dex */
public class SeekBarPreference extends Preference {

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public int f3049d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public int f3050e0;
    public int f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public int f3051g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public boolean f3052h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public SeslSeekBar f3053i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final boolean f3054j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final boolean f3055k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final u0 f3056l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public final e0 f3057m0;

    public SeekBarPreference(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, R.attr.seekBarPreferenceStyle, 0);
        this.f3056l0 = new u0(19, this);
        this.f3057m0 = new e0(0, this);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.f21881l, R.attr.seekBarPreferenceStyle, 0);
        this.f3050e0 = typedArrayObtainStyledAttributes.getInt(4, 0);
        int i10 = typedArrayObtainStyledAttributes.getInt(1, 100);
        int i11 = this.f3050e0;
        i10 = i10 < i11 ? i11 : i10;
        if (i10 != this.f0) {
            this.f0 = i10;
            q();
        }
        int i12 = typedArrayObtainStyledAttributes.getInt(6, 0);
        if (i12 != this.f3051g0) {
            this.f3051g0 = Math.min(this.f0 - this.f3050e0, Math.abs(i12));
            q();
        }
        this.f3054j0 = typedArrayObtainStyledAttributes.getBoolean(2, true);
        typedArrayObtainStyledAttributes.getBoolean(7, false);
        this.f3055k0 = typedArrayObtainStyledAttributes.getBoolean(9, false);
        typedArrayObtainStyledAttributes.recycle();
    }

    public static void X(SeekBarPreference seekBarPreference, SeslSeekBar seslSeekBar) {
        int progress = seslSeekBar.getProgress() + seekBarPreference.f3050e0;
        if (progress != seekBarPreference.f3049d0) {
            if (!seekBarPreference.a(Integer.valueOf(progress))) {
                seslSeekBar.setProgress(seekBarPreference.f3049d0 - seekBarPreference.f3050e0);
                return;
            }
            int i6 = seekBarPreference.f3050e0;
            if (progress < i6) {
                progress = i6;
            }
            int i10 = seekBarPreference.f0;
            if (progress > i10) {
                progress = i10;
            }
            if (progress != seekBarPreference.f3049d0) {
                seekBarPreference.f3049d0 = progress;
                seekBarPreference.D(progress);
            }
        }
    }

    @Override // androidx.preference.Preference
    public final void A(Object obj) {
        if (obj == null) {
            obj = 0;
        }
        int iK = k(((Integer) obj).intValue());
        int i6 = this.f3050e0;
        if (iK < i6) {
            iK = i6;
        }
        int i10 = this.f0;
        if (iK > i10) {
            iK = i10;
        }
        if (iK != this.f3049d0) {
            this.f3049d0 = iK;
            D(iK);
            q();
        }
    }

    @Override // androidx.preference.Preference
    public final void u(c0 c0Var) {
        super.u(c0Var);
        c0Var.itemView.setOnKeyListener(this.f3057m0);
        SeslSeekBar seslSeekBar = (SeslSeekBar) c0Var.q(R.id.seekbar);
        this.f3053i0 = seslSeekBar;
        if (seslSeekBar == null) {
            Log.e("SeekBarPreference", "SeekBar view is null in onBindViewHolder.");
            return;
        }
        seslSeekBar.setOnSeekBarChangeListener(this.f3056l0);
        this.f3053i0.setMax(this.f0 - this.f3050e0);
        int i6 = this.f3051g0;
        if (i6 != 0) {
            this.f3053i0.setKeyProgressIncrement(i6);
        } else {
            this.f3051g0 = this.f3053i0.getKeyProgressIncrement();
        }
        this.f3053i0.setProgress(this.f3049d0 - this.f3050e0);
        this.f3053i0.setEnabled(o());
    }

    @Override // androidx.preference.Preference
    public final Object x(TypedArray typedArray, int i6) {
        return Integer.valueOf(typedArray.getInt(i6, 0));
    }

    @Override // androidx.preference.Preference
    public final void y(Parcelable parcelable) {
        if (!parcelable.getClass().equals(f0.class)) {
            super.y(parcelable);
            return;
        }
        f0 f0Var = (f0) parcelable;
        super.y(f0Var.getSuperState());
        this.f3049d0 = f0Var.f21889e;
        this.f3050e0 = f0Var.f21890h;
        this.f0 = f0Var.f21891i;
        q();
    }

    @Override // androidx.preference.Preference
    public final Parcelable z() {
        this.S = true;
        AbsSavedState absSavedState = AbsSavedState.EMPTY_STATE;
        if (this.f2990z) {
            return absSavedState;
        }
        f0 f0Var = new f0(absSavedState);
        f0Var.f21889e = this.f3049d0;
        f0Var.f21890h = this.f3050e0;
        f0Var.f21891i = this.f0;
        return f0Var;
    }

    public SeekBarPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }
}
