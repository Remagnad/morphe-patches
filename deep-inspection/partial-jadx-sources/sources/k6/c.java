package k6;

import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import com.google.android.material.button.MaterialButton;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;
import w6.g;
import w6.h;
import w6.k;
import w6.v;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final MaterialButton f16139a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public k f16140b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f16141c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f16142d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16143e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f16144f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f16145g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f16146h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public PorterDuff.Mode f16147i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ColorStateList f16148j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ColorStateList f16149k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ColorStateList f16150l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public h f16151m;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f16155q;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public RippleDrawable f16157s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f16158t;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f16152n = false;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f16153o = false;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f16154p = false;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f16156r = true;

    public c(MaterialButton materialButton, k kVar) {
        this.f16139a = materialButton;
        this.f16140b = kVar;
    }

    public final v a() {
        RippleDrawable rippleDrawable = this.f16157s;
        if (rippleDrawable == null || rippleDrawable.getNumberOfLayers() <= 1) {
            return null;
        }
        return this.f16157s.getNumberOfLayers() > 2 ? (v) this.f16157s.getDrawable(2) : (v) this.f16157s.getDrawable(1);
    }

    public final h b(boolean z2) {
        RippleDrawable rippleDrawable = this.f16157s;
        if (rippleDrawable == null || rippleDrawable.getNumberOfLayers() <= 0) {
            return null;
        }
        return (h) ((LayerDrawable) ((InsetDrawable) this.f16157s.getDrawable(0)).getDrawable()).getDrawable(!z2 ? 1 : 0);
    }

    public final void c(k kVar) {
        this.f16140b = kVar;
        if (b(false) != null) {
            b(false).setShapeAppearanceModel(kVar);
        }
        if (b(true) != null) {
            b(true).setShapeAppearanceModel(kVar);
        }
        if (a() != null) {
            a().setShapeAppearanceModel(kVar);
        }
    }

    public final void d(int i6, int i10) {
        WeakHashMap weakHashMap = y0.f25901a;
        MaterialButton materialButton = this.f16139a;
        int iF = l0.f(materialButton);
        int paddingTop = materialButton.getPaddingTop();
        int iE = l0.e(materialButton);
        int paddingBottom = materialButton.getPaddingBottom();
        int i11 = this.f16143e;
        int i12 = this.f16144f;
        this.f16144f = i10;
        this.f16143e = i6;
        if (!this.f16153o) {
            e();
        }
        l0.k(materialButton, iF, (paddingTop + i6) - i11, iE, (paddingBottom + i10) - i12);
    }

    public final void e() {
        h hVar = new h(this.f16140b);
        MaterialButton materialButton = this.f16139a;
        hVar.i(materialButton.getContext());
        s0.b.h(hVar, this.f16148j);
        PorterDuff.Mode mode = this.f16147i;
        if (mode != null) {
            s0.b.i(hVar, mode);
        }
        float f10 = this.f16146h;
        ColorStateList colorStateList = this.f16149k;
        hVar.f24705e.f24694k = f10;
        hVar.invalidateSelf();
        g gVar = hVar.f24705e;
        if (gVar.f24687d != colorStateList) {
            gVar.f24687d = colorStateList;
            hVar.onStateChange(hVar.getState());
        }
        h hVar2 = new h(this.f16140b);
        hVar2.setTint(0);
        float f11 = this.f16146h;
        int iC = this.f16152n ? k9.a.C(R.attr.colorSurface, materialButton) : 0;
        hVar2.f24705e.f24694k = f11;
        hVar2.invalidateSelf();
        ColorStateList colorStateListValueOf = ColorStateList.valueOf(iC);
        g gVar2 = hVar2.f24705e;
        if (gVar2.f24687d != colorStateListValueOf) {
            gVar2.f24687d = colorStateListValueOf;
            hVar2.onStateChange(hVar2.getState());
        }
        h hVar3 = new h(this.f16140b);
        this.f16151m = hVar3;
        s0.b.g(hVar3, -1);
        RippleDrawable rippleDrawable = new RippleDrawable(zn.a.V(this.f16150l), new InsetDrawable((Drawable) new LayerDrawable(new Drawable[]{hVar2, hVar}), this.f16141c, this.f16143e, this.f16142d, this.f16144f), this.f16151m);
        this.f16157s = rippleDrawable;
        materialButton.setInternalBackground(rippleDrawable);
        h hVarB = b(false);
        if (hVarB != null) {
            hVarB.j(this.f16158t);
            hVarB.setState(materialButton.getDrawableState());
        }
    }

    public final void f() {
        h hVarB = b(false);
        h hVarB2 = b(true);
        if (hVarB != null) {
            float f10 = this.f16146h;
            ColorStateList colorStateList = this.f16149k;
            hVarB.f24705e.f24694k = f10;
            hVarB.invalidateSelf();
            g gVar = hVarB.f24705e;
            if (gVar.f24687d != colorStateList) {
                gVar.f24687d = colorStateList;
                hVarB.onStateChange(hVarB.getState());
            }
            if (hVarB2 != null) {
                float f11 = this.f16146h;
                int iC = this.f16152n ? k9.a.C(R.attr.colorSurface, this.f16139a) : 0;
                hVarB2.f24705e.f24694k = f11;
                hVarB2.invalidateSelf();
                ColorStateList colorStateListValueOf = ColorStateList.valueOf(iC);
                g gVar2 = hVarB2.f24705e;
                if (gVar2.f24687d != colorStateListValueOf) {
                    gVar2.f24687d = colorStateListValueOf;
                    hVarB2.onStateChange(hVarB2.getState());
                }
            }
        }
    }
}
