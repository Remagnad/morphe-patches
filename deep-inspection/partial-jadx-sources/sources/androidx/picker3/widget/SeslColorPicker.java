package androidx.picker3.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Color;
import android.graphics.Point;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.picker.widget.c0;
import com.google.android.material.tabs.TabLayout;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class SeslColorPicker extends LinearLayout {

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public static int f2825c0 = 6;
    public FrameLayout A;
    public SeslGradientColorSeekBar B;
    public SeslColorSwatchView C;
    public SeslColorSpectrumView D;
    public LinearLayout E;
    public final n F;
    public final ArrayList G;
    public final ArrayList H;
    public String[] I;
    public EditText J;
    public EditText K;
    public EditText L;
    public EditText M;
    public EditText N;
    public EditText O;
    public EditText P;
    public boolean Q;
    public boolean R;
    public boolean S;
    public boolean T;
    public boolean U;
    public boolean V;
    public boolean W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final h f2826a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final f f2827b0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int[] f2828e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f2829h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Resources f2830i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final c0 f2831j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f2832k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f2833l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final boolean f2834m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f2835n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public k f2836o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public String f2837p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public ImageView f2838q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public ImageView f2839r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public FrameLayout f2840s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public FrameLayout f2841t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public LinearLayout f2842u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final TabLayout f2843v;
    public GradientDrawable w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public GradientDrawable f2844x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final HorizontalScrollView f2845y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public SeslOpacitySeekBar f2846z;

    /* JADX WARN: Code duplicated, block: B:69:0x0370  */
    public SeslColorPicker(Context context, AttributeSet attributeSet) {
        boolean z2;
        super(context, attributeSet);
        this.f2828e = new int[]{320, 360, 411};
        int i6 = 0;
        this.f2832k = false;
        this.f2833l = false;
        this.f2835n = false;
        this.H = new ArrayList();
        this.I = null;
        this.R = false;
        this.S = false;
        this.T = false;
        this.U = false;
        this.V = false;
        this.W = false;
        this.f2826a0 = new h(this);
        this.f2827b0 = new f(this);
        this.f2829h = context;
        this.f2830i = getResources();
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(R.attr.isLightTheme, typedValue, true);
        this.f2834m = typedValue.data != 0;
        LayoutInflater.from(context).inflate(R.layout.sesl_color_picker_oneui_3_layout, this);
        this.f2845y = (HorizontalScrollView) findViewById(R.id.horizontal_scroll_view);
        n nVar = new n();
        this.F = nVar;
        this.G = nVar.f2930d;
        TabLayout tabLayout = (TabLayout) findViewById(R.id.sesl_color_picker_tab_layout);
        this.f2843v = tabLayout;
        if (tabLayout.V == 1) {
            tabLayout.V = 2;
            tabLayout.f5268p = tabLayout.getResources().getColorStateList(k9.a.a0(tabLayout.getContext()) ? R.color.sesl_tablayout_subtab_text_color_light : R.color.sesl_tablayout_subtab_text_color_dark);
            ArrayList arrayList = tabLayout.f5256j;
            if (arrayList.size() > 0) {
                int selectedTabPosition = tabLayout.getSelectedTabPosition();
                ArrayList arrayList2 = new ArrayList(arrayList.size());
                for (int i10 = 0; i10 < arrayList.size(); i10++) {
                    z6.g gVarM = tabLayout.m();
                    gVarM.f26221c = ((z6.g) arrayList.get(i10)).f26221c;
                    gVarM.f26220b = ((z6.g) arrayList.get(i10)).f26220b;
                    gVarM.f26224f = ((z6.g) arrayList.get(i10)).f26224f;
                    gVarM.f26228j = ((z6.g) arrayList.get(i10)).f26228j;
                    if (i10 == selectedTabPosition) {
                        gVarM.a();
                    }
                    gVarM.f26226h.f();
                    arrayList2.add(gVarM);
                }
                tabLayout.o();
                int i11 = 0;
                while (i11 < arrayList2.size()) {
                    tabLayout.d((z6.g) arrayList2.get(i11), arrayList.size(), i11 == selectedTabPosition);
                    if (arrayList.get(i11) != null) {
                        ((z6.g) arrayList.get(i11)).f26226h.f();
                    }
                    i11++;
                }
                arrayList2.clear();
            }
        }
        z6.g gVarL = this.f2843v.l(0);
        if (gVarL != null) {
            gVarL.a();
        }
        this.f2831j = new c0(1);
        Resources resources = this.f2830i;
        if (resources.getConfiguration().orientation == 1) {
            DisplayMetrics displayMetrics = resources.getDisplayMetrics();
            float f10 = displayMetrics.density;
            if (f10 % 1.0f != 0.0f) {
                float f11 = displayMetrics.widthPixels;
                int i12 = (int) (f11 / f10);
                int[] iArr = this.f2828e;
                int length = iArr.length;
                int i13 = 0;
                while (true) {
                    if (i13 >= length) {
                        z2 = false;
                        break;
                    } else {
                        if (iArr[i13] == i12) {
                            z2 = true;
                            break;
                        }
                        i13++;
                    }
                }
                if (z2) {
                    int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.sesl_color_picker_seekbar_width);
                    if (f11 < (resources.getDimensionPixelSize(R.dimen.sesl_color_picker_oneui_3_dialog_padding_left) * 2) + dimensionPixelSize) {
                        int i14 = (int) ((f11 - dimensionPixelSize) / 2.0f);
                        ((LinearLayout) findViewById(R.id.sesl_color_picker_main_content_container)).setPadding(i14, resources.getDimensionPixelSize(R.dimen.sesl_color_picker_oneui_3_dialog_padding_top), i14, resources.getDimensionPixelSize(R.dimen.sesl_color_picker_oneui_3_dialog_padding_bottom));
                    }
                }
            }
        }
        this.f2838q = (ImageView) findViewById(R.id.sesl_color_picker_current_color_view);
        this.f2839r = (ImageView) findViewById(R.id.sesl_color_picker_picked_color_view);
        this.K = (EditText) findViewById(R.id.sesl_color_seek_bar_opacity_value_edit_view);
        this.J = (EditText) findViewById(R.id.sesl_color_seek_bar_saturation_value_edit_view);
        this.K.setPrivateImeOptions("disableDirectWriting=true;");
        this.J.setPrivateImeOptions("disableDirectWriting=true;");
        this.K.setTag(1);
        this.Q = true;
        this.w = (GradientDrawable) this.f2839r.getBackground();
        Integer numA = this.f2831j.a();
        if (numA != null) {
            this.w.setColor(numA.intValue());
        }
        this.f2844x = (GradientDrawable) this.f2838q.getBackground();
        this.f2843v.c(this.f2826a0);
        this.K.addTextChangedListener(new d(this, 1));
        this.K.setOnFocusChangeListener(new g(this, 0));
        this.K.setOnEditorActionListener(new c(this, 1));
        this.C = (SeslColorSwatchView) findViewById(R.id.sesl_color_picker_color_swatch_view);
        this.f2840s = (FrameLayout) findViewById(R.id.sesl_color_picker_color_swatch_view_container);
        this.C.f2867h = new i(this);
        this.f2842u = (LinearLayout) findViewById(R.id.sesl_color_picker_saturation_layout);
        this.B = (SeslGradientColorSeekBar) findViewById(R.id.sesl_color_picker_saturation_seekbar);
        FrameLayout frameLayout = (FrameLayout) findViewById(R.id.sesl_color_picker_saturation_seekbar_container);
        SeslGradientColorSeekBar seslGradientColorSeekBar = this.B;
        Integer numA2 = this.f2831j.a();
        seslGradientColorSeekBar.setMax(100);
        if (numA2 != null) {
            seslGradientColorSeekBar.a(numA2.intValue());
        }
        seslGradientColorSeekBar.setProgressDrawable(seslGradientColorSeekBar.f2885e);
        seslGradientColorSeekBar.setThumb(seslGradientColorSeekBar.getContext().getDrawable(R.drawable.sesl_color_picker_seekbar_cursor));
        seslGradientColorSeekBar.setThumbOffset(0);
        this.B.setOnSeekBarChangeListener(new j(this, i6));
        this.B.setOnTouchListener(new a(this, 0));
        StringBuilder sb2 = new StringBuilder();
        Resources resources2 = this.f2830i;
        sb2.append(resources2.getString(R.string.sesl_color_picker_hue_and_saturation));
        sb2.append(", ");
        sb2.append(resources2.getString(R.string.sesl_color_picker_slider));
        sb2.append(", ");
        sb2.append(resources2.getString(R.string.sesl_color_picker_double_tap_to_select));
        frameLayout.setContentDescription(sb2.toString());
        a();
        b(false);
        this.E = (LinearLayout) findViewById(R.id.sesl_color_picker_used_color_item_list_layout);
        Resources resources3 = this.f2830i;
        this.I = new String[]{resources3.getString(R.string.sesl_color_picker_color_one), resources3.getString(R.string.sesl_color_picker_color_two), resources3.getString(R.string.sesl_color_picker_color_three), resources3.getString(R.string.sesl_color_picker_color_four), resources3.getString(R.string.sesl_color_picker_color_five), resources3.getString(R.string.sesl_color_picker_color_six), resources3.getString(R.string.sesl_color_picker_color_seven)};
        int i15 = this.f2834m ? R.color.sesl_color_picker_used_color_item_empty_slot_color_light : R.color.sesl_color_picker_used_color_item_empty_slot_color_dark;
        Object obj = n0.g.f17990a;
        Context context2 = this.f2829h;
        int iA = o0.c.a(context2, i15);
        if (resources3.getConfiguration().orientation != 2) {
            f2825c0 = 6;
        } else if ((context2.getResources().getConfiguration().screenLayout & 15) >= 3) {
            f2825c0 = 6;
        } else {
            f2825c0 = 7;
        }
        for (int i16 = 0; i16 < f2825c0; i16++) {
            View childAt = this.E.getChildAt(i16);
            e(childAt, Integer.valueOf(iA));
            childAt.setFocusable(false);
            childAt.setClickable(false);
        }
        f();
        Integer numA3 = this.f2831j.a();
        if (numA3 != null) {
            c(numA3.intValue());
        }
        this.L = (EditText) findViewById(R.id.sesl_color_hex_edit_text);
        this.M = (EditText) findViewById(R.id.sesl_color_red_edit_text);
        this.O = (EditText) findViewById(R.id.sesl_color_blue_edit_text);
        this.N = (EditText) findViewById(R.id.sesl_color_green_edit_text);
        this.M.setPrivateImeOptions("disableDirectWriting=true;");
        this.O.setPrivateImeOptions("disableDirectWriting=true;");
        this.N.setPrivateImeOptions("disableDirectWriting=true;");
        EditText editText = this.M;
        ArrayList<EditText> arrayList3 = this.H;
        arrayList3.add(editText);
        arrayList3.add(this.N);
        arrayList3.add(this.O);
        arrayList3.add(this.L);
        this.L.addTextChangedListener(new d(this, 0));
        this.f2837p = "";
        for (int i17 = 0; i17 < arrayList3.size() - 1; i17++) {
            EditText editText2 = (EditText) arrayList3.get(i17);
            editText2.addTextChangedListener(new e(this, editText2));
        }
        for (EditText editText3 : arrayList3) {
            editText3.setOnFocusChangeListener(new b(this, editText3));
        }
        this.O.setOnEditorActionListener(new c(this, 0));
    }

    public final void a() {
        this.D = (SeslColorSpectrumView) findViewById(R.id.sesl_color_picker_color_spectrum_view);
        this.f2841t = (FrameLayout) findViewById(R.id.sesl_color_picker_color_spectrum_view_container);
        this.J.setText("" + String.format(Locale.getDefault(), "%d", Integer.valueOf(this.B.getProgress())));
        this.D.f2860t = new i(this);
        this.J.addTextChangedListener(new d(this, 2));
        this.J.setOnFocusChangeListener(new g(this, 1));
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void b(boolean z2) {
        this.f2846z = (SeslOpacitySeekBar) findViewById(R.id.sesl_color_picker_opacity_seekbar);
        this.A = (FrameLayout) findViewById(R.id.sesl_color_picker_opacity_seekbar_container);
        LinearLayout linearLayout = (LinearLayout) findViewById(R.id.sesl_color_picker_opacity_layout);
        if (z2) {
            linearLayout.setVisibility(0);
        } else {
            linearLayout.setVisibility(8);
        }
        if (!this.f2833l) {
            this.f2846z.setVisibility(8);
            this.A.setVisibility(8);
        }
        SeslOpacitySeekBar seslOpacitySeekBar = this.f2846z;
        Integer numA = this.f2831j.a();
        seslOpacitySeekBar.setMax(ScoverState.TYPE_NFC_SMART_COVER);
        if (numA != null) {
            seslOpacitySeekBar.b(numA.intValue());
        }
        GradientDrawable gradientDrawable = (GradientDrawable) seslOpacitySeekBar.getContext().getDrawable(R.drawable.sesl_color_picker_opacity_seekbar);
        seslOpacitySeekBar.f2887e = gradientDrawable;
        seslOpacitySeekBar.setProgressDrawable(gradientDrawable);
        seslOpacitySeekBar.setThumb(seslOpacitySeekBar.getContext().getResources().getDrawable(R.drawable.sesl_color_picker_seekbar_cursor));
        seslOpacitySeekBar.setThumbOffset(0);
        this.f2846z.setOnSeekBarChangeListener(new j(this, 1));
        this.f2846z.setOnTouchListener(new a(this, 1));
        FrameLayout frameLayout = this.A;
        StringBuilder sb2 = new StringBuilder();
        Resources resources = this.f2830i;
        sb2.append(resources.getString(R.string.sesl_color_picker_opacity));
        sb2.append(", ");
        sb2.append(resources.getString(R.string.sesl_color_picker_slider));
        sb2.append(", ");
        sb2.append(resources.getString(R.string.sesl_color_picker_double_tap_to_select));
        frameLayout.setContentDescription(sb2.toString());
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void c(int i6) {
        GradientDrawable gradientDrawable;
        c0 c0Var = this.f2831j;
        c0Var.c(i6);
        SeslColorSwatchView seslColorSwatchView = this.C;
        if (seslColorSwatchView != null) {
            Point pointB = seslColorSwatchView.b(i6);
            boolean z2 = seslColorSwatchView.f2878s;
            Point point = seslColorSwatchView.f2874o;
            if (z2) {
                point.set(pointB.x, pointB.y);
            }
            if (seslColorSwatchView.f2878s) {
                seslColorSwatchView.A = r0.a.j(i6, ScoverState.TYPE_NFC_SMART_COVER);
                seslColorSwatchView.d(seslColorSwatchView.f2870k);
                seslColorSwatchView.c(seslColorSwatchView.f2869j);
                seslColorSwatchView.invalidate();
                seslColorSwatchView.f2875p = (point.y * 11) + point.x;
            } else {
                seslColorSwatchView.f2875p = -1;
            }
        }
        SeslColorSpectrumView seslColorSpectrumView = this.D;
        if (seslColorSpectrumView != null) {
            seslColorSpectrumView.a(i6);
        }
        SeslGradientColorSeekBar seslGradientColorSeekBar = this.B;
        if (seslGradientColorSeekBar != null && (gradientDrawable = seslGradientColorSeekBar.f2885e) != null) {
            seslGradientColorSeekBar.a(i6);
            gradientDrawable.setColors(seslGradientColorSeekBar.f2886h);
            seslGradientColorSeekBar.setProgressDrawable(gradientDrawable);
        }
        SeslOpacitySeekBar seslOpacitySeekBar = this.f2846z;
        if (seslOpacitySeekBar != null) {
            seslOpacitySeekBar.b(i6);
            seslOpacitySeekBar.f2887e.setColors(seslOpacitySeekBar.f2888h);
            seslOpacitySeekBar.setProgressDrawable(seslOpacitySeekBar.f2887e);
        }
        GradientDrawable gradientDrawable2 = this.w;
        if (gradientDrawable2 != null) {
            gradientDrawable2.setColor(i6);
            d(i6, 1);
        }
        if (this.D != null) {
            float f10 = c0Var.f2531d[2];
            int i10 = c0Var.f2530c;
            c0Var.d(1.0f);
            c0Var.b(ScoverState.TYPE_NFC_SMART_COVER);
            this.D.b(c0Var.a().intValue());
            c0Var.d(f10);
            c0Var.b(i10);
        }
        SeslOpacitySeekBar seslOpacitySeekBar2 = this.f2846z;
        if (seslOpacitySeekBar2 != null) {
            int iCeil = (int) Math.ceil((seslOpacitySeekBar2.getProgress() * 100) / 255.0f);
            this.K.setText("" + String.format(Locale.getDefault(), "%d", Integer.valueOf(iCeil)));
            this.K.setSelection(String.valueOf(iCeil).length());
        }
    }

    public final void d(int i6, int i10) {
        StringBuilder sb2 = new StringBuilder();
        StringBuilder sb3 = new StringBuilder();
        SeslColorSwatchView seslColorSwatchView = this.C;
        if (seslColorSwatchView != null) {
            sb3 = seslColorSwatchView.a(i6);
        }
        if (sb3 != null) {
            sb2.append(", ");
            sb2.append((CharSequence) sb3);
        }
        Resources resources = this.f2830i;
        if (i10 == 0) {
            sb2.insert(0, resources.getString(R.string.sesl_color_picker_current));
        } else {
            if (i10 != 1) {
                return;
            }
            sb2.insert(0, resources.getString(R.string.sesl_color_picker_new));
        }
    }

    public final void e(View view, Integer num) {
        GradientDrawable gradientDrawable = (GradientDrawable) this.f2829h.getDrawable(this.f2834m ? R.drawable.sesl_color_picker_used_color_item_slot_light : R.drawable.sesl_color_picker_used_color_item_slot_dark);
        if (num != null) {
            gradientDrawable.setColor(num.intValue());
        }
        view.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.argb(61, 0, 0, 0)}), gradientDrawable, null));
        view.setOnClickListener(this.f2827b0);
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void f() {
        c0 c0Var = this.f2831j;
        Integer numA = c0Var.a();
        if (numA != null) {
            SeslOpacitySeekBar seslOpacitySeekBar = this.f2846z;
            if (seslOpacitySeekBar != null) {
                seslOpacitySeekBar.a(numA.intValue(), c0Var.f2530c);
                int progress = this.f2846z.getProgress();
                this.K.setText("" + String.format(Locale.getDefault(), "%d", Integer.valueOf(progress)));
                this.K.setSelection(String.valueOf(progress).length());
            }
            GradientDrawable gradientDrawable = this.w;
            if (gradientDrawable != null) {
                gradientDrawable.setColor(numA.intValue());
                d(numA.intValue(), 1);
            }
            k kVar = this.f2836o;
            if (kVar != null) {
                ((n0.f) kVar).e(numA.intValue());
            }
            SeslColorSpectrumView seslColorSpectrumView = this.D;
            if (seslColorSpectrumView != null) {
                seslColorSpectrumView.b(numA.intValue());
                this.D.a(numA.intValue());
            }
            SeslGradientColorSeekBar seslGradientColorSeekBar = this.B;
            if (seslGradientColorSeekBar != null) {
                int progress2 = seslGradientColorSeekBar.getProgress();
                SeslGradientColorSeekBar seslGradientColorSeekBar2 = this.B;
                int iIntValue = numA.intValue();
                GradientDrawable gradientDrawable2 = seslGradientColorSeekBar2.f2885e;
                if (gradientDrawable2 != null) {
                    int iJ = r0.a.j(iIntValue, ScoverState.TYPE_NFC_SMART_COVER);
                    boolean zEquals = String.format("%08x", Integer.valueOf(iJ & (-1))).substring(2).equals(seslGradientColorSeekBar2.getResources().getString(R.string.sesl_color_black_000000));
                    int[] iArr = seslGradientColorSeekBar2.f2886h;
                    if (zEquals) {
                        iArr[1] = Color.parseColor("#" + seslGradientColorSeekBar2.getResources().getString(R.string.sesl_color_white_ffffff));
                    } else {
                        iArr[1] = iJ;
                    }
                    gradientDrawable2.setColors(iArr);
                    seslGradientColorSeekBar2.setProgressDrawable(gradientDrawable2);
                    float[] fArr = {0.0f, 0.0f, 1.0f};
                    Color.colorToHSV(iJ, fArr);
                    float f10 = fArr[2];
                    iArr[1] = Color.HSVToColor(fArr);
                    seslGradientColorSeekBar2.setProgress(Math.round(f10 * seslGradientColorSeekBar2.getMax()));
                }
                this.T = true;
                this.J.setText("" + String.format(Locale.getDefault(), "%d", Integer.valueOf(progress2)));
                this.J.setSelection(String.valueOf(progress2).length());
                this.T = false;
            }
        }
    }

    public final void g(int i6) {
        if (i6 != 0) {
            String str = String.format("%08x", Integer.valueOf(i6 & (-1)));
            String strSubstring = str.substring(2, str.length());
            this.L.setText("" + strSubstring.toUpperCase());
            EditText editText = this.L;
            editText.setSelection(editText.getText().length());
            int color = Color.parseColor("#".concat(strSubstring));
            this.M.setText("" + Color.red(color));
            this.O.setText("" + Color.blue(color));
            this.N.setText("" + Color.green(color));
        }
    }

    public n getRecentColorInfo() {
        return this.F;
    }

    public final void h() {
        ArrayList arrayList = this.G;
        int size = arrayList != null ? arrayList.size() : 0;
        StringBuilder sb2 = new StringBuilder(", ");
        Resources resources = this.f2830i;
        sb2.append(resources.getString(R.string.sesl_color_picker_option));
        String string = sb2.toString();
        if (resources.getConfiguration().orientation == 2) {
            f2825c0 = 7;
        } else {
            f2825c0 = 6;
        }
        for (int i6 = 0; i6 < f2825c0; i6++) {
            View childAt = this.E.getChildAt(i6);
            if (i6 < size) {
                int iIntValue = ((Integer) arrayList.get(i6)).intValue();
                e(childAt, Integer.valueOf(iIntValue));
                StringBuilder sb3 = new StringBuilder();
                sb3.append((CharSequence) this.C.a(iIntValue));
                sb3.insert(0, this.I[i6] + string + ", ");
                childAt.setContentDescription(sb3);
                childAt.setFocusable(true);
                childAt.setClickable(true);
            }
        }
        n nVar = this.F;
        Integer num = nVar.f2928b;
        if (num != null) {
            int iIntValue2 = num.intValue();
            this.f2844x.setColor(iIntValue2);
            d(iIntValue2, 0);
            this.w.setColor(iIntValue2);
            c(iIntValue2);
            g(this.f2844x.getColor().getDefaultColor());
        } else if (size != 0) {
            int iIntValue3 = ((Integer) arrayList.get(0)).intValue();
            this.f2844x.setColor(iIntValue3);
            d(iIntValue3, 0);
            this.w.setColor(iIntValue3);
            c(iIntValue3);
            g(this.f2844x.getColor().getDefaultColor());
        }
        Integer num2 = nVar.f2929c;
        if (num2 != null) {
            int iIntValue4 = num2.intValue();
            this.w.setColor(iIntValue4);
            c(iIntValue4);
            g(this.w.getColor().getDefaultColor());
        }
    }

    public void setOnColorChangedListener(k kVar) {
        this.f2836o = kVar;
    }

    public void setOpacityBarEnabled(boolean z2) {
        this.f2833l = z2;
        if (z2) {
            this.f2846z.setVisibility(0);
            this.A.setVisibility(0);
        }
    }
}
