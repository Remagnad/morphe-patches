package androidx.picker3.app;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.app.AppCompatDialogFragment;
import androidx.picker3.widget.SeslColorPicker;
import com.sec.android.app.launcher.R;
import f.n;
import w1.a;
import w1.b;

/* JADX INFO: loaded from: classes.dex */
public class SeslColorPickerDialogFragment extends AppCompatDialogFragment implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b f2818e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Integer f2819h = null;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int[] f2820i = null;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f2821j = false;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f2822k = false;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f2823l = false;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public SeslColorPicker f2824m;

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i6) {
        if (i6 == -2) {
            dialogInterface.dismiss();
            return;
        }
        if (i6 != -1) {
            return;
        }
        if (getDialog() != null && getDialog().getWindow() != null) {
            getDialog().getWindow().setSoftInputMode(3);
        }
        SeslColorPicker seslColorPicker = this.f2824m;
        Integer numA = seslColorPicker.f2831j.a();
        if (numA != null) {
            seslColorPicker.F.f2927a = Integer.valueOf(numA.intValue());
        }
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle != null) {
            this.f2820i = bundle.getIntArray("recently_used_colors");
            this.f2819h = (Integer) bundle.getSerializable("current_color");
            this.f2822k = bundle.getBoolean("opacity_bar_enabled");
        }
    }

    @Override // androidx.appcompat.app.AppCompatDialogFragment, androidx.fragment.app.DialogFragment
    public final Dialog onCreateDialog(Bundle bundle) {
        Context context = getContext();
        b bVar = new b(getActivity(), 0);
        this.f2818e = bVar;
        bVar.f(-1, context.getString(R.string.sesl_picker_done), this);
        this.f2818e.f(-2, context.getString(R.string.sesl_picker_cancel), this);
        return this.f2818e;
    }

    @Override // androidx.fragment.app.Fragment
    public final View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.f2824m = (SeslColorPicker) layoutInflater.inflate(R.layout.sesl_color_picker_oneui_3_dialog, (ViewGroup) null);
        if (getDialog() != null && getDialog().getWindow() != null) {
            getDialog().getWindow().setSoftInputMode(16);
        }
        Bundle arguments = getArguments();
        if (arguments != null) {
            a.f(arguments.getSerializable("color_set_listener"));
            this.f2819h = (Integer) arguments.getSerializable("current_color");
            this.f2820i = arguments.getIntArray("recently_used_colors");
            this.f2821j = arguments.getBoolean("show_opacity_bar");
            this.f2823l = arguments.getBoolean("show_only_spectrum");
        }
        if (this.f2819h != null) {
            this.f2824m.getRecentColorInfo().f2928b = this.f2819h;
        }
        if (this.f2820i != null) {
            this.f2824m.getRecentColorInfo().a(this.f2820i);
        }
        if (this.f2823l) {
            SeslColorPicker seslColorPicker = this.f2824m;
            seslColorPicker.f2843v.setVisibility(8);
            seslColorPicker.a();
            if (!seslColorPicker.f2835n) {
                seslColorPicker.f2835n = true;
            }
            seslColorPicker.f2840s.setVisibility(8);
            seslColorPicker.f2841t.setVisibility(0);
            seslColorPicker.L.setInputType(0);
            seslColorPicker.M.setInputType(0);
            seslColorPicker.O.setInputType(0);
            seslColorPicker.N.setInputType(0);
        }
        this.f2824m.setOpacityBarEnabled(this.f2822k);
        this.f2824m.h();
        this.f2824m.setOnColorChangedListener(null);
        this.f2824m.b(this.f2821j);
        b bVar = this.f2818e;
        SeslColorPicker seslColorPicker2 = this.f2824m;
        n nVar = bVar.f10088k;
        nVar.f10061h = seslColorPicker2;
        nVar.f10062i = 0;
        nVar.f10063j = false;
        return super.onCreateView(layoutInflater, viewGroup, bundle);
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public final void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        this.f2824m.getRecentColorInfo().f2928b = this.f2824m.getRecentColorInfo().f2927a;
        bundle.putIntArray("recently_used_colors", this.f2820i);
        bundle.putSerializable("current_color", this.f2819h);
        bundle.putBoolean("opacity_bar_enabled", this.f2822k);
    }
}
