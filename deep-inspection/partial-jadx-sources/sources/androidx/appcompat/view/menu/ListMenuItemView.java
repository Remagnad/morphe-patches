package androidx.appcompat.view.menu;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.AbsListView;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.widget.SeslDropDownItemTextView;
import androidx.appcompat.widget.x2;
import com.honeyspace.transition.data.AppTransitionParams;
import com.sec.android.app.launcher.R;
import d.a;
import java.text.NumberFormat;
import java.util.Locale;
import java.util.WeakHashMap;
import k.a0;
import k.l;
import k.n;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class ListMenuItemView extends LinearLayout implements a0, AbsListView.SelectionBoundsAdjuster {
    public SeslDropDownItemTextView A;
    public LinearLayout B;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public n f716e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ImageView f717h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public RadioButton f718i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public TextView f719j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public CheckBox f720k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public TextView f721l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ImageView f722m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ImageView f723n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public LinearLayout f724o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final Drawable f725p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f726q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final Context f727r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f728s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Drawable f729t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final boolean f730u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public LayoutInflater f731v;
    public boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final NumberFormat f732x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public TextView f733y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f734z;

    public ListMenuItemView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f734z = false;
        x2 x2VarM = x2.m(getContext(), attributeSet, a.f8222r, R.attr.listMenuViewStyle);
        this.f725p = x2VarM.e(5);
        this.f726q = x2VarM.i(1, -1);
        this.f728s = x2VarM.a(7, false);
        this.f727r = context;
        this.f729t = x2VarM.e(8);
        TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(null, new int[]{android.R.attr.divider}, R.attr.dropDownListViewStyle, 0);
        this.f730u = typedArrayObtainStyledAttributes.hasValue(0);
        x2VarM.n();
        typedArrayObtainStyledAttributes.recycle();
        this.f732x = NumberFormat.getInstance(Locale.getDefault());
    }

    private LayoutInflater getInflater() {
        if (this.f731v == null) {
            this.f731v = LayoutInflater.from(getContext());
        }
        return this.f731v;
    }

    private void setBadgeText(String str) {
        boolean z2;
        if (this.f733y == null) {
            this.f733y = (TextView) findViewById(R.id.menu_badge);
        }
        if (this.f733y == null) {
            Log.i("ListMenuItemView", "SUB_MENU_ITEM_LAYOUT case, mBadgeView is null");
            return;
        }
        if (this.B == null) {
            Log.i("ListMenuItemView", "mTitleParent is null");
            return;
        }
        Resources resources = getResources();
        float dimension = resources.getDimension(R.dimen.sesl_badge_additional_width);
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.f733y.getLayoutParams();
        RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) this.B.getLayoutParams();
        if (str == null) {
            z2 = false;
        } else {
            try {
                Integer.parseInt(str);
                z2 = true;
            } catch (NumberFormatException unused) {
                z2 = false;
            }
        }
        if (z2) {
            String str2 = this.f732x.format(Math.min(Integer.parseInt(str), 99));
            int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.sesl_menu_item_badge_text_size);
            TextView textView = this.f733y;
            float f10 = getResources().getConfiguration().fontScale;
            if (f10 > 1.2f) {
                textView.setTextSize(0, (dimensionPixelSize / f10) * 1.2f);
            }
            this.f733y.setText(str2);
            int length = (int) ((str2.length() * dimension) + resources.getDimension(R.dimen.sesl_badge_default_width));
            int dimension2 = (int) (resources.getDimension(R.dimen.sesl_badge_default_width) + dimension);
            layoutParams.width = length;
            layoutParams.height = dimension2;
            layoutParams.addRule(15, -1);
            this.f733y.setLayoutParams(layoutParams);
        } else {
            layoutParams.topMargin = (int) resources.getDimension(R.dimen.sesl_list_menu_item_dot_badge_top_margin);
            layoutParams2.width = -2;
            this.B.setLayoutParams(layoutParams2);
            this.f733y.setLayoutParams(layoutParams);
        }
        int i6 = layoutParams.width;
        if (str != null) {
            this.B.setPaddingRelative(0, 0, getResources().getDimensionPixelSize(R.dimen.sesl_list_menu_item_dot_badge_end_margin) + i6, 0);
        }
        this.f733y.setVisibility(str == null ? 8 : 0);
    }

    private void setSubMenuArrowVisible(boolean z2) {
        ImageView imageView = this.f722m;
        if (imageView == null || this.f734z) {
            return;
        }
        imageView.setVisibility(z2 ? 0 : 8);
    }

    @Override // android.widget.AbsListView.SelectionBoundsAdjuster
    public final void adjustListItemSelectionBounds(Rect rect) {
        ImageView imageView = this.f723n;
        if (imageView == null || imageView.getVisibility() != 0) {
            return;
        }
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) this.f723n.getLayoutParams();
        rect.top = this.f723n.getHeight() + layoutParams.topMargin + layoutParams.bottomMargin + rect.top;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0035  */
    /* JADX WARN: Code duplicated, block: B:27:0x005a  */
    /* JADX WARN: Code duplicated, block: B:30:0x005e  */
    @Override // k.a0
    public final void c(n nVar) {
        boolean z2;
        int i6;
        String string;
        boolean z3;
        this.f716e = nVar;
        setVisibility(nVar.isVisible() ? 0 : 8);
        setTitle(nVar.f15950e);
        setCheckable(nVar.isCheckable());
        l lVar = nVar.f15959n;
        if (lVar.o()) {
            if ((lVar.n() ? nVar.f15955j : nVar.f15953h) != 0) {
                z2 = true;
            } else {
                z2 = false;
            }
        } else {
            z2 = false;
        }
        lVar.n();
        if (!this.f734z) {
            if (z2) {
                n nVar2 = this.f716e;
                l lVar2 = nVar2.f15959n;
                if (lVar2.o()) {
                    if ((lVar2.n() ? nVar2.f15955j : nVar2.f15953h) != 0) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                } else {
                    z3 = false;
                }
                i6 = z3 ? 0 : 8;
            }
            if (i6 == 0) {
                TextView textView = this.f721l;
                n nVar3 = this.f716e;
                char c3 = nVar3.f15959n.n() ? nVar3.f15955j : nVar3.f15953h;
                if (c3 == 0) {
                    string = "";
                } else {
                    l lVar3 = nVar3.f15959n;
                    Resources resources = lVar3.f15920a.getResources();
                    StringBuilder sb2 = new StringBuilder();
                    if (ViewConfiguration.get(lVar3.f15920a).hasPermanentMenuKey()) {
                        sb2.append(resources.getString(R.string.abc_prepend_shortcut_label));
                    }
                    int i10 = lVar3.n() ? nVar3.f15956k : nVar3.f15954i;
                    n.c(i10, AppTransitionParams.TransitionParams.FLAG_WIDGET, resources.getString(R.string.abc_menu_meta_shortcut_label), sb2);
                    n.c(i10, AppTransitionParams.TransitionParams.FLAG_SCALE, resources.getString(R.string.abc_menu_ctrl_shortcut_label), sb2);
                    n.c(i10, 2, resources.getString(R.string.abc_menu_alt_shortcut_label), sb2);
                    n.c(i10, 1, resources.getString(R.string.abc_menu_shift_shortcut_label), sb2);
                    n.c(i10, 4, resources.getString(R.string.abc_menu_sym_shortcut_label), sb2);
                    n.c(i10, 8, resources.getString(R.string.abc_menu_function_shortcut_label), sb2);
                    if (c3 == '\b') {
                        sb2.append(resources.getString(R.string.abc_menu_delete_shortcut_label));
                    } else if (c3 == '\n') {
                        sb2.append(resources.getString(R.string.abc_menu_enter_shortcut_label));
                    } else if (c3 != ' ') {
                        sb2.append(c3);
                    } else {
                        sb2.append(resources.getString(R.string.abc_menu_space_shortcut_label));
                    }
                    string = sb2.toString();
                }
                textView.setText(string);
            }
            if (this.f721l.getVisibility() != i6) {
                this.f721l.setVisibility(i6);
            }
        }
        setIcon(nVar.getIcon());
        setEnabled(nVar.isEnabled());
        setSubMenuArrowVisible(nVar.hasSubMenu());
        setContentDescription(nVar.f15962q);
        setBadgeText(null);
    }

    @Override // k.a0
    public n getItemData() {
        return this.f716e;
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        WeakHashMap weakHashMap = y0.f25901a;
        k0.q(this, this.f725p);
        SeslDropDownItemTextView seslDropDownItemTextView = (SeslDropDownItemTextView) findViewById(R.id.sub_menu_title);
        this.A = seslDropDownItemTextView;
        boolean z2 = seslDropDownItemTextView != null;
        this.f734z = z2;
        if (z2) {
            return;
        }
        TextView textView = (TextView) findViewById(R.id.title);
        this.f719j = textView;
        int i6 = this.f726q;
        if (i6 != -1) {
            textView.setTextAppearance(this.f727r, i6);
        }
        TextView textView2 = this.f719j;
        if (textView2 != null) {
            textView2.setSingleLine(false);
            this.f719j.setMaxLines(2);
        }
        this.f721l = (TextView) findViewById(R.id.shortcut);
        ImageView imageView = (ImageView) findViewById(R.id.submenuarrow);
        this.f722m = imageView;
        if (imageView != null) {
            imageView.setImageDrawable(this.f729t);
        }
        this.f723n = (ImageView) findViewById(R.id.group_divider);
        this.f724o = (LinearLayout) findViewById(R.id.content);
        this.B = (LinearLayout) findViewById(R.id.title_parent);
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        TextView textView = this.f733y;
        if (textView == null || textView.getVisibility() != 0 || this.f733y.getWidth() <= 0) {
            return;
        }
        CharSequence charSequence = this.f716e.f15950e;
        if (!TextUtils.isEmpty(getContentDescription())) {
            accessibilityNodeInfo.setContentDescription(getContentDescription());
            return;
        }
        accessibilityNodeInfo.setContentDescription(((Object) charSequence) + " , " + getResources().getString(R.string.sesl_action_menu_overflow_badge_description));
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        if (this.f717h != null && this.f728s && !this.f734z) {
            ViewGroup.LayoutParams layoutParams = getLayoutParams();
            LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) this.f717h.getLayoutParams();
            int i11 = layoutParams.height;
            if (i11 > 0 && layoutParams2.width <= 0) {
                layoutParams2.width = i11;
            }
        }
        super.onMeasure(i6, i10);
    }

    public void setCheckable(boolean z2) {
        CompoundButton compoundButton;
        View view;
        if (!z2 && this.f718i == null && this.f720k == null) {
            return;
        }
        if (this.f734z) {
            if (z2) {
                this.A.setChecked(this.f716e.isChecked());
                return;
            }
            return;
        }
        if ((this.f716e.f15968x & 4) != 0) {
            if (this.f718i == null) {
                RadioButton radioButton = (RadioButton) getInflater().inflate(R.layout.sesl_list_menu_item_radio, (ViewGroup) this, false);
                this.f718i = radioButton;
                LinearLayout linearLayout = this.f724o;
                if (linearLayout != null) {
                    linearLayout.addView(radioButton, -1);
                } else {
                    addView(radioButton, -1);
                }
            }
            compoundButton = this.f718i;
            view = this.f720k;
        } else {
            if (this.f720k == null) {
                CheckBox checkBox = (CheckBox) getInflater().inflate(R.layout.sesl_list_menu_item_checkbox, (ViewGroup) this, false);
                this.f720k = checkBox;
                LinearLayout linearLayout2 = this.f724o;
                if (linearLayout2 != null) {
                    linearLayout2.addView(checkBox, -1);
                } else {
                    addView(checkBox, -1);
                }
            }
            compoundButton = this.f720k;
            view = this.f718i;
        }
        if (z2) {
            compoundButton.setChecked(this.f716e.isChecked());
            if (compoundButton.getVisibility() != 0) {
                compoundButton.setVisibility(0);
            }
            if (view == null || view.getVisibility() == 8) {
                return;
            }
            view.setVisibility(8);
            return;
        }
        CheckBox checkBox2 = this.f720k;
        if (checkBox2 != null) {
            checkBox2.setVisibility(8);
        }
        RadioButton radioButton2 = this.f718i;
        if (radioButton2 != null) {
            radioButton2.setVisibility(8);
        }
    }

    public void setChecked(boolean z2) {
        CompoundButton compoundButton;
        if (this.f734z) {
            this.A.setChecked(z2);
            return;
        }
        if ((this.f716e.f15968x & 4) != 0) {
            if (this.f718i == null) {
                RadioButton radioButton = (RadioButton) getInflater().inflate(R.layout.sesl_list_menu_item_radio, (ViewGroup) this, false);
                this.f718i = radioButton;
                LinearLayout linearLayout = this.f724o;
                if (linearLayout != null) {
                    linearLayout.addView(radioButton, -1);
                } else {
                    addView(radioButton, -1);
                }
            }
            compoundButton = this.f718i;
        } else {
            if (this.f720k == null) {
                CheckBox checkBox = (CheckBox) getInflater().inflate(R.layout.sesl_list_menu_item_checkbox, (ViewGroup) this, false);
                this.f720k = checkBox;
                LinearLayout linearLayout2 = this.f724o;
                if (linearLayout2 != null) {
                    linearLayout2.addView(checkBox, -1);
                } else {
                    addView(checkBox, -1);
                }
            }
            compoundButton = this.f720k;
        }
        compoundButton.setChecked(z2);
    }

    public void setForceShowIcon(boolean z2) {
        this.w = z2;
        this.f728s = z2;
    }

    public void setGroupDividerEnabled(boolean z2) {
        ImageView imageView = this.f723n;
        if (imageView != null) {
            imageView.setVisibility((this.f730u || !z2) ? 8 : 0);
        }
    }

    public void setIcon(Drawable drawable) {
        if (this.f734z) {
            return;
        }
        this.f716e.f15959n.getClass();
        boolean z2 = this.w;
        if (z2 || this.f728s) {
            ImageView imageView = this.f717h;
            if (imageView == null && drawable == null && !this.f728s) {
                return;
            }
            if (imageView == null && !this.f734z) {
                ImageView imageView2 = (ImageView) getInflater().inflate(R.layout.abc_list_menu_item_icon, (ViewGroup) this, false);
                this.f717h = imageView2;
                LinearLayout linearLayout = this.f724o;
                if (linearLayout != null) {
                    linearLayout.addView(imageView2, 0);
                } else {
                    addView(imageView2, 0);
                }
            }
            if (drawable == null && !this.f728s) {
                this.f717h.setVisibility(8);
                return;
            }
            ImageView imageView3 = this.f717h;
            if (!z2) {
                drawable = null;
            }
            imageView3.setImageDrawable(drawable);
            if (this.f717h.getVisibility() != 0) {
                this.f717h.setVisibility(0);
            }
        }
    }

    public void setTitle(CharSequence charSequence) {
        if (this.f734z) {
            if (charSequence == null) {
                if (this.A.getVisibility() != 8) {
                    this.A.setVisibility(8);
                    return;
                }
                return;
            } else {
                this.A.setText(charSequence);
                if (this.A.getVisibility() != 0) {
                    this.A.setVisibility(0);
                    return;
                }
                return;
            }
        }
        if (charSequence == null) {
            if (this.f719j.getVisibility() != 8) {
                this.f719j.setVisibility(8);
            }
        } else {
            this.f719j.setText(charSequence);
            if (this.f719j.getVisibility() != 0) {
                this.f719j.setVisibility(0);
            }
        }
    }
}
