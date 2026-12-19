package s3;

import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public final class k extends Drawable.ConstantState {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f21980a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public j f21981b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ColorStateList f21982c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public PorterDuff.Mode f21983d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f21984e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Bitmap f21985f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public ColorStateList f21986g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public PorterDuff.Mode f21987h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f21988i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f21989j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f21990k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Paint f21991l;

    public k(k kVar) {
        this.f21982c = null;
        this.f21983d = m.f21993p;
        if (kVar != null) {
            this.f21980a = kVar.f21980a;
            j jVar = new j(kVar.f21981b);
            this.f21981b = jVar;
            if (kVar.f21981b.f21969e != null) {
                jVar.f21969e = new Paint(kVar.f21981b.f21969e);
            }
            if (kVar.f21981b.f21968d != null) {
                this.f21981b.f21968d = new Paint(kVar.f21981b.f21968d);
            }
            this.f21982c = kVar.f21982c;
            this.f21983d = kVar.f21983d;
            this.f21984e = kVar.f21984e;
        }
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public int getChangingConfigurations() {
        return this.f21980a;
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final Drawable newDrawable() {
        return new m(this);
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final Drawable newDrawable(Resources resources) {
        return new m(this);
    }

    public k() {
        this.f21982c = null;
        this.f21983d = m.f21993p;
        this.f21981b = new j();
    }
}
