package s3;

import android.graphics.Paint;

/* JADX INFO: loaded from: classes.dex */
public final class f extends i {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public q0.c f21937e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f21938f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public q0.c f21939g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f21940h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f21941i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f21942j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f21943k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f21944l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Paint.Cap f21945m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Paint.Join f21946n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f21947o;

    public f() {
        this.f21938f = 0.0f;
        this.f21940h = 1.0f;
        this.f21941i = 1.0f;
        this.f21942j = 0.0f;
        this.f21943k = 1.0f;
        this.f21944l = 0.0f;
        this.f21945m = Paint.Cap.BUTT;
        this.f21946n = Paint.Join.MITER;
        this.f21947o = 4.0f;
    }

    @Override // s3.h
    public final boolean a() {
        return this.f21939g.e() || this.f21937e.e();
    }

    @Override // s3.h
    public final boolean b(int[] iArr) {
        return this.f21937e.f(iArr) | this.f21939g.f(iArr);
    }

    public float getFillAlpha() {
        return this.f21941i;
    }

    public int getFillColor() {
        return this.f21939g.f20459b;
    }

    public float getStrokeAlpha() {
        return this.f21940h;
    }

    public int getStrokeColor() {
        return this.f21937e.f20459b;
    }

    public float getStrokeWidth() {
        return this.f21938f;
    }

    public float getTrimPathEnd() {
        return this.f21943k;
    }

    public float getTrimPathOffset() {
        return this.f21944l;
    }

    public float getTrimPathStart() {
        return this.f21942j;
    }

    public void setFillAlpha(float f10) {
        this.f21941i = f10;
    }

    public void setFillColor(int i6) {
        this.f21939g.f20459b = i6;
    }

    public void setStrokeAlpha(float f10) {
        this.f21940h = f10;
    }

    public void setStrokeColor(int i6) {
        this.f21937e.f20459b = i6;
    }

    public void setStrokeWidth(float f10) {
        this.f21938f = f10;
    }

    public void setTrimPathEnd(float f10) {
        this.f21943k = f10;
    }

    public void setTrimPathOffset(float f10) {
        this.f21944l = f10;
    }

    public void setTrimPathStart(float f10) {
        this.f21942j = f10;
    }

    public f(f fVar) {
        super(fVar);
        this.f21938f = 0.0f;
        this.f21940h = 1.0f;
        this.f21941i = 1.0f;
        this.f21942j = 0.0f;
        this.f21943k = 1.0f;
        this.f21944l = 0.0f;
        this.f21945m = Paint.Cap.BUTT;
        this.f21946n = Paint.Join.MITER;
        this.f21947o = 4.0f;
        this.f21937e = fVar.f21937e;
        this.f21938f = fVar.f21938f;
        this.f21940h = fVar.f21940h;
        this.f21939g = fVar.f21939g;
        this.f21962c = fVar.f21962c;
        this.f21941i = fVar.f21941i;
        this.f21942j = fVar.f21942j;
        this.f21943k = fVar.f21943k;
        this.f21944l = fVar.f21944l;
        this.f21945m = fVar.f21945m;
        this.f21946n = fVar.f21946n;
        this.f21947o = fVar.f21947o;
    }
}
