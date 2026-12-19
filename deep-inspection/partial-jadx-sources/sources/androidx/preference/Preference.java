package androidx.preference;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Parcelable;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.AbsSavedState;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.activity.e;
import com.sec.android.app.launcher.R;
import f.f;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.WeakHashMap;
import k9.c;
import q4.n0;
import s2.c0;
import s2.d0;
import s2.i;
import s2.j;
import s2.k;
import s2.l;
import s2.y;
import s2.z;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class Preference implements Comparable<Preference> {
    public final String A;
    public Object B;
    public boolean C;
    public boolean D;
    public boolean E;
    public final boolean F;
    public final boolean G;
    public final boolean H;
    public final boolean I;
    public final boolean J;
    public final boolean K;
    public boolean L;
    public int M;
    public int N;
    public final boolean O;
    public b P;
    public ArrayList Q;
    public PreferenceGroup R;
    public boolean S;
    public k T;
    public l U;
    public final f V;
    public boolean W;
    public boolean X;
    public int Y;
    public boolean Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public boolean f2969a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public int f2970b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final ColorStateList f2971c0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f2972e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public z f2973h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f2974i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f2975j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public i f2976k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public j f2977l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f2978m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f2979n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public CharSequence f2980o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public CharSequence f2981p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f2982q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Drawable f2983r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public String f2984s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Intent f2985t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final String f2986u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public Bundle f2987v;
    public boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final boolean f2988x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f2989y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final boolean f2990z;

    public Preference(Context context, AttributeSet attributeSet, int i6, int i10) {
        this.f2978m = Integer.MAX_VALUE;
        this.f2979n = 0;
        this.w = true;
        this.f2988x = true;
        this.f2990z = true;
        this.C = true;
        this.D = true;
        this.E = true;
        this.F = true;
        this.G = true;
        this.I = true;
        this.L = true;
        this.M = R.layout.sesl_preference;
        this.V = new f(3, this);
        this.W = false;
        this.X = false;
        this.Y = 0;
        this.Z = false;
        this.f2969a0 = false;
        this.f2972e = context;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.f21875f, i6, i10);
        this.f2982q = typedArrayObtainStyledAttributes.getResourceId(23, typedArrayObtainStyledAttributes.getResourceId(0, 0));
        this.f2984s = c.e0(typedArrayObtainStyledAttributes, 27, 6);
        CharSequence text = typedArrayObtainStyledAttributes.getText(36);
        this.f2980o = text == null ? typedArrayObtainStyledAttributes.getText(4) : text;
        CharSequence text2 = typedArrayObtainStyledAttributes.getText(35);
        this.f2981p = text2 == null ? typedArrayObtainStyledAttributes.getText(7) : text2;
        this.f2978m = typedArrayObtainStyledAttributes.getInt(30, typedArrayObtainStyledAttributes.getInt(8, Integer.MAX_VALUE));
        this.f2986u = c.e0(typedArrayObtainStyledAttributes, 22, 13);
        this.M = typedArrayObtainStyledAttributes.getResourceId(29, typedArrayObtainStyledAttributes.getResourceId(3, R.layout.preference));
        this.N = typedArrayObtainStyledAttributes.getResourceId(37, typedArrayObtainStyledAttributes.getResourceId(9, 0));
        this.O = typedArrayObtainStyledAttributes.getBoolean(25, typedArrayObtainStyledAttributes.getBoolean(25, false));
        this.w = typedArrayObtainStyledAttributes.getBoolean(21, typedArrayObtainStyledAttributes.getBoolean(2, true));
        boolean z2 = typedArrayObtainStyledAttributes.getBoolean(32, typedArrayObtainStyledAttributes.getBoolean(5, true));
        this.f2988x = z2;
        this.f2990z = typedArrayObtainStyledAttributes.getBoolean(31, typedArrayObtainStyledAttributes.getBoolean(1, true));
        this.A = c.e0(typedArrayObtainStyledAttributes, 19, 10);
        this.F = typedArrayObtainStyledAttributes.getBoolean(16, typedArrayObtainStyledAttributes.getBoolean(16, z2));
        this.G = typedArrayObtainStyledAttributes.getBoolean(17, typedArrayObtainStyledAttributes.getBoolean(17, z2));
        if (typedArrayObtainStyledAttributes.hasValue(18)) {
            this.B = x(typedArrayObtainStyledAttributes, 18);
        } else if (typedArrayObtainStyledAttributes.hasValue(11)) {
            this.B = x(typedArrayObtainStyledAttributes, 11);
        }
        this.L = typedArrayObtainStyledAttributes.getBoolean(33, typedArrayObtainStyledAttributes.getBoolean(12, true));
        boolean zHasValue = typedArrayObtainStyledAttributes.hasValue(34);
        this.H = zHasValue;
        if (zHasValue) {
            this.I = typedArrayObtainStyledAttributes.getBoolean(34, typedArrayObtainStyledAttributes.getBoolean(14, true));
        }
        this.J = typedArrayObtainStyledAttributes.getBoolean(24, typedArrayObtainStyledAttributes.getBoolean(15, false));
        this.E = typedArrayObtainStyledAttributes.getBoolean(26, typedArrayObtainStyledAttributes.getBoolean(26, true));
        this.K = typedArrayObtainStyledAttributes.getBoolean(20, typedArrayObtainStyledAttributes.getBoolean(20, false));
        typedArrayObtainStyledAttributes.recycle();
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(android.R.attr.textColorSecondary, typedValue, true);
        if (typedValue.resourceId > 0) {
            this.f2971c0 = context.getResources().getColorStateList(typedValue.resourceId);
        }
    }

    public static void I(View view, boolean z2) {
        view.setEnabled(z2);
        if (!(view instanceof ViewGroup)) {
            return;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        while (true) {
            childCount--;
            if (childCount < 0) {
                return;
            } else {
                I(viewGroup.getChildAt(childCount), z2);
            }
        }
    }

    private void L(TextView textView) {
        textView.setLineBreakWordStyle(1);
    }

    public void A(Object obj) {
    }

    public void B(Object obj, boolean z2) {
        A(obj);
    }

    public void C(View view) {
        Intent intent;
        y yVar;
        if (o() && this.f2988x) {
            v();
            j jVar = this.f2977l;
            if (jVar == null || !jVar.d(this)) {
                z zVar = this.f2973h;
                if ((zVar == null || (yVar = zVar.f21923h) == null || !yVar.e(this)) && (intent = this.f2985t) != null) {
                    this.f2972e.startActivity(intent);
                }
            }
        }
    }

    public final void D(int i6) {
        if (V() && i6 != k(~i6)) {
            SharedPreferences.Editor editorB = this.f2973h.b();
            editorB.putInt(this.f2984s, i6);
            if (!this.f2973h.f21920e) {
                editorB.apply();
            }
        }
    }

    public final void E(String str) {
        if (V() && !TextUtils.equals(str, l(null))) {
            SharedPreferences.Editor editorB = this.f2973h.b();
            editorB.putString(this.f2984s, str);
            if (!this.f2973h.f21920e) {
                editorB.apply();
            }
        }
    }

    public final void F(int i6) {
        this.W = true;
        this.Y = i6;
        this.X = false;
        this.Z = true;
    }

    public final void G(int i6) {
        this.f2970b0 = i6;
        this.f2969a0 = true;
    }

    public final void H(boolean z2) {
        if (this.w != z2) {
            this.w = z2;
            r(U());
            q();
        }
    }

    public final void J(Drawable drawable) {
        if (this.f2983r != drawable) {
            this.f2983r = drawable;
            this.f2982q = 0;
            q();
        }
    }

    public final void K(String str) {
        this.f2984s = str;
        if (!this.f2989y || n()) {
            return;
        }
        if (TextUtils.isEmpty(this.f2984s)) {
            throw new IllegalStateException("Preference does not have a key assigned.");
        }
        this.f2989y = true;
    }

    public final void M(i iVar) {
        this.f2976k = iVar;
    }

    public final void N(n0 n0Var) {
        this.f2977l = n0Var;
    }

    public final void O(int i6) {
        if (i6 != this.f2978m) {
            this.f2978m = i6;
            b bVar = this.P;
            if (bVar != null) {
                Handler handler = bVar.f3081l;
                e eVar = bVar.f3082m;
                handler.removeCallbacks(eVar);
                handler.post(eVar);
            }
        }
    }

    public final void P(int i6) {
        Q(this.f2972e.getString(i6));
    }

    public void Q(CharSequence charSequence) {
        if (this.U != null) {
            throw new IllegalStateException("Preference already has a SummaryProvider set.");
        }
        if (TextUtils.equals(this.f2981p, charSequence)) {
            return;
        }
        this.f2981p = charSequence;
        q();
    }

    public final void R(int i6) {
        S(this.f2972e.getString(i6));
    }

    public final void S(CharSequence charSequence) {
        if (TextUtils.equals(charSequence, this.f2980o)) {
            return;
        }
        this.f2980o = charSequence;
        q();
    }

    public final void T(boolean z2) {
        if (this.E != z2) {
            this.E = z2;
            b bVar = this.P;
            if (bVar != null) {
                Handler handler = bVar.f3081l;
                e eVar = bVar.f3082m;
                handler.removeCallbacks(eVar);
                handler.post(eVar);
            }
        }
    }

    public boolean U() {
        return !o();
    }

    public final boolean V() {
        return this.f2973h != null && this.f2990z && n();
    }

    public final void W() {
        ArrayList arrayList;
        String str = this.A;
        if (str != null) {
            z zVar = this.f2973h;
            Preference preferenceA = zVar == null ? null : zVar.a(str);
            if (preferenceA == null || (arrayList = preferenceA.Q) == null) {
                return;
            }
            arrayList.remove(this);
        }
    }

    public final boolean a(Serializable serializable) {
        i iVar = this.f2976k;
        return iVar == null || iVar.c(this, serializable);
    }

    public void b() {
        j jVar = this.f2977l;
        if (jVar != null) {
            jVar.d(this);
        }
    }

    public void c(Bundle bundle) {
        Parcelable parcelable;
        if (!n() || (parcelable = bundle.getParcelable(this.f2984s)) == null) {
            return;
        }
        this.S = false;
        y(parcelable);
        if (!this.S) {
            throw new IllegalStateException("Derived class did not call super.onRestoreInstanceState()");
        }
    }

    @Override // java.lang.Comparable
    public final int compareTo(Preference preference) {
        Preference preference2 = preference;
        int i6 = this.f2978m;
        int i10 = preference2.f2978m;
        if (i6 != i10) {
            return i6 - i10;
        }
        CharSequence charSequence = this.f2980o;
        CharSequence charSequence2 = preference2.f2980o;
        if (charSequence == charSequence2) {
            return 0;
        }
        if (charSequence == null) {
            return 1;
        }
        if (charSequence2 == null) {
            return -1;
        }
        return charSequence.toString().compareToIgnoreCase(preference2.f2980o.toString());
    }

    public void f(Bundle bundle) {
        if (n()) {
            this.S = false;
            Parcelable parcelableZ = z();
            if (!this.S) {
                throw new IllegalStateException("Derived class did not call super.onSaveInstanceState()");
            }
            if (parcelableZ != null) {
                bundle.putParcelable(this.f2984s, parcelableZ);
            }
        }
    }

    public final Bundle g() {
        if (this.f2987v == null) {
            this.f2987v = new Bundle();
        }
        return this.f2987v;
    }

    long h() {
        return this.f2974i;
    }

    public final String i() {
        return this.f2984s;
    }

    public final int k(int i6) {
        return !V() ? i6 : this.f2973h.c().getInt(this.f2984s, i6);
    }

    public final String l(String str) {
        return !V() ? str : this.f2973h.c().getString(this.f2984s, str);
    }

    public CharSequence m() {
        l lVar = this.U;
        return lVar != null ? ((e2.b) lVar).h(this) : this.f2981p;
    }

    public final boolean n() {
        return !TextUtils.isEmpty(this.f2984s);
    }

    public boolean o() {
        return this.w && this.C && this.D;
    }

    public final boolean p() {
        String string;
        Context context = this.f2972e;
        AccessibilityManager accessibilityManager = (AccessibilityManager) context.getSystemService("accessibility");
        if (accessibilityManager == null || !accessibilityManager.isEnabled() || (string = Settings.Secure.getString(context.getContentResolver(), "enabled_accessibility_services")) == null) {
            return false;
        }
        return string.matches("(?i).*com.samsung.accessibility/com.samsung.android.app.talkback.TalkBackService.*") || string.matches("(?i).*com.samsung.android.accessibility.talkback/com.samsung.android.marvin.talkback.TalkBackService.*") || string.matches("(?i).*com.google.android.marvin.talkback.TalkBackService.*") || string.matches("(?i).*com.samsung.accessibility/com.samsung.accessibility.universalswitch.UniversalSwitchService.*");
    }

    public void q() {
        int iIndexOf;
        b bVar = this.P;
        if (bVar == null || (iIndexOf = bVar.f3078i.indexOf(this)) == -1) {
            return;
        }
        bVar.notifyItemChanged(iIndexOf, this);
    }

    public void r(boolean z2) {
        ArrayList arrayList = this.Q;
        if (arrayList == null) {
            return;
        }
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            Preference preference = (Preference) arrayList.get(i6);
            if (preference.C == z2) {
                preference.C = !z2;
                preference.r(preference.U());
                preference.q();
            }
        }
    }

    public void s() {
        String str = this.A;
        if (TextUtils.isEmpty(str)) {
            return;
        }
        z zVar = this.f2973h;
        Preference preferenceA = zVar == null ? null : zVar.a(str);
        if (preferenceA == null) {
            StringBuilder sbT = android.support.v4.media.e.t("Dependency \"", str, "\" not found for preference \"");
            sbT.append(this.f2984s);
            sbT.append("\" (title: \"");
            sbT.append((Object) this.f2980o);
            sbT.append("\"");
            throw new IllegalStateException(sbT.toString());
        }
        if (preferenceA.Q == null) {
            preferenceA.Q = new ArrayList();
        }
        preferenceA.Q.add(this);
        boolean zU = preferenceA.U();
        if (this.C == zU) {
            this.C = !zU;
            r(U());
            q();
        }
    }

    public void t(z zVar) {
        long j10;
        this.f2973h = zVar;
        if (!this.f2975j) {
            synchronized (zVar) {
                j10 = zVar.f21917b;
                zVar.f21917b = 1 + j10;
            }
            this.f2974i = j10;
        }
        if (V()) {
            z zVar2 = this.f2973h;
            if ((zVar2 != null ? zVar2.c() : null).contains(this.f2984s)) {
                B(null, true);
                return;
            }
        }
        Object obj = this.B;
        if (obj != null) {
            B(obj, false);
        }
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        CharSequence charSequence = this.f2980o;
        if (!TextUtils.isEmpty(charSequence)) {
            sb2.append(charSequence);
            sb2.append(' ');
        }
        CharSequence charSequenceM = m();
        if (!TextUtils.isEmpty(charSequenceM)) {
            sb2.append(charSequenceM);
            sb2.append(' ');
        }
        if (sb2.length() > 0) {
            sb2.setLength(sb2.length() - 1);
        }
        return sb2.toString();
    }

    public void u(c0 c0Var) {
        Integer numValueOf;
        View view = c0Var.itemView;
        view.setOnClickListener(this.V);
        view.setId(this.f2979n);
        TextView textView = (TextView) c0Var.q(android.R.id.summary);
        if (textView != null) {
            CharSequence charSequenceM = m();
            if (TextUtils.isEmpty(charSequenceM)) {
                textView.setVisibility(8);
                numValueOf = null;
            } else {
                textView.setText(charSequenceM);
                L(textView);
                if (this.f2969a0) {
                    textView.setTextColor(this.f2970b0);
                    Log.d("SeslPreference", "set Summary Color : " + this.f2970b0);
                } else {
                    ColorStateList colorStateList = this.f2971c0;
                    if (colorStateList != null) {
                        textView.setTextColor(colorStateList);
                    }
                }
                textView.setVisibility(0);
                numValueOf = Integer.valueOf(textView.getCurrentTextColor());
            }
        } else {
            numValueOf = null;
        }
        c0Var.f21865l = 0;
        boolean z2 = this.W;
        int i6 = this.Y;
        boolean z3 = this.X;
        c0Var.f21867n = z2;
        c0Var.f21866m = i6;
        c0Var.f21868o = z3;
        TextView textView2 = (TextView) c0Var.q(android.R.id.title);
        boolean z9 = this.f2988x;
        if (textView2 != null) {
            CharSequence charSequence = this.f2980o;
            boolean zIsEmpty = TextUtils.isEmpty(charSequence);
            boolean z10 = this.I;
            boolean z11 = this.H;
            if (!zIsEmpty) {
                textView2.setText(charSequence);
                textView2.setVisibility(0);
                if (z11) {
                    textView2.setSingleLine(z10);
                }
                if (!z9 && o() && numValueOf != null) {
                    textView2.setTextColor(numValueOf.intValue());
                }
            } else if (TextUtils.isEmpty(charSequence) && (this instanceof PreferenceCategory)) {
                textView2.setVisibility(0);
                if (z11) {
                    textView2.setSingleLine(z10);
                }
            } else {
                textView2.setVisibility(8);
            }
        }
        ImageView imageView = (ImageView) c0Var.q(android.R.id.icon);
        boolean z12 = this.J;
        if (imageView != null) {
            int i10 = this.f2982q;
            if (i10 != 0 || this.f2983r != null) {
                if (this.f2983r == null) {
                    this.f2983r = c.E(this.f2972e, i10);
                }
                Drawable drawable = this.f2983r;
                if (drawable != null) {
                    imageView.setImageDrawable(drawable);
                }
            }
            if (this.f2983r != null) {
                imageView.setVisibility(0);
            } else {
                imageView.setVisibility(z12 ? 4 : 8);
            }
        }
        View viewQ = c0Var.q(R.id.icon_frame);
        if (viewQ == null) {
            viewQ = c0Var.q(android.R.id.icon_frame);
        }
        if (viewQ != null) {
            if (this.f2983r != null) {
                viewQ.setVisibility(0);
            } else {
                viewQ.setVisibility(z12 ? 4 : 8);
            }
        }
        if (this.L) {
            I(view, o());
        } else {
            I(view, true);
        }
        view.setFocusable(z9);
        view.setClickable(z9);
        c0Var.f21863j = this.F;
        c0Var.f21864k = this.G;
        boolean z13 = this.K;
        if (z13 && this.T == null) {
            this.T = new k(this);
        }
        view.setOnCreateContextMenuListener(z13 ? this.T : null);
        view.setLongClickable(z13);
        if (!z13 || z9) {
            return;
        }
        WeakHashMap weakHashMap = y0.f25901a;
        k0.q(view, null);
    }

    public void v() {
    }

    public void w() {
        W();
    }

    public Object x(TypedArray typedArray, int i6) {
        return null;
    }

    public void y(Parcelable parcelable) {
        this.S = true;
        if (parcelable != AbsSavedState.EMPTY_STATE && parcelable != null) {
            throw new IllegalArgumentException("Wrong state class -- expecting Preference State");
        }
    }

    public Parcelable z() {
        this.S = true;
        return AbsSavedState.EMPTY_STATE;
    }

    public Preference(Context context, AttributeSet attributeSet, int i6) {
        this(context, attributeSet, i6, 0);
    }

    public Preference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, c.v(context, R.attr.preferenceStyle, android.R.attr.preferenceStyle));
    }

    public Preference(Context context) {
        this(context, null);
    }
}
