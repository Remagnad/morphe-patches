package w6;

import android.content.res.ColorStateList;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import com.samsung.android.sdk.cover.ScoverState;

/* JADX INFO: loaded from: classes.dex */
public final class g extends Drawable.ConstantState {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public k f24684a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public o6.a f24685b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ColorStateList f24686c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ColorStateList f24687d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ColorStateList f24688e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ColorStateList f24689f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public PorterDuff.Mode f24690g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Rect f24691h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float f24692i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f24693j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f24694k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f24695l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f24696m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public float f24697n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final float f24698o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f24699p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f24700q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f24701r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f24702s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f24703t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final Paint.Style f24704u;

    public g(k kVar) {
        this.f24686c = null;
        this.f24687d = null;
        this.f24688e = null;
        this.f24689f = null;
        this.f24690g = PorterDuff.Mode.SRC_IN;
        this.f24691h = null;
        this.f24692i = 1.0f;
        this.f24693j = 1.0f;
        this.f24695l = ScoverState.TYPE_NFC_SMART_COVER;
        this.f24696m = 0.0f;
        this.f24697n = 0.0f;
        this.f24698o = 0.0f;
        this.f24699p = 0;
        this.f24700q = 0;
        this.f24701r = 0;
        this.f24702s = 0;
        this.f24703t = false;
        this.f24704u = Paint.Style.FILL_AND_STROKE;
        this.f24684a = kVar;
        this.f24685b = null;
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final int getChangingConfigurations() {
        return 0;
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final Drawable newDrawable() {
        h hVar = new h(this);
        hVar.f24709k = true;
        return hVar;
    }

    public g(g gVar) {
        this.f24686c = null;
        this.f24687d = null;
        this.f24688e = null;
        this.f24689f = null;
        this.f24690g = PorterDuff.Mode.SRC_IN;
        this.f24691h = null;
        this.f24692i = 1.0f;
        this.f24693j = 1.0f;
        this.f24695l = ScoverState.TYPE_NFC_SMART_COVER;
        this.f24696m = 0.0f;
        this.f24697n = 0.0f;
        this.f24698o = 0.0f;
        this.f24699p = 0;
        this.f24700q = 0;
        this.f24701r = 0;
        this.f24702s = 0;
        this.f24703t = false;
        this.f24704u = Paint.Style.FILL_AND_STROKE;
        this.f24684a = gVar.f24684a;
        this.f24685b = gVar.f24685b;
        this.f24694k = gVar.f24694k;
        this.f24686c = gVar.f24686c;
        this.f24687d = gVar.f24687d;
        this.f24690g = gVar.f24690g;
        this.f24689f = gVar.f24689f;
        this.f24695l = gVar.f24695l;
        this.f24692i = gVar.f24692i;
        this.f24701r = gVar.f24701r;
        this.f24699p = gVar.f24699p;
        this.f24703t = gVar.f24703t;
        this.f24693j = gVar.f24693j;
        this.f24696m = gVar.f24696m;
        this.f24697n = gVar.f24697n;
        this.f24698o = gVar.f24698o;
        this.f24700q = gVar.f24700q;
        this.f24702s = gVar.f24702s;
        this.f24688e = gVar.f24688e;
        this.f24704u = gVar.f24704u;
        if (gVar.f24691h != null) {
            this.f24691h = new Rect(gVar.f24691h);
        }
    }
}
