package r2;

import android.content.Context;
import android.content.DialogInterface;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.picker3.widget.SeslColorPicker;
import com.sec.android.app.launcher.R;
import f.n;
import f.p;

/* JADX INFO: loaded from: classes.dex */
public class b extends p implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Integer f21103l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final SeslColorPicker f21104m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final a f21105n;

    public b(Context context, a aVar, int i6, int[] iArr, boolean z2) {
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(R.attr.isLightTheme, typedValue, true);
        super(context, typedValue.data != 0 ? 2132018177 : 2132018174);
        this.f21103l = null;
        Context context2 = getContext();
        View viewInflate = LayoutInflater.from(context2).inflate(R.layout.sesl_color_picker_oneui_3_dialog, (ViewGroup) null);
        n nVar = this.f10088k;
        nVar.f10061h = viewInflate;
        nVar.f10062i = 0;
        nVar.f10063j = false;
        f(-1, context2.getString(R.string.sesl_picker_done), this);
        f(-2, context2.getString(R.string.sesl_picker_cancel), this);
        requestWindowFeature(1);
        getWindow().setSoftInputMode(16);
        this.f21105n = aVar;
        SeslColorPicker seslColorPicker = (SeslColorPicker) viewInflate.findViewById(R.id.sesl_color_picker_content_view);
        this.f21104m = seslColorPicker;
        seslColorPicker.getRecentColorInfo().a(iArr);
        seslColorPicker.getRecentColorInfo().f2928b = Integer.valueOf(i6);
        this.f21103l = Integer.valueOf(i6);
        seslColorPicker.h();
        seslColorPicker.b(z2);
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i6) {
        Integer num;
        if (i6 == -1) {
            getWindow().setSoftInputMode(3);
            SeslColorPicker seslColorPicker = this.f21104m;
            Integer numA = seslColorPicker.f2831j.a();
            if (numA != null) {
                seslColorPicker.F.f2927a = Integer.valueOf(numA.intValue());
            }
            a aVar = this.f21105n;
            if (aVar != null) {
                if (seslColorPicker.f2832k || (num = this.f21103l) == null) {
                    aVar.b(seslColorPicker.getRecentColorInfo().f2927a.intValue());
                } else {
                    aVar.b(num.intValue());
                }
            }
        }
    }
}
