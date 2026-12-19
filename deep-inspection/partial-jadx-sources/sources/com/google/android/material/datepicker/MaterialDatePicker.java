package com.google.android.material.datepicker;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.fragment.app.DialogFragment;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.google.android.material.internal.CheckableImageButton;
import com.sec.android.app.launcher.R;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.WeakHashMap;
import y0.m1;
import y0.n0;
import y0.q0;
import y0.y0;
import y0.z1;

/* JADX INFO: loaded from: classes.dex */
public final class MaterialDatePicker<S> extends DialogFragment {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinkedHashSet f5131e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinkedHashSet f5132h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f5133i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public PickerFragment f5134j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public c f5135k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public MaterialCalendar f5136l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f5137m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public CharSequence f5138n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f5139o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f5140p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f5141q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public CharSequence f5142r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f5143s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public CharSequence f5144t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public CheckableImageButton f5145u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public w6.h f5146v;
    public Button w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f5147x;

    public MaterialDatePicker() {
        new LinkedHashSet();
        new LinkedHashSet();
        this.f5131e = new LinkedHashSet();
        this.f5132h = new LinkedHashSet();
    }

    public static int m(Context context) {
        Resources resources = context.getResources();
        int dimensionPixelOffset = resources.getDimensionPixelOffset(R.dimen.mtrl_calendar_content_padding);
        l lVar = new l(r.b());
        int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.mtrl_calendar_day_width);
        int dimensionPixelOffset2 = resources.getDimensionPixelOffset(R.dimen.mtrl_calendar_month_horizontal_padding);
        int i6 = lVar.f5181j;
        return ((i6 - 1) * dimensionPixelOffset2) + (dimensionPixelSize * i6) + (dimensionPixelOffset * 2);
    }

    public static boolean n(Context context) {
        return o(context, android.R.attr.windowFullscreen);
    }

    public static boolean o(Context context, int i6) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(xn.s.c0(context, R.attr.materialCalendarStyle, MaterialCalendar.class.getCanonicalName()).data, new int[]{i6});
        boolean z2 = typedArrayObtainStyledAttributes.getBoolean(0, false);
        typedArrayObtainStyledAttributes.recycle();
        return z2;
    }

    public final void l() {
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnCancelListener
    public final void onCancel(DialogInterface dialogInterface) {
        Iterator it = this.f5131e.iterator();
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
        this.f5133i = bundle.getInt("OVERRIDE_THEME_RES_ID");
        this.f5135k = (c) bundle.getParcelable("CALENDAR_CONSTRAINTS_KEY");
        this.f5137m = bundle.getInt("TITLE_TEXT_RES_ID_KEY");
        this.f5138n = bundle.getCharSequence("TITLE_TEXT_KEY");
        this.f5140p = bundle.getInt("INPUT_MODE_KEY");
        this.f5141q = bundle.getInt("POSITIVE_BUTTON_TEXT_RES_ID_KEY");
        this.f5142r = bundle.getCharSequence("POSITIVE_BUTTON_TEXT_KEY");
        this.f5143s = bundle.getInt("NEGATIVE_BUTTON_TEXT_RES_ID_KEY");
        this.f5144t = bundle.getCharSequence("NEGATIVE_BUTTON_TEXT_KEY");
    }

    @Override // androidx.fragment.app.DialogFragment
    public final Dialog onCreateDialog(Bundle bundle) {
        Context contextRequireContext = requireContext();
        requireContext();
        int i6 = this.f5133i;
        if (i6 == 0) {
            l();
            throw null;
        }
        Dialog dialog = new Dialog(contextRequireContext, i6);
        Context context = dialog.getContext();
        this.f5139o = n(context);
        int i10 = xn.s.c0(context, R.attr.colorSurface, MaterialDatePicker.class.getCanonicalName()).data;
        w6.h hVar = new w6.h(context, null, R.attr.materialCalendarStyle, 2132018635);
        this.f5146v = hVar;
        hVar.i(context);
        this.f5146v.k(ColorStateList.valueOf(i10));
        w6.h hVar2 = this.f5146v;
        View decorView = dialog.getWindow().getDecorView();
        WeakHashMap weakHashMap = y0.f25901a;
        hVar2.j(q0.i(decorView));
        return dialog;
    }

    @Override // androidx.fragment.app.Fragment
    public final View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(this.f5139o ? R.layout.mtrl_picker_fullscreen : R.layout.mtrl_picker_dialog, viewGroup);
        Context context = viewInflate.getContext();
        if (this.f5139o) {
            viewInflate.findViewById(R.id.mtrl_calendar_frame).setLayoutParams(new LinearLayout.LayoutParams(m(context), -2));
        } else {
            viewInflate.findViewById(R.id.mtrl_calendar_main_pane).setLayoutParams(new LinearLayout.LayoutParams(m(context), -1));
        }
        TextView textView = (TextView) viewInflate.findViewById(R.id.mtrl_picker_header_selection_text);
        WeakHashMap weakHashMap = y0.f25901a;
        n0.f(textView, 1);
        this.f5145u = (CheckableImageButton) viewInflate.findViewById(R.id.mtrl_picker_header_toggle);
        TextView textView2 = (TextView) viewInflate.findViewById(R.id.mtrl_picker_title_text);
        CharSequence charSequence = this.f5138n;
        if (charSequence != null) {
            textView2.setText(charSequence);
        } else {
            textView2.setText(this.f5137m);
        }
        this.f5145u.setTag("TOGGLE_BUTTON_TAG");
        CheckableImageButton checkableImageButton = this.f5145u;
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{android.R.attr.state_checked}, k9.c.E(context, R.drawable.material_ic_calendar_black_24dp));
        stateListDrawable.addState(new int[0], k9.c.E(context, R.drawable.material_ic_edit_black_24dp));
        checkableImageButton.setImageDrawable(stateListDrawable);
        this.f5145u.setChecked(this.f5140p != 0);
        y0.j(this.f5145u, null);
        CheckableImageButton checkableImageButton2 = this.f5145u;
        this.f5145u.setContentDescription(checkableImageButton2.isChecked() ? checkableImageButton2.getContext().getString(R.string.mtrl_picker_toggle_to_calendar_input_mode) : checkableImageButton2.getContext().getString(R.string.mtrl_picker_toggle_to_text_input_mode));
        this.f5145u.setOnClickListener(new k(this));
        this.w = (Button) viewInflate.findViewById(R.id.confirm_button);
        l();
        throw null;
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        Iterator it = this.f5132h.iterator();
        while (it.hasNext()) {
            ((DialogInterface.OnDismissListener) it.next()).onDismiss(dialogInterface);
        }
        ViewGroup viewGroup = (ViewGroup) getView();
        if (viewGroup != null) {
            viewGroup.removeAllViews();
        }
        super.onDismiss(dialogInterface);
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public final void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putInt("OVERRIDE_THEME_RES_ID", this.f5133i);
        bundle.putParcelable("DATE_SELECTOR_KEY", null);
        a aVar = new a(this.f5135k);
        l lVar = this.f5136l.f5123j;
        if (lVar != null) {
            aVar.f5155c = Long.valueOf(lVar.f5183l);
        }
        Bundle bundle2 = new Bundle();
        bundle2.putParcelable("DEEP_COPY_VALIDATOR_KEY", aVar.f5157e);
        l lVarB = l.b(aVar.f5153a);
        l lVarB2 = l.b(aVar.f5154b);
        b bVar = (b) bundle2.getParcelable("DEEP_COPY_VALIDATOR_KEY");
        Long l10 = aVar.f5155c;
        bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", new c(lVarB, lVarB2, bVar, l10 != null ? l.b(l10.longValue()) : null, aVar.f5156d));
        bundle.putInt("TITLE_TEXT_RES_ID_KEY", this.f5137m);
        bundle.putCharSequence("TITLE_TEXT_KEY", this.f5138n);
        bundle.putInt("POSITIVE_BUTTON_TEXT_RES_ID_KEY", this.f5141q);
        bundle.putCharSequence("POSITIVE_BUTTON_TEXT_KEY", this.f5142r);
        bundle.putInt("NEGATIVE_BUTTON_TEXT_RES_ID_KEY", this.f5143s);
        bundle.putCharSequence("NEGATIVE_BUTTON_TEXT_KEY", this.f5144t);
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public final void onStart() {
        PickerFragment materialTextInputPicker;
        super.onStart();
        Window window = requireDialog().getWindow();
        if (this.f5139o) {
            window.setLayout(-1, -1);
            window.setBackgroundDrawable(this.f5146v);
            if (!this.f5147x) {
                View viewFindViewById = requireView().findViewById(R.id.fullscreen_header);
                Integer numValueOf = viewFindViewById.getBackground() instanceof ColorDrawable ? Integer.valueOf(((ColorDrawable) viewFindViewById.getBackground()).getColor()) : null;
                boolean z2 = numValueOf == null || numValueOf.intValue() == 0;
                int iD = k9.a.D(window.getContext(), android.R.attr.colorBackground, TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR);
                if (z2) {
                    numValueOf = Integer.valueOf(iD);
                }
                Integer numValueOf2 = Integer.valueOf(iD);
                m1.a(window, false);
                window.getContext();
                window.getContext();
                window.setStatusBarColor(0);
                window.setNavigationBarColor(0);
                k9.a.o0(window, k9.a.V(0) || k9.a.V(numValueOf.intValue()));
                boolean z3 = k9.a.V(0) || k9.a.V(numValueOf2.intValue());
                window.getDecorView();
                new z1(window).l(z3);
                androidx.activity.result.j jVar = new androidx.activity.result.j(this, viewFindViewById.getLayoutParams().height, viewFindViewById, viewFindViewById.getPaddingTop());
                WeakHashMap weakHashMap = y0.f25901a;
                q0.u(viewFindViewById, jVar);
                this.f5147x = true;
            }
        } else {
            window.setLayout(-2, -2);
            int dimensionPixelOffset = getResources().getDimensionPixelOffset(R.dimen.mtrl_calendar_dialog_background_inset);
            Rect rect = new Rect(dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset);
            window.setBackgroundDrawable(new InsetDrawable((Drawable) this.f5146v, dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset, dimensionPixelOffset));
            window.getDecorView().setOnTouchListener(new n6.a(requireDialog(), rect));
        }
        requireContext();
        int i6 = this.f5133i;
        if (i6 == 0) {
            l();
            throw null;
        }
        l();
        c cVar = this.f5135k;
        MaterialCalendar materialCalendar = new MaterialCalendar();
        Bundle bundle = new Bundle();
        bundle.putInt("THEME_RES_ID_KEY", i6);
        bundle.putParcelable("GRID_SELECTOR_KEY", null);
        bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", cVar);
        bundle.putParcelable("CURRENT_MONTH_KEY", cVar.f5161j);
        materialCalendar.setArguments(bundle);
        this.f5136l = materialCalendar;
        if (this.f5145u.isChecked()) {
            l();
            c cVar2 = this.f5135k;
            materialTextInputPicker = new MaterialTextInputPicker();
            Bundle bundle2 = new Bundle();
            bundle2.putInt("THEME_RES_ID_KEY", i6);
            bundle2.putParcelable("DATE_SELECTOR_KEY", null);
            bundle2.putParcelable("CALENDAR_CONSTRAINTS_KEY", cVar2);
            materialTextInputPicker.setArguments(bundle2);
        } else {
            materialTextInputPicker = this.f5136l;
        }
        this.f5134j = materialTextInputPicker;
        l();
        getContext();
        throw null;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public final void onStop() {
        this.f5134j.f5150e.clear();
        super.onStop();
    }
}
