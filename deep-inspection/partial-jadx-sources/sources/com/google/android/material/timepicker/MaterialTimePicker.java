package com.google.android.material.timepicker;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Pair;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.fragment.app.DialogFragment;
import com.google.android.material.button.MaterialButton;
import com.sec.android.app.launcher.R;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.WeakHashMap;
import y0.q0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class MaterialTimePicker extends DialogFragment implements x {
    public l A;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public TimePickerView f5364k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ViewStub f5365l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public n f5366m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public s f5367n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public o f5368o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f5369p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f5370q;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public CharSequence f5372s;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public CharSequence f5374u;
    public CharSequence w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public MaterialButton f5376x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Button f5377y;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinkedHashSet f5360e = new LinkedHashSet();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinkedHashSet f5361h = new LinkedHashSet();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinkedHashSet f5362i = new LinkedHashSet();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final LinkedHashSet f5363j = new LinkedHashSet();

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f5371r = 0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f5373t = 0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f5375v = 0;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f5378z = 0;
    public int B = 0;

    public final void l(MaterialButton materialButton) {
        o oVar;
        Pair pair;
        if (materialButton == null || this.f5364k == null || this.f5365l == null) {
            return;
        }
        o oVar2 = this.f5368o;
        if (oVar2 != null) {
            oVar2.hide();
        }
        int i6 = this.f5378z;
        TimePickerView timePickerView = this.f5364k;
        ViewStub viewStub = this.f5365l;
        if (i6 == 0) {
            n nVar = this.f5366m;
            n nVar2 = nVar;
            if (nVar == null) {
                nVar2 = new n(timePickerView, this.A);
            }
            this.f5366m = nVar2;
            oVar = nVar2;
        } else {
            if (this.f5367n == null) {
                this.f5367n = new s((LinearLayout) viewStub.inflate(), this.A);
            }
            s sVar = this.f5367n;
            sVar.f5428k.setChecked(false);
            sVar.f5429l.setChecked(false);
            oVar = this.f5367n;
        }
        this.f5368o = oVar;
        oVar.show();
        this.f5368o.b();
        int i10 = this.f5378z;
        if (i10 == 0) {
            pair = new Pair(Integer.valueOf(this.f5369p), Integer.valueOf(R.string.material_timepicker_text_input_mode_description));
        } else {
            if (i10 != 1) {
                throw new IllegalArgumentException(android.support.v4.media.e.l("no icon for mode: ", i10));
            }
            pair = new Pair(Integer.valueOf(this.f5370q), Integer.valueOf(R.string.material_timepicker_clock_mode_description));
        }
        materialButton.setIconResource(((Integer) pair.first).intValue());
        materialButton.setContentDescription(getResources().getString(((Integer) pair.second).intValue()));
        materialButton.sendAccessibilityEvent(4);
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnCancelListener
    public final void onCancel(DialogInterface dialogInterface) {
        Iterator it = this.f5362i.iterator();
        while (it.hasNext()) {
            ((DialogInterface.OnCancelListener) it.next()).onCancel(dialogInterface);
        }
        super.onCancel(dialogInterface);
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle == null) {
            bundle = getArguments();
        }
        if (bundle == null) {
            return;
        }
        l lVar = (l) bundle.getParcelable("TIME_PICKER_TIME_MODEL");
        this.A = lVar;
        if (lVar == null) {
            this.A = new l(0, 0, 10, 0);
        }
        this.f5378z = bundle.getInt("TIME_PICKER_INPUT_MODE", 0);
        this.f5371r = bundle.getInt("TIME_PICKER_TITLE_RES", 0);
        this.f5372s = bundle.getCharSequence("TIME_PICKER_TITLE_TEXT");
        this.f5373t = bundle.getInt("TIME_PICKER_POSITIVE_BUTTON_TEXT_RES", 0);
        this.f5374u = bundle.getCharSequence("TIME_PICKER_POSITIVE_BUTTON_TEXT");
        this.f5375v = bundle.getInt("TIME_PICKER_NEGATIVE_BUTTON_TEXT_RES", 0);
        this.w = bundle.getCharSequence("TIME_PICKER_NEGATIVE_BUTTON_TEXT");
        this.B = bundle.getInt("TIME_PICKER_OVERRIDE_THEME_RES_ID", 0);
    }

    @Override // androidx.fragment.app.DialogFragment
    public final Dialog onCreateDialog(Bundle bundle) {
        Context contextRequireContext = requireContext();
        int i6 = this.B;
        if (i6 == 0) {
            TypedValue typedValueA0 = xn.s.a0(requireContext(), R.attr.materialTimePickerTheme);
            i6 = typedValueA0 == null ? 0 : typedValueA0.data;
        }
        Dialog dialog = new Dialog(contextRequireContext, i6);
        Context context = dialog.getContext();
        int i10 = xn.s.c0(context, R.attr.colorSurface, MaterialTimePicker.class.getCanonicalName()).data;
        w6.h hVar = new w6.h(context, null, R.attr.materialTimePickerStyle, 2132018691);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(null, d6.a.f8359z, R.attr.materialTimePickerStyle, 2132018691);
        this.f5370q = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        this.f5369p = typedArrayObtainStyledAttributes.getResourceId(1, 0);
        typedArrayObtainStyledAttributes.recycle();
        hVar.i(context);
        hVar.k(ColorStateList.valueOf(i10));
        Window window = dialog.getWindow();
        window.setBackgroundDrawable(hVar);
        window.requestFeature(1);
        window.setLayout(-2, -2);
        View decorView = window.getDecorView();
        WeakHashMap weakHashMap = y0.f25901a;
        hVar.j(q0.i(decorView));
        return dialog;
    }

    @Override // androidx.fragment.app.Fragment
    public final View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        ViewGroup viewGroup2 = (ViewGroup) layoutInflater.inflate(R.layout.material_timepicker_dialog, viewGroup);
        TimePickerView timePickerView = (TimePickerView) viewGroup2.findViewById(R.id.material_timepicker_view);
        this.f5364k = timePickerView;
        timePickerView.f5387n = this;
        this.f5365l = (ViewStub) viewGroup2.findViewById(R.id.material_textinput_timepicker);
        this.f5376x = (MaterialButton) viewGroup2.findViewById(R.id.material_timepicker_mode_button);
        TextView textView = (TextView) viewGroup2.findViewById(R.id.header_title);
        int i6 = this.f5371r;
        if (i6 != 0) {
            textView.setText(i6);
        } else if (!TextUtils.isEmpty(this.f5372s)) {
            textView.setText(this.f5372s);
        }
        l(this.f5376x);
        Button button = (Button) viewGroup2.findViewById(R.id.material_timepicker_ok_button);
        button.setOnClickListener(new h(this, 0));
        int i10 = this.f5373t;
        if (i10 != 0) {
            button.setText(i10);
        } else if (!TextUtils.isEmpty(this.f5374u)) {
            button.setText(this.f5374u);
        }
        Button button2 = (Button) viewGroup2.findViewById(R.id.material_timepicker_cancel_button);
        this.f5377y = button2;
        button2.setOnClickListener(new h(this, 1));
        int i11 = this.f5375v;
        if (i11 != 0) {
            this.f5377y.setText(i11);
        } else if (!TextUtils.isEmpty(this.w)) {
            this.f5377y.setText(this.w);
        }
        Button button3 = this.f5377y;
        if (button3 != null) {
            button3.setVisibility(isCancelable() ? 0 : 8);
        }
        this.f5376x.setOnClickListener(new h(this, 2));
        return viewGroup2;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public final void onDestroyView() {
        super.onDestroyView();
        this.f5368o = null;
        this.f5366m = null;
        this.f5367n = null;
        TimePickerView timePickerView = this.f5364k;
        if (timePickerView != null) {
            timePickerView.f5387n = null;
            this.f5364k = null;
        }
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        Iterator it = this.f5363j.iterator();
        while (it.hasNext()) {
            ((DialogInterface.OnDismissListener) it.next()).onDismiss(dialogInterface);
        }
        super.onDismiss(dialogInterface);
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public final void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putParcelable("TIME_PICKER_TIME_MODEL", this.A);
        bundle.putInt("TIME_PICKER_INPUT_MODE", this.f5378z);
        bundle.putInt("TIME_PICKER_TITLE_RES", this.f5371r);
        bundle.putCharSequence("TIME_PICKER_TITLE_TEXT", this.f5372s);
        bundle.putInt("TIME_PICKER_POSITIVE_BUTTON_TEXT_RES", this.f5373t);
        bundle.putCharSequence("TIME_PICKER_POSITIVE_BUTTON_TEXT", this.f5374u);
        bundle.putInt("TIME_PICKER_NEGATIVE_BUTTON_TEXT_RES", this.f5375v);
        bundle.putCharSequence("TIME_PICKER_NEGATIVE_BUTTON_TEXT", this.w);
        bundle.putInt("TIME_PICKER_OVERRIDE_THEME_RES_ID", this.B);
    }

    @Override // androidx.fragment.app.DialogFragment
    public final void setCancelable(boolean z2) {
        super.setCancelable(z2);
        Button button = this.f5377y;
        if (button != null) {
            button.setVisibility(isCancelable() ? 0 : 8);
        }
    }
}
