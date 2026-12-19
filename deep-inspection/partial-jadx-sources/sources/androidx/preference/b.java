package androidx.preference;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.activity.e;
import androidx.appcompat.widget.SwitchCompat;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t2;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.WeakHashMap;
import s2.c0;
import s2.r;
import s2.s;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class b extends k1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final PreferenceGroup f3076e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ArrayList f3077h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ArrayList f3078i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ArrayList f3079j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f3080k;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public ViewGroup f3086q;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final e f3082m = new e(15, this);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f3083n = R.layout.sesl_preference_category;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Preference f3084o = null;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Preference f3085p = null;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f3087r = 0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Handler f3081l = new Handler(Looper.getMainLooper());

    public b(PreferenceScreen preferenceScreen) {
        this.f3076e = preferenceScreen;
        preferenceScreen.P = this;
        this.f3077h = new ArrayList();
        this.f3078i = new ArrayList();
        this.f3080k = new ArrayList();
        this.f3079j = new ArrayList();
        setHasStableIds(preferenceScreen.f3048l0);
        g();
    }

    public static boolean e(PreferenceGroup preferenceGroup) {
        return preferenceGroup.f3044j0 != Integer.MAX_VALUE;
    }

    public static boolean f(Preference preference) {
        int i6 = preference.M;
        if (i6 == R.layout.sesl_preference_switch && preference.N == R.layout.sesl_preference_widget_switch) {
            return true;
        }
        return i6 == R.layout.sesl_preference_switch_screen && preference.N == R.layout.sesl_switch_preference_screen_widget_divider;
    }

    public final ArrayList a(PreferenceGroup preferenceGroup) {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        int iA0 = preferenceGroup.a0();
        int i6 = 0;
        for (int i10 = 0; i10 < iA0; i10++) {
            Preference preferenceZ = preferenceGroup.Z(i10);
            if (preferenceZ.E) {
                if (!e(preferenceGroup) || i6 < preferenceGroup.f3044j0) {
                    arrayList.add(preferenceZ);
                } else {
                    arrayList2.add(preferenceZ);
                }
                if (preferenceZ instanceof PreferenceGroup) {
                    PreferenceGroup preferenceGroup2 = (PreferenceGroup) preferenceZ;
                    if (!(!(preferenceGroup2 instanceof PreferenceScreen))) {
                        continue;
                    } else {
                        if (e(preferenceGroup) && e(preferenceGroup2)) {
                            throw new IllegalStateException("Nesting an expandable group inside of another expandable group is not supported!");
                        }
                        for (Preference preference : a(preferenceGroup2)) {
                            if (!e(preferenceGroup) || i6 < preferenceGroup.f3044j0) {
                                arrayList.add(preference);
                            } else {
                                arrayList2.add(preference);
                            }
                            i6++;
                        }
                    }
                } else {
                    i6++;
                }
            }
        }
        if (e(preferenceGroup) && i6 > preferenceGroup.f3044j0) {
            a aVar = new a(preferenceGroup.f2972e, arrayList2, preferenceGroup.f2974i);
            aVar.f2977l = new r(this, preferenceGroup);
            arrayList.add(aVar);
        }
        return arrayList;
    }

    public final void b(PreferenceGroup preferenceGroup, ArrayList arrayList) {
        synchronized (preferenceGroup) {
            Collections.sort(preferenceGroup.f0);
        }
        int iA0 = preferenceGroup.a0();
        for (int i6 = 0; i6 < iA0; i6++) {
            Preference preferenceZ = preferenceGroup.Z(i6);
            if (i6 == iA0 - 1) {
                this.f3084o = null;
            } else {
                this.f3084o = preferenceGroup.Z(i6 + 1);
                if (preferenceZ == this.f3085p) {
                    this.f3085p = null;
                }
            }
            boolean z2 = preferenceZ instanceof PreferenceCategory;
            if (z2 && !preferenceZ.Z) {
                preferenceZ.W = true;
                preferenceZ.Y = 15;
                preferenceZ.X = true;
                preferenceZ.Z = true;
            }
            arrayList.add(preferenceZ);
            if (z2 && TextUtils.isEmpty(preferenceZ.f2980o) && this.f3083n == preferenceZ.M) {
                preferenceZ.M = R.layout.sesl_preference_category_empty;
            }
            s sVar = new s(preferenceZ);
            if (!this.f3080k.contains(sVar)) {
                this.f3080k.add(sVar);
            }
            if (preferenceZ instanceof PreferenceGroup) {
                PreferenceGroup preferenceGroup2 = (PreferenceGroup) preferenceZ;
                if (true ^ (preferenceGroup2 instanceof PreferenceScreen)) {
                    this.f3085p = this.f3084o;
                    b(preferenceGroup2, arrayList);
                }
            }
            preferenceZ.P = this;
        }
    }

    public final Preference c(int i6) {
        if (i6 < 0 || i6 >= getItemCount()) {
            return null;
        }
        return (Preference) this.f3078i.get(i6);
    }

    public final int d(String str) {
        int size = this.f3078i.size();
        for (int i6 = 0; i6 < size; i6++) {
            if (TextUtils.equals(str, ((Preference) this.f3078i.get(i6)).f2984s)) {
                return i6;
            }
        }
        return -1;
    }

    public final void g() {
        int i6;
        Iterator it = this.f3077h.iterator();
        while (it.hasNext()) {
            ((Preference) it.next()).P = null;
        }
        ArrayList arrayList = new ArrayList(this.f3077h.size());
        this.f3077h = arrayList;
        PreferenceGroup preferenceGroup = this.f3076e;
        b(preferenceGroup, arrayList);
        this.f3078i = a(preferenceGroup);
        ArrayList arrayList2 = new ArrayList();
        Iterator it2 = this.f3078i.iterator();
        int i10 = -1;
        while (true) {
            if (!it2.hasNext()) {
                break;
            }
            if (((Preference) it2.next()).M != R.layout.sesl_preference_category_empty) {
                i10++;
            }
            arrayList2.add(Integer.valueOf(Math.max(i10, 0)));
        }
        if (arrayList2.size() > 0 && ((Integer) arrayList2.get(arrayList2.size() - 1)).intValue() >= this.f3078i.size()) {
            Log.w("PreferenceGroupAdapter", "accessibilityPosition over visible size | last " + arrayList2.get(arrayList2.size() - 1) + " vsize " + this.f3078i.size());
            for (i6 = 0; i6 < arrayList2.size(); i6++) {
                arrayList2.set(i6, Integer.valueOf(i6));
            }
        }
        this.f3079j = arrayList2;
        notifyDataSetChanged();
        Iterator it3 = this.f3077h.iterator();
        while (it3.hasNext()) {
            ((Preference) it3.next()).getClass();
        }
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f3078i.size();
    }

    @Override // androidx.recyclerview.widget.k1
    public final long getItemId(int i6) {
        if (!hasStableIds() || c(i6) == null) {
            return -1L;
        }
        return c(i6).h();
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemViewType(int i6) {
        s sVar = new s(c(i6));
        ArrayList arrayList = this.f3080k;
        int iIndexOf = arrayList.indexOf(sVar);
        if (iIndexOf != -1) {
            return iIndexOf;
        }
        int size = arrayList.size();
        arrayList.add(sVar);
        return size;
    }

    @Override // androidx.recyclerview.widget.k1
    public final void onBindViewHolder(t2 t2Var, int i6) {
        int dimensionPixelSize;
        int paddingEnd;
        ColorStateList colorStateList;
        c0 c0Var = (c0) t2Var;
        Preference preferenceC = c(i6);
        Drawable background = c0Var.itemView.getBackground();
        Drawable drawable = c0Var.f21860e;
        if (background != drawable) {
            View view = c0Var.itemView;
            WeakHashMap weakHashMap = y0.f25901a;
            k0.q(view, drawable);
        }
        TextView textView = (TextView) c0Var.q(android.R.id.title);
        if (textView != null && (colorStateList = c0Var.f21861h) != null && !textView.getTextColors().equals(colorStateList)) {
            textView.setTextColor(colorStateList);
        }
        if (!f(preferenceC)) {
            preferenceC.u(c0Var);
            return;
        }
        int width = this.f3086q.getWidth();
        this.f3087r = width;
        if (preferenceC instanceof SwitchPreference) {
            SwitchPreference switchPreference = (SwitchPreference) preferenceC;
            switchPreference.f3063m0 = width;
            switchPreference.u(c0Var);
            View view2 = c0Var.itemView;
            View viewFindViewById = view2.findViewById(R.id.widget_frame);
            View viewFindViewById2 = view2.findViewById(android.R.id.widget_frame);
            View viewFindViewById3 = view2.findViewById(R.id.switch_widget);
            View viewFindViewById4 = view2.findViewById(android.R.id.switch_widget);
            Context context = switchPreference.f2972e;
            Configuration configuration = context.getResources().getConfiguration();
            int i10 = configuration.screenWidthDp;
            int i11 = ((i10 > 320 || configuration.fontScale < 1.1f) && (i10 >= 411 || configuration.fontScale < 1.3f)) ? 2 : 1;
            if (i11 != 1) {
                if (switchPreference.f3062l0 != i11) {
                    switchPreference.f3062l0 = i11;
                    TextView textView2 = (TextView) view2.findViewById(android.R.id.title);
                    viewFindViewById2.setVisibility(0);
                    viewFindViewById.setVisibility(8);
                    textView2.requestLayout();
                }
                switchPreference.a0(viewFindViewById4);
                return;
            }
            switchPreference.f3062l0 = i11;
            TextView textView3 = (TextView) view2.findViewById(android.R.id.title);
            float fMeasureText = textView3.getPaint().measureText(textView3.getText().toString());
            TextView textView4 = (TextView) view2.findViewById(android.R.id.summary);
            float fMeasureText2 = textView4.getPaint().measureText(textView4.getText().toString());
            if (textView4.getVisibility() == 8) {
                fMeasureText2 = 0.0f;
            }
            float paddingEnd2 = ((switchPreference.f3063m0 - view2.getPaddingEnd()) - view2.getPaddingStart()) - context.getResources().getDimensionPixelSize(R.dimen.sesl_preference_item_switch_size);
            if (fMeasureText >= paddingEnd2 || fMeasureText2 >= paddingEnd2) {
                viewFindViewById.setVisibility(0);
                viewFindViewById2.setVisibility(8);
                textView3.requestLayout();
                SwitchCompat switchCompat = (SwitchCompat) viewFindViewById3;
                if (!switchCompat.c(switchPreference.f3071d0) && switchPreference.Z(switchPreference.f3071d0, view2, switchCompat)) {
                    switchCompat.performHapticFeedback(tm.a.n0(27));
                }
                switchPreference.a0(viewFindViewById3);
                SwitchCompat switchCompat2 = (SwitchCompat) viewFindViewById4;
                switchCompat2.setOnCheckedChangeListener(null);
                switchCompat2.setCheckedWithoutAnimation(switchPreference.f3071d0);
                return;
            }
            viewFindViewById2.setVisibility(0);
            viewFindViewById.setVisibility(8);
            textView3.requestLayout();
            SwitchCompat switchCompat3 = (SwitchCompat) viewFindViewById4;
            if (!switchCompat3.c(switchPreference.f3071d0) && switchPreference.Z(switchPreference.f3071d0, view2, switchCompat3)) {
                switchCompat3.performHapticFeedback(tm.a.n0(27));
            }
            switchPreference.a0(viewFindViewById4);
            SwitchCompat switchCompat4 = (SwitchCompat) viewFindViewById3;
            switchCompat4.setOnCheckedChangeListener(null);
            switchCompat4.setCheckedWithoutAnimation(switchPreference.f3071d0);
            return;
        }
        if (!(preferenceC instanceof SwitchPreferenceCompat)) {
            preferenceC.u(c0Var);
            return;
        }
        SwitchPreferenceCompat switchPreferenceCompat = (SwitchPreferenceCompat) preferenceC;
        switchPreferenceCompat.f3069m0 = width;
        switchPreferenceCompat.u(c0Var);
        View view3 = c0Var.itemView;
        View viewFindViewById5 = view3.findViewById(R.id.widget_frame);
        View viewFindViewById6 = view3.findViewById(android.R.id.widget_frame);
        View viewFindViewById7 = view3.findViewById(R.id.switch_widget);
        View viewFindViewById8 = view3.findViewById(android.R.id.switch_widget);
        Context context2 = switchPreferenceCompat.f2972e;
        Configuration configuration2 = context2.getResources().getConfiguration();
        int i12 = configuration2.screenWidthDp;
        int i13 = ((i12 > 320 || configuration2.fontScale < 1.1f) && (i12 >= 411 || configuration2.fontScale < 1.3f)) ? 2 : 1;
        if (i13 != 1) {
            if (switchPreferenceCompat.f3068l0 != i13) {
                switchPreferenceCompat.f3068l0 = i13;
                TextView textView5 = (TextView) view3.findViewById(android.R.id.title);
                viewFindViewById6.setVisibility(0);
                viewFindViewById5.setVisibility(8);
                textView5.requestLayout();
            }
            switchPreferenceCompat.a0(viewFindViewById8);
            return;
        }
        switchPreferenceCompat.f3068l0 = i13;
        TextView textView6 = (TextView) view3.findViewById(android.R.id.title);
        float fMeasureText3 = textView6.getPaint().measureText(textView6.getText().toString());
        TextView textView7 = (TextView) view3.findViewById(android.R.id.summary);
        float fMeasureText4 = textView7.getPaint().measureText(textView7.getText().toString());
        if (textView7.getVisibility() == 8) {
            fMeasureText4 = 0.0f;
        }
        if (switchPreferenceCompat instanceof SeslSwitchPreferenceScreen) {
            dimensionPixelSize = context2.getResources().getDimensionPixelSize(R.dimen.sesl_preference_screen_item_switch_size);
            paddingEnd = viewFindViewById6.getPaddingEnd();
        } else {
            dimensionPixelSize = context2.getResources().getDimensionPixelSize(R.dimen.sesl_preference_item_switch_size);
            paddingEnd = viewFindViewById6.getPaddingEnd();
        }
        float paddingEnd3 = ((switchPreferenceCompat.f3069m0 - view3.getPaddingEnd()) - view3.getPaddingStart()) - (paddingEnd + dimensionPixelSize);
        if (fMeasureText3 >= paddingEnd3 || fMeasureText4 >= paddingEnd3) {
            viewFindViewById5.setVisibility(0);
            viewFindViewById6.setVisibility(8);
            textView6.requestLayout();
            SwitchCompat switchCompat5 = (SwitchCompat) viewFindViewById7;
            if (!switchCompat5.c(switchPreferenceCompat.f3071d0) && switchPreferenceCompat.Z(switchPreferenceCompat.f3071d0, view3, switchCompat5)) {
                switchCompat5.performHapticFeedback(tm.a.n0(27));
            }
            switchPreferenceCompat.a0(viewFindViewById7);
            SwitchCompat switchCompat6 = (SwitchCompat) viewFindViewById8;
            switchCompat6.setOnCheckedChangeListener(null);
            switchCompat6.setCheckedWithoutAnimation(switchPreferenceCompat.f3071d0);
            return;
        }
        viewFindViewById6.setVisibility(0);
        viewFindViewById5.setVisibility(8);
        textView6.requestLayout();
        SwitchCompat switchCompat7 = (SwitchCompat) viewFindViewById8;
        if (!switchCompat7.c(switchPreferenceCompat.f3071d0) && switchPreferenceCompat.Z(switchPreferenceCompat.f3071d0, view3, switchCompat7)) {
            switchCompat7.performHapticFeedback(tm.a.n0(27));
        }
        switchPreferenceCompat.a0(viewFindViewById8);
        SwitchCompat switchCompat8 = (SwitchCompat) viewFindViewById7;
        switchCompat8.setOnCheckedChangeListener(null);
        switchCompat8.setCheckedWithoutAnimation(switchPreferenceCompat.f3071d0);
    }

    @Override // androidx.recyclerview.widget.k1
    public final t2 onCreateViewHolder(ViewGroup viewGroup, int i6) {
        s sVar = (s) this.f3080k.get(i6);
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
        this.f3086q = viewGroup;
        View viewInflate = layoutInflaterFrom.inflate(sVar.f21904a, viewGroup, false);
        ViewGroup viewGroup2 = (ViewGroup) viewInflate.findViewById(android.R.id.widget_frame);
        if (viewGroup2 != null) {
            int i10 = sVar.f21905b;
            if (i10 != 0) {
                layoutInflaterFrom.inflate(i10, viewGroup2);
            } else {
                viewGroup2.setVisibility(8);
            }
        }
        View viewFindViewById = viewInflate.findViewById(R.id.badge_frame);
        if (viewFindViewById != null) {
            if (sVar.f21906c) {
                viewFindViewById.setVisibility(0);
            } else {
                viewFindViewById.setVisibility(8);
            }
        }
        return new c0(viewInflate);
    }

    @Override // androidx.recyclerview.widget.k1
    public final int seslGetAccessibilityItemCount() {
        ArrayList arrayList = this.f3079j;
        if (arrayList != null && arrayList.size() > 0) {
            ArrayList arrayList2 = this.f3079j;
            return ((Integer) arrayList2.get(arrayList2.size() - 1)).intValue() + 1;
        }
        Iterator it = this.f3078i.iterator();
        int i6 = 0;
        while (it.hasNext()) {
            if (((Preference) it.next()).M == R.layout.sesl_preference_category_empty) {
                i6++;
            }
        }
        return getItemCount() - i6;
    }

    @Override // androidx.recyclerview.widget.k1
    public final int seslGetAccessibilityItemPosition(int i6) {
        ArrayList arrayList = this.f3079j;
        if (arrayList == null || i6 >= arrayList.size()) {
            return -1;
        }
        return ((Integer) this.f3079j.get(i6)).intValue();
    }

    @Override // androidx.recyclerview.widget.k1
    public final boolean seslUseCustomAccessibilityPosition() {
        return true;
    }
}
