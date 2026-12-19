package s3;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.PorterDuff;
import android.graphics.Shader;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final Matrix f21964p = new Matrix();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Path f21965a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Path f21966b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Matrix f21967c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Paint f21968d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Paint f21969e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public PathMeasure f21970f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final g f21971g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f21972h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f21973i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f21974j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f21975k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f21976l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public String f21977m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Boolean f21978n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final androidx.collection.b f21979o;

    public j() {
        this.f21967c = new Matrix();
        this.f21972h = 0.0f;
        this.f21973i = 0.0f;
        this.f21974j = 0.0f;
        this.f21975k = 0.0f;
        this.f21976l = ScoverState.TYPE_NFC_SMART_COVER;
        this.f21977m = null;
        this.f21978n = null;
        this.f21979o = new androidx.collection.b();
        this.f21971g = new g();
        this.f21965a = new Path();
        this.f21966b = new Path();
    }

    public final void a(g gVar, Matrix matrix, Canvas canvas, int i6, int i10) {
        int i11;
        float f10;
        boolean z2;
        gVar.f21948a.set(matrix);
        Matrix matrix2 = gVar.f21948a;
        matrix2.preConcat(gVar.f21957j);
        canvas.save();
        char c3 = 0;
        int i12 = 0;
        while (true) {
            ArrayList arrayList = gVar.f21949b;
            if (i12 >= arrayList.size()) {
                canvas.restore();
                return;
            }
            h hVar = (h) arrayList.get(i12);
            if (hVar instanceof g) {
                a((g) hVar, matrix2, canvas, i6, i10);
            } else {
                if (hVar instanceof i) {
                    i iVar = (i) hVar;
                    float f11 = i6 / this.f21974j;
                    float f12 = i10 / this.f21975k;
                    float fMin = Math.min(f11, f12);
                    Matrix matrix3 = this.f21967c;
                    matrix3.set(matrix2);
                    matrix3.postScale(f11, f12);
                    float[] fArr = {0.0f, 1.0f, 1.0f, 0.0f};
                    matrix2.mapVectors(fArr);
                    float fHypot = (float) Math.hypot(fArr[c3], fArr[1]);
                    i11 = i12;
                    float fHypot2 = (float) Math.hypot(fArr[2], fArr[3]);
                    float f13 = (fArr[0] * fArr[3]) - (fArr[1] * fArr[2]);
                    float fMax = Math.max(fHypot, fHypot2);
                    float fAbs = fMax > 0.0f ? Math.abs(f13) / fMax : 0.0f;
                    if (fAbs != 0.0f) {
                        iVar.getClass();
                        Path path = this.f21965a;
                        path.reset();
                        r0.f[] fVarArr = iVar.f21960a;
                        if (fVarArr != null) {
                            r0.f.b(fVarArr, path);
                        }
                        Path path2 = this.f21966b;
                        path2.reset();
                        if (iVar instanceof e) {
                            path2.setFillType(iVar.f21962c == 0 ? Path.FillType.WINDING : Path.FillType.EVEN_ODD);
                            path2.addPath(path, matrix3);
                            canvas.clipPath(path2);
                        } else {
                            f fVar = (f) iVar;
                            float f14 = fVar.f21942j;
                            if (f14 != 0.0f || fVar.f21943k != 1.0f) {
                                float f15 = fVar.f21944l;
                                float f16 = (f14 + f15) % 1.0f;
                                float f17 = (fVar.f21943k + f15) % 1.0f;
                                if (this.f21970f == null) {
                                    this.f21970f = new PathMeasure();
                                }
                                this.f21970f.setPath(path, false);
                                float length = this.f21970f.getLength();
                                float f18 = f16 * length;
                                float f19 = f17 * length;
                                path.reset();
                                if (f18 > f19) {
                                    this.f21970f.getSegment(f18, length, path, true);
                                    f10 = 0.0f;
                                    this.f21970f.getSegment(0.0f, f19, path, true);
                                } else {
                                    f10 = 0.0f;
                                    this.f21970f.getSegment(f18, f19, path, true);
                                }
                                path.rLineTo(f10, f10);
                            }
                            path2.addPath(path, matrix3);
                            q0.c cVar = fVar.f21939g;
                            if ((((Shader) cVar.f20460c) != null) || cVar.f20459b != 0) {
                                if (this.f21969e == null) {
                                    Paint paint = new Paint(1);
                                    this.f21969e = paint;
                                    paint.setStyle(Paint.Style.FILL);
                                }
                                Paint paint2 = this.f21969e;
                                Object obj = cVar.f20460c;
                                if (((Shader) obj) != null) {
                                    Shader shader = (Shader) obj;
                                    shader.setLocalMatrix(matrix3);
                                    paint2.setShader(shader);
                                    paint2.setAlpha(Math.round(fVar.f21941i * 255.0f));
                                } else {
                                    paint2.setShader(null);
                                    paint2.setAlpha(ScoverState.TYPE_NFC_SMART_COVER);
                                    int i13 = cVar.f20459b;
                                    float f20 = fVar.f21941i;
                                    PorterDuff.Mode mode = m.f21993p;
                                    paint2.setColor((i13 & 16777215) | (((int) (Color.alpha(i13) * f20)) << 24));
                                }
                                paint2.setColorFilter(null);
                                path2.setFillType(fVar.f21962c == 0 ? Path.FillType.WINDING : Path.FillType.EVEN_ODD);
                                canvas.drawPath(path2, paint2);
                            }
                            q0.c cVar2 = fVar.f21937e;
                            if ((((Shader) cVar2.f20460c) != null) || cVar2.f20459b != 0) {
                                if (this.f21968d == null) {
                                    z2 = true;
                                    Paint paint3 = new Paint(1);
                                    this.f21968d = paint3;
                                    paint3.setStyle(Paint.Style.STROKE);
                                } else {
                                    z2 = true;
                                }
                                Paint paint4 = this.f21968d;
                                Paint.Join join = fVar.f21946n;
                                if (join != null) {
                                    paint4.setStrokeJoin(join);
                                }
                                Paint.Cap cap = fVar.f21945m;
                                if (cap != null) {
                                    paint4.setStrokeCap(cap);
                                }
                                paint4.setStrokeMiter(fVar.f21947o);
                                Object obj2 = cVar2.f20460c;
                                if (((Shader) obj2) == null) {
                                    z2 = false;
                                }
                                if (z2) {
                                    Shader shader2 = (Shader) obj2;
                                    shader2.setLocalMatrix(matrix3);
                                    paint4.setShader(shader2);
                                    paint4.setAlpha(Math.round(fVar.f21940h * 255.0f));
                                } else {
                                    paint4.setShader(null);
                                    paint4.setAlpha(ScoverState.TYPE_NFC_SMART_COVER);
                                    int i14 = cVar2.f20459b;
                                    float f21 = fVar.f21940h;
                                    PorterDuff.Mode mode2 = m.f21993p;
                                    paint4.setColor((i14 & 16777215) | (((int) (Color.alpha(i14) * f21)) << 24));
                                }
                                paint4.setColorFilter(null);
                                paint4.setStrokeWidth(fVar.f21938f * fAbs * fMin);
                                canvas.drawPath(path2, paint4);
                            }
                        }
                    }
                }
                i12 = i11 + 1;
                c3 = 0;
            }
            i11 = i12;
            i12 = i11 + 1;
            c3 = 0;
        }
    }

    public float getAlpha() {
        return getRootAlpha() / 255.0f;
    }

    public int getRootAlpha() {
        return this.f21976l;
    }

    public void setAlpha(float f10) {
        setRootAlpha((int) (f10 * 255.0f));
    }

    public void setRootAlpha(int i6) {
        this.f21976l = i6;
    }

    public j(j jVar) {
        this.f21967c = new Matrix();
        this.f21972h = 0.0f;
        this.f21973i = 0.0f;
        this.f21974j = 0.0f;
        this.f21975k = 0.0f;
        this.f21976l = ScoverState.TYPE_NFC_SMART_COVER;
        this.f21977m = null;
        this.f21978n = null;
        androidx.collection.b bVar = new androidx.collection.b();
        this.f21979o = bVar;
        this.f21971g = new g(jVar.f21971g, bVar);
        this.f21965a = new Path(jVar.f21965a);
        this.f21966b = new Path(jVar.f21966b);
        this.f21972h = jVar.f21972h;
        this.f21973i = jVar.f21973i;
        this.f21974j = jVar.f21974j;
        this.f21975k = jVar.f21975k;
        this.f21976l = jVar.f21976l;
        this.f21977m = jVar.f21977m;
        String str = jVar.f21977m;
        if (str != null) {
            bVar.put(str, this);
        }
        this.f21978n = jVar.f21978n;
    }
}
