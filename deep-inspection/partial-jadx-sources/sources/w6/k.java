package w6;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final i f24725m = new i(0.5f);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g.b f24726a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g.b f24727b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g.b f24728c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final g.b f24729d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f24730e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final c f24731f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final c f24732g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final c f24733h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final e f24734i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final e f24735j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final e f24736k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final e f24737l;

    public k(w8.d dVar) {
        this.f24726a = (g.b) dVar.f24826a;
        this.f24727b = (g.b) dVar.f24827b;
        this.f24728c = (g.b) dVar.f24828c;
        this.f24729d = (g.b) dVar.f24829d;
        this.f24730e = (c) dVar.f24830e;
        this.f24731f = (c) dVar.f24831f;
        this.f24732g = (c) dVar.f24832g;
        this.f24733h = (c) dVar.f24833h;
        this.f24734i = (e) dVar.f24834i;
        this.f24735j = (e) dVar.f24835j;
        this.f24736k = (e) dVar.f24836k;
        this.f24737l = (e) dVar.f24837l;
    }

    public static w8.d a(Context context, int i6, int i10, c cVar) {
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(context, i6);
        if (i10 != 0) {
            contextThemeWrapper = new ContextThemeWrapper(contextThemeWrapper, i10);
        }
        TypedArray typedArrayObtainStyledAttributes = contextThemeWrapper.obtainStyledAttributes(d6.a.C);
        try {
            int i11 = typedArrayObtainStyledAttributes.getInt(0, 0);
            int i12 = typedArrayObtainStyledAttributes.getInt(3, i11);
            int i13 = typedArrayObtainStyledAttributes.getInt(4, i11);
            int i14 = typedArrayObtainStyledAttributes.getInt(2, i11);
            int i15 = typedArrayObtainStyledAttributes.getInt(1, i11);
            c cVarC = c(typedArrayObtainStyledAttributes, 5, cVar);
            c cVarC2 = c(typedArrayObtainStyledAttributes, 8, cVarC);
            c cVarC3 = c(typedArrayObtainStyledAttributes, 9, cVarC);
            c cVarC4 = c(typedArrayObtainStyledAttributes, 7, cVarC);
            c cVarC5 = c(typedArrayObtainStyledAttributes, 6, cVarC);
            w8.d dVar = new w8.d();
            g.b bVarS = k9.a.s(i12);
            dVar.f24826a = bVarS;
            w8.d.b(bVarS);
            dVar.f24830e = cVarC2;
            g.b bVarS2 = k9.a.s(i13);
            dVar.f24827b = bVarS2;
            w8.d.b(bVarS2);
            dVar.f24831f = cVarC3;
            g.b bVarS3 = k9.a.s(i14);
            dVar.f24828c = bVarS3;
            w8.d.b(bVarS3);
            dVar.f24832g = cVarC4;
            g.b bVarS4 = k9.a.s(i15);
            dVar.f24829d = bVarS4;
            w8.d.b(bVarS4);
            dVar.f24833h = cVarC5;
            return dVar;
        } finally {
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public static w8.d b(Context context, AttributeSet attributeSet, int i6, int i10) {
        a aVar = new a(0);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d6.a.w, i6, i10);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(1, 0);
        typedArrayObtainStyledAttributes.recycle();
        return a(context, resourceId, resourceId2, aVar);
    }

    public static c c(TypedArray typedArray, int i6, c cVar) {
        TypedValue typedValuePeekValue = typedArray.peekValue(i6);
        if (typedValuePeekValue == null) {
            return cVar;
        }
        int i10 = typedValuePeekValue.type;
        if (i10 == 5) {
            return new a(TypedValue.complexToDimensionPixelSize(typedValuePeekValue.data, typedArray.getResources().getDisplayMetrics()));
        }
        return i10 == 6 ? new i(typedValuePeekValue.getFraction(1.0f, 1.0f)) : cVar;
    }

    public final boolean d(RectF rectF) {
        boolean z2 = this.f24737l.getClass().equals(e.class) && this.f24735j.getClass().equals(e.class) && this.f24734i.getClass().equals(e.class) && this.f24736k.getClass().equals(e.class);
        float fA = this.f24730e.a(rectF);
        return z2 && ((this.f24731f.a(rectF) > fA ? 1 : (this.f24731f.a(rectF) == fA ? 0 : -1)) == 0 && (this.f24733h.a(rectF) > fA ? 1 : (this.f24733h.a(rectF) == fA ? 0 : -1)) == 0 && (this.f24732g.a(rectF) > fA ? 1 : (this.f24732g.a(rectF) == fA ? 0 : -1)) == 0) && ((this.f24727b instanceof j) && (this.f24726a instanceof j) && (this.f24728c instanceof j) && (this.f24729d instanceof j));
    }

    public final k e(float f10) {
        w8.d dVar = new w8.d(this);
        dVar.f24830e = new a(f10);
        dVar.f24831f = new a(f10);
        dVar.f24832g = new a(f10);
        dVar.f24833h = new a(f10);
        return new k(dVar);
    }

    public k() {
        this.f24726a = new j();
        this.f24727b = new j();
        this.f24728c = new j();
        this.f24729d = new j();
        this.f24730e = new a(0.0f);
        this.f24731f = new a(0.0f);
        this.f24732g = new a(0.0f);
        this.f24733h = new a(0.0f);
        this.f24734i = k9.a.t();
        this.f24735j = k9.a.t();
        this.f24736k = k9.a.t();
        this.f24737l = k9.a.t();
    }
}
