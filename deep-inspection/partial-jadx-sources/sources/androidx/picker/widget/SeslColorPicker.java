package androidx.picker.widget;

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
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class SeslColorPicker extends LinearLayout {
    public String[] A;
    public final a0 B;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f2390e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Resources f2391h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final c0 f2392i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f2393j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f2394k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final float f2395l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public View f2396m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public View f2397n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ImageView f2398o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public ImageView f2399p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public GradientDrawable f2400q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public GradientDrawable f2401r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public SeslOpacitySeekBar f2402s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public FrameLayout f2403t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public SeslColorSwatchView f2404u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public LinearLayout f2405v;
    public TextView w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public View f2406x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final f1 f2407y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final ArrayList f2408z;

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
    public SeslColorPicker(Context context, AttributeSet attributeSet) {
        boolean z2;
        super(context, attributeSet);
        int[] iArr = {320, 360, 411};
        this.f2393j = false;
        this.A = null;
        this.B = new a0(this, 0);
        this.f2390e = context;
        Resources resources = getResources();
        this.f2391h = resources;
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(R.attr.isLightTheme, typedValue, true);
        this.f2394k = typedValue.data != 0;
        this.f2395l = resources.getConfiguration().fontScale;
        LayoutInflater.from(context).inflate(R.layout.sesl_color_picker_layout, this);
        f1 f1Var = new f1();
        this.f2407y = f1Var;
        this.f2408z = f1Var.f2604d;
        this.f2392i = new c0(0);
        if (resources.getConfiguration().orientation == 1) {
            DisplayMetrics displayMetrics = resources.getDisplayMetrics();
            float f10 = displayMetrics.density;
            if (f10 % 1.0f != 0.0f) {
                float f11 = displayMetrics.widthPixels;
                int i6 = (int) (f11 / f10);
                int i10 = 0;
                while (true) {
                    if (i10 >= 3) {
                        z2 = false;
                        break;
                    } else {
                        if (iArr[i10] == i6) {
                            z2 = true;
                            break;
                        }
                        i10++;
                    }
                }
                if (z2) {
                    int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.sesl_color_picker_seekbar_width);
                    if (f11 < (resources.getDimensionPixelSize(R.dimen.sesl_color_picker_dialog_padding_left) * 2) + dimensionPixelSize) {
                        int i11 = (int) ((f11 - dimensionPixelSize) / 2.0f);
                        ((LinearLayout) findViewById(R.id.sesl_color_picker_main_content_container)).setPadding(i11, resources.getDimensionPixelSize(R.dimen.sesl_color_picker_dialog_padding_top), i11, resources.getDimensionPixelSize(R.dimen.sesl_color_picker_dialog_padding_bottom));
                    }
                }
            }
        }
        this.f2398o = (ImageView) findViewById(R.id.sesl_color_picker_current_color_view);
        this.f2399p = (ImageView) findViewById(R.id.sesl_color_picker_picked_color_view);
        int i12 = this.f2394k ? R.color.sesl_color_picker_selected_color_item_text_color_light : R.color.sesl_color_picker_selected_color_item_text_color_dark;
        Resources resources2 = this.f2391h;
        int color = resources2.getColor(i12);
        TextView textView = (TextView) findViewById(R.id.sesl_color_picker_current_color_text);
        textView.setTextColor(color);
        TextView textView2 = (TextView) findViewById(R.id.sesl_color_picker_picked_color_text);
        textView2.setTextColor(color);
        float f12 = this.f2395l;
        if (f12 > 1.2f) {
            double dimensionPixelOffset = resources2.getDimensionPixelOffset(R.dimen.sesl_color_picker_selected_color_text_size) / f12;
            textView.setTextSize(0, (float) Math.floor(Math.ceil(dimensionPixelOffset) * 1.2000000476837158d));
            textView2.setTextSize(0, (float) Math.floor(Math.ceil(dimensionPixelOffset) * 1.2000000476837158d));
        }
        this.f2396m = findViewById(R.id.sesl_color_picker_current_color_focus);
        this.f2397n = findViewById(R.id.sesl_color_picker_picked_color_focus);
        this.f2400q = (GradientDrawable) this.f2399p.getBackground();
        Integer numA = this.f2392i.a();
        if (numA != null) {
            this.f2400q.setColor(numA.intValue());
        }
        this.f2401r = (GradientDrawable) this.f2398o.getBackground();
        SeslColorSwatchView seslColorSwatchView = (SeslColorSwatchView) findViewById(R.id.sesl_color_picker_color_swatch_view);
        this.f2404u = seslColorSwatchView;
        seslColorSwatchView.f2409e = new f0(this);
        this.f2402s = (SeslOpacitySeekBar) findViewById(R.id.sesl_color_picker_opacity_seekbar);
        this.f2403t = (FrameLayout) findViewById(R.id.sesl_color_picker_opacity_seekbar_container);
        if (!this.f2393j) {
            this.f2402s.setVisibility(8);
            this.f2403t.setVisibility(8);
        }
        SeslOpacitySeekBar seslOpacitySeekBar = this.f2402s;
        Integer numA2 = this.f2392i.a();
        seslOpacitySeekBar.setMax(ScoverState.TYPE_NFC_SMART_COVER);
        if (numA2 != null) {
            seslOpacitySeekBar.a(numA2.intValue());
        }
        GradientDrawable gradientDrawable = (GradientDrawable) seslOpacitySeekBar.getContext().getDrawable(R.drawable.sesl_color_picker_opacity_seekbar);
        seslOpacitySeekBar.f2488e = gradientDrawable;
        seslOpacitySeekBar.setProgressDrawable(gradientDrawable);
        seslOpacitySeekBar.setThumb(seslOpacitySeekBar.getContext().getResources().getDrawable(R.drawable.sesl_color_picker_seekbar_cursor));
        seslOpacitySeekBar.setThumbOffset(0);
        this.f2402s.setOnSeekBarChangeListener(new y(this));
        this.f2402s.setOnTouchListener(new z(0, this));
        FrameLayout frameLayout = this.f2403t;
        StringBuilder sb2 = new StringBuilder();
        Resources resources3 = this.f2391h;
        sb2.append(resources3.getString(R.string.sesl_color_picker_opacity));
        sb2.append(", ");
        sb2.append(resources3.getString(R.string.sesl_color_picker_slider));
        sb2.append(", ");
        sb2.append(resources3.getString(R.string.sesl_color_picker_double_tap_to_select));
        frameLayout.setContentDescription(sb2.toString());
        this.f2405v = (LinearLayout) findViewById(R.id.sesl_color_picker_used_color_item_list_layout);
        this.w = (TextView) findViewById(R.id.sesl_color_picker_used_color_divider_text);
        this.f2406x = findViewById(R.id.sesl_color_picker_recently_divider);
        Resources resources4 = this.f2391h;
        this.A = new String[]{resources4.getString(R.string.sesl_color_picker_color_one), resources4.getString(R.string.sesl_color_picker_color_two), resources4.getString(R.string.sesl_color_picker_color_three), resources4.getString(R.string.sesl_color_picker_color_four), resources4.getString(R.string.sesl_color_picker_color_five), resources4.getString(R.string.sesl_color_picker_color_six)};
        boolean z3 = this.f2394k;
        int i13 = z3 ? R.color.sesl_color_picker_used_color_item_empty_slot_color_light : R.color.sesl_color_picker_used_color_item_empty_slot_color_dark;
        Object obj = n0.g.f17990a;
        Context context2 = this.f2390e;
        int iA = o0.c.a(context2, i13);
        for (int i14 = 0; i14 < 6; i14++) {
            View childAt = this.f2405v.getChildAt(i14);
            c(childAt, Integer.valueOf(iA));
            childAt.setFocusable(false);
            childAt.setClickable(false);
        }
        float f13 = this.f2395l;
        if (f13 > 1.2f) {
            this.w.setTextSize(0, (float) Math.floor(Math.ceil(resources4.getDimensionPixelOffset(R.dimen.sesl_color_picker_selected_color_text_size) / f13) * 1.2000000476837158d));
        }
        int iA2 = o0.c.a(context2, z3 ? R.color.sesl_color_picker_used_color_text_color_light : R.color.sesl_color_picker_used_color_text_color_dark);
        this.w.setTextColor(iA2);
        this.f2406x.getBackground().setTint(iA2);
        d();
        Integer numA3 = this.f2392i.a();
        if (numA3 != null) {
            a(numA3.intValue());
        }
    }

    public final void a(int i6) {
        this.f2392i.c(i6);
        SeslColorSwatchView seslColorSwatchView = this.f2404u;
        if (seslColorSwatchView != null) {
            Point pointB = seslColorSwatchView.b(i6);
            boolean z2 = seslColorSwatchView.f2417o;
            Point point = seslColorSwatchView.f2415m;
            if (z2) {
                point.set(pointB.x, pointB.y);
            }
            if (seslColorSwatchView.f2417o) {
                seslColorSwatchView.c(seslColorSwatchView.f2411i);
                seslColorSwatchView.invalidate();
                seslColorSwatchView.f2416n = (point.y * 11) + point.x;
            } else {
                seslColorSwatchView.f2416n = -1;
            }
        }
        SeslOpacitySeekBar seslOpacitySeekBar = this.f2402s;
        if (seslOpacitySeekBar != null) {
            seslOpacitySeekBar.a(i6);
            seslOpacitySeekBar.f2488e.setColors(seslOpacitySeekBar.f2489h);
            seslOpacitySeekBar.setProgressDrawable(seslOpacitySeekBar.f2488e);
        }
        GradientDrawable gradientDrawable = this.f2400q;
        if (gradientDrawable != null) {
            gradientDrawable.setColor(i6);
            b(i6, 1);
        }
    }

    public final void b(int i6, int i10) {
        StringBuilder sb2 = new StringBuilder();
        StringBuilder sb3 = new StringBuilder();
        SeslColorSwatchView seslColorSwatchView = this.f2404u;
        if (seslColorSwatchView != null) {
            sb3 = seslColorSwatchView.a(i6);
        }
        if (sb3 != null) {
            sb2.append(", ");
            sb2.append((CharSequence) sb3);
        }
        Resources resources = this.f2391h;
        if (i10 == 0) {
            sb2.insert(0, resources.getString(R.string.sesl_color_picker_current));
            this.f2396m.setContentDescription(sb2);
        } else {
            if (i10 != 1) {
                return;
            }
            sb2.insert(0, resources.getString(R.string.sesl_color_picker_new));
            this.f2397n.setContentDescription(sb2);
        }
    }

    public final void c(View view, Integer num) {
        GradientDrawable gradientDrawable = (GradientDrawable) this.f2390e.getDrawable(this.f2394k ? R.drawable.sesl_color_picker_used_color_item_slot_light : R.drawable.sesl_color_picker_used_color_item_slot_dark);
        if (num != null) {
            gradientDrawable.setColor(num.intValue());
        }
        view.setBackground(new RippleDrawable(new ColorStateList(new int[][]{new int[0]}, new int[]{Color.argb(61, 0, 0, 0)}), gradientDrawable, null));
        view.setOnClickListener(this.B);
    }

    public final void d() {
        Integer numA = this.f2392i.a();
        if (numA != null) {
            SeslOpacitySeekBar seslOpacitySeekBar = this.f2402s;
            if (seslOpacitySeekBar != null) {
                int iIntValue = numA.intValue();
                GradientDrawable gradientDrawable = seslOpacitySeekBar.f2488e;
                if (gradientDrawable != null) {
                    int[] iArr = seslOpacitySeekBar.f2489h;
                    iArr[1] = iIntValue;
                    gradientDrawable.setColors(iArr);
                    seslOpacitySeekBar.setProgressDrawable(seslOpacitySeekBar.f2488e);
                    seslOpacitySeekBar.setProgress(seslOpacitySeekBar.getMax());
                }
            }
            GradientDrawable gradientDrawable2 = this.f2400q;
            if (gradientDrawable2 != null) {
                gradientDrawable2.setColor(numA.intValue());
                b(numA.intValue(), 1);
            }
        }
    }

    public final void e() {
        ArrayList arrayList = this.f2408z;
        int size = arrayList != null ? arrayList.size() : 0;
        String str = ", " + this.f2391h.getString(R.string.sesl_color_picker_option);
        for (int i6 = 0; i6 < 6; i6++) {
            View childAt = this.f2405v.getChildAt(i6);
            if (i6 < size) {
                int iIntValue = ((Integer) arrayList.get(i6)).intValue();
                c(childAt, Integer.valueOf(iIntValue));
                StringBuilder sb2 = new StringBuilder();
                sb2.append((CharSequence) this.f2404u.a(iIntValue));
                sb2.insert(0, this.A[i6] + str + ", ");
                childAt.setContentDescription(sb2);
                childAt.setFocusable(true);
                childAt.setClickable(true);
            }
        }
        f1 f1Var = this.f2407y;
        Integer num = f1Var.f2602b;
        if (num != null) {
            int iIntValue2 = num.intValue();
            this.f2401r.setColor(iIntValue2);
            b(iIntValue2, 0);
            this.f2400q.setColor(iIntValue2);
            a(iIntValue2);
        } else if (size != 0) {
            int iIntValue3 = ((Integer) arrayList.get(0)).intValue();
            this.f2401r.setColor(iIntValue3);
            b(iIntValue3, 0);
            this.f2400q.setColor(iIntValue3);
            a(iIntValue3);
        }
        Integer num2 = f1Var.f2603c;
        if (num2 != null) {
            int iIntValue4 = num2.intValue();
            this.f2400q.setColor(iIntValue4);
            a(iIntValue4);
        }
    }

    public f1 getRecentColorInfo() {
        return this.f2407y;
    }

    public void setOnColorChangedListener(b0 b0Var) {
    }

    public void setOpacityBarEnabled(boolean z2) {
        this.f2393j = z2;
        if (z2) {
            this.f2402s.setVisibility(0);
            this.f2403t.setVisibility(0);
        }
    }
}
