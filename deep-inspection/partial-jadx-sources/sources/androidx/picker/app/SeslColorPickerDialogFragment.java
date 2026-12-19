package androidx.picker.app;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.app.AppCompatDialogFragment;
import androidx.picker.widget.SeslColorPicker;
import androidx.picker.widget.f1;
import com.sec.android.app.launcher.R;
import f.n;
import java.util.ArrayList;
import w1.a;
import w1.b;

/* JADX INFO: loaded from: classes.dex */
public class SeslColorPickerDialogFragment extends AppCompatDialogFragment implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b f2295e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Integer f2296h = null;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int[] f2297i = null;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f2298j = false;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public SeslColorPicker f2299k;

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i6) {
        if (i6 == -2) {
            dialogInterface.dismiss();
            return;
        }
        if (i6 != -1) {
            return;
        }
        SeslColorPicker seslColorPicker = this.f2299k;
        Integer numA = seslColorPicker.f2392i.a();
        if (numA != null) {
            seslColorPicker.f2407y.f2601a = Integer.valueOf(numA.intValue());
        }
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle != null) {
            this.f2297i = bundle.getIntArray("recently_used_colors");
            this.f2296h = (Integer) bundle.getSerializable("current_color");
            this.f2298j = bundle.getBoolean("opacity_bar_enabled");
        }
    }

    @Override // androidx.appcompat.app.AppCompatDialogFragment, androidx.fragment.app.DialogFragment
    public final Dialog onCreateDialog(Bundle bundle) {
        Context context = getContext();
        b bVar = new b(getActivity());
        this.f2295e = bVar;
        bVar.f(-1, context.getString(R.string.sesl_picker_done), this);
        this.f2295e.f(-2, context.getString(R.string.sesl_picker_cancel), this);
        return this.f2295e;
    }

    @Override // androidx.fragment.app.Fragment
    public final View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.f2299k = (SeslColorPicker) layoutInflater.inflate(R.layout.sesl_color_picker_dialog, (ViewGroup) null);
        Bundle arguments = getArguments();
        if (arguments != null) {
            a.f(arguments.getSerializable("color_set_listener"));
            this.f2296h = (Integer) arguments.getSerializable("current_color");
            this.f2297i = arguments.getIntArray("recently_used_colors");
        }
        if (this.f2296h != null) {
            this.f2299k.getRecentColorInfo().f2602b = this.f2296h;
        }
        if (this.f2297i != null) {
            f1 recentColorInfo = this.f2299k.getRecentColorInfo();
            int[] iArr = this.f2297i;
            recentColorInfo.getClass();
            if (iArr != null) {
                int length = iArr.length;
                ArrayList arrayList = recentColorInfo.f2604d;
                if (length <= 6) {
                    for (int i6 : iArr) {
                        arrayList.add(Integer.valueOf(i6));
                    }
                } else {
                    for (int i10 = 0; i10 < 6; i10++) {
                        arrayList.add(Integer.valueOf(iArr[i10]));
                    }
                }
            }
        }
        this.f2299k.setOpacityBarEnabled(this.f2298j);
        this.f2299k.e();
        this.f2299k.setOnColorChangedListener(null);
        b bVar = this.f2295e;
        SeslColorPicker seslColorPicker = this.f2299k;
        n nVar = bVar.f10088k;
        nVar.f10061h = seslColorPicker;
        nVar.f10062i = 0;
        nVar.f10063j = false;
        return super.onCreateView(layoutInflater, viewGroup, bundle);
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public final void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        this.f2299k.getRecentColorInfo().f2602b = this.f2299k.getRecentColorInfo().f2601a;
        bundle.putIntArray("recently_used_colors", this.f2297i);
        bundle.putSerializable("current_color", this.f2296h);
        bundle.putBoolean("opacity_bar_enabled", this.f2298j);
    }
}
