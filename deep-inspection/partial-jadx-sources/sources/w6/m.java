package w6;

import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.RectF;
import java.util.ArrayList;
import java.util.BitSet;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final u[] f24739a = new u[4];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Matrix[] f24740b = new Matrix[4];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Matrix[] f24741c = new Matrix[4];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final PointF f24742d = new PointF();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Path f24743e = new Path();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Path f24744f = new Path();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final u f24745g = new u();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float[] f24746h = new float[2];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float[] f24747i = new float[2];

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Path f24748j = new Path();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Path f24749k = new Path();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f24750l = true;

    public m() {
        for (int i6 = 0; i6 < 4; i6++) {
            this.f24739a[i6] = new u();
            this.f24740b[i6] = new Matrix();
            this.f24741c[i6] = new Matrix();
        }
    }

    public final void a(k kVar, float f10, RectF rectF, f fVar, Path path) {
        int i6;
        Matrix[] matrixArr;
        float[] fArr;
        Matrix[] matrixArr2;
        u[] uVarArr;
        e eVar;
        Path path2;
        char c3;
        c cVar;
        g.b bVar;
        m mVar = this;
        Path path3 = path;
        path.rewind();
        Path path4 = mVar.f24743e;
        path4.rewind();
        Path path5 = mVar.f24744f;
        path5.rewind();
        path5.addRect(rectF, Path.Direction.CW);
        int i10 = 0;
        while (true) {
            i6 = 4;
            matrixArr = mVar.f24741c;
            fArr = mVar.f24746h;
            matrixArr2 = mVar.f24740b;
            uVarArr = mVar.f24739a;
            if (i10 >= 4) {
                break;
            }
            if (i10 == 1) {
                cVar = kVar.f24732g;
            } else if (i10 != 2) {
                cVar = i10 != 3 ? kVar.f24731f : kVar.f24730e;
            } else {
                cVar = kVar.f24733h;
            }
            if (i10 == 1) {
                bVar = kVar.f24728c;
            } else if (i10 != 2) {
                bVar = i10 != 3 ? kVar.f24727b : kVar.f24726a;
            } else {
                bVar = kVar.f24729d;
            }
            u uVar = uVarArr[i10];
            bVar.getClass();
            bVar.g(f10, cVar.a(rectF), uVar);
            int i11 = i10 + 1;
            float f11 = i11 * 90;
            matrixArr2[i10].reset();
            PointF pointF = mVar.f24742d;
            if (i10 == 1) {
                pointF.set(rectF.right, rectF.bottom);
            } else if (i10 == 2) {
                pointF.set(rectF.left, rectF.bottom);
            } else if (i10 != 3) {
                pointF.set(rectF.right, rectF.top);
            } else {
                pointF.set(rectF.left, rectF.top);
            }
            matrixArr2[i10].setTranslate(pointF.x, pointF.y);
            matrixArr2[i10].preRotate(f11);
            u uVar2 = uVarArr[i10];
            fArr[0] = uVar2.f24771c;
            fArr[1] = uVar2.f24772d;
            matrixArr2[i10].mapPoints(fArr);
            matrixArr[i10].reset();
            matrixArr[i10].setTranslate(fArr[0], fArr[1]);
            matrixArr[i10].preRotate(f11);
            i10 = i11;
        }
        char c7 = 1;
        char c10 = 0;
        int i12 = 0;
        while (i12 < i6) {
            u uVar3 = uVarArr[i12];
            fArr[c10] = uVar3.f24769a;
            fArr[c7] = uVar3.f24770b;
            matrixArr2[i12].mapPoints(fArr);
            if (i12 == 0) {
                path3.moveTo(fArr[c10], fArr[c7]);
            } else {
                path3.lineTo(fArr[c10], fArr[c7]);
            }
            uVarArr[i12].b(matrixArr2[i12], path3);
            if (fVar != 0) {
                u uVar4 = uVarArr[i12];
                Matrix matrix = matrixArr2[i12];
                h hVar = (h) fVar.f24683h;
                BitSet bitSet = hVar.f24708j;
                uVar4.getClass();
                bitSet.set(i12, false);
                uVar4.a(uVar4.f24774f);
                hVar.f24706h[i12] = new n(new ArrayList(uVar4.f24776h), new Matrix(matrix));
            }
            int i13 = i12 + 1;
            int i14 = i13 % 4;
            u uVar5 = uVarArr[i12];
            fArr[0] = uVar5.f24771c;
            fArr[1] = uVar5.f24772d;
            matrixArr2[i12].mapPoints(fArr);
            u uVar6 = uVarArr[i14];
            float f12 = uVar6.f24769a;
            float[] fArr2 = mVar.f24747i;
            fArr2[0] = f12;
            fArr2[1] = uVar6.f24770b;
            matrixArr2[i14].mapPoints(fArr2);
            float fMax = Math.max(((float) Math.hypot(fArr[0] - fArr2[0], fArr[1] - fArr2[1])) - 0.001f, 0.0f);
            u uVar7 = uVarArr[i12];
            fArr[0] = uVar7.f24771c;
            fArr[1] = uVar7.f24772d;
            matrixArr2[i12].mapPoints(fArr);
            if (i12 == 1 || i12 == 3) {
                Math.abs(rectF.centerX() - fArr[0]);
            } else {
                Math.abs(rectF.centerY() - fArr[1]);
            }
            u uVar8 = mVar.f24745g;
            uVar8.d(0.0f, 270.0f, 0.0f);
            if (i12 == 1) {
                eVar = kVar.f24736k;
            } else if (i12 != 2) {
                eVar = i12 != 3 ? kVar.f24735j : kVar.f24734i;
            } else {
                eVar = kVar.f24737l;
            }
            eVar.getClass();
            uVar8.c(fMax, 0.0f);
            Path path6 = mVar.f24748j;
            path6.reset();
            uVar8.b(matrixArr[i12], path6);
            if (mVar.f24750l && (mVar.b(path6, i12) || mVar.b(path6, i14))) {
                path6.op(path6, path5, Path.Op.DIFFERENCE);
                fArr[0] = uVar8.f24769a;
                fArr[1] = uVar8.f24770b;
                matrixArr[i12].mapPoints(fArr);
                path4.moveTo(fArr[0], fArr[1]);
                uVar8.b(matrixArr[i12], path4);
                path2 = path;
            } else {
                path2 = path;
                uVar8.b(matrixArr[i12], path2);
            }
            if (fVar != 0) {
                Matrix matrix2 = matrixArr[i12];
                h hVar2 = (h) fVar.f24683h;
                c3 = 0;
                hVar2.f24708j.set(i12 + 4, false);
                uVar8.a(uVar8.f24774f);
                hVar2.f24707i[i12] = new n(new ArrayList(uVar8.f24776h), new Matrix(matrix2));
            } else {
                c3 = 0;
            }
            i12 = i13;
            c10 = c3;
            path3 = path2;
            c7 = 1;
            i6 = 4;
            mVar = this;
        }
        Path path7 = path3;
        path.close();
        path4.close();
        if (path4.isEmpty()) {
            return;
        }
        path7.op(path4, Path.Op.UNION);
    }

    public final boolean b(Path path, int i6) {
        Path path2 = this.f24749k;
        path2.reset();
        this.f24739a[i6].b(this.f24740b[i6], path2);
        RectF rectF = new RectF();
        path.computeBounds(rectF, true);
        path2.computeBounds(rectF, true);
        path.op(path2, Path.Op.INTERSECT);
        path.computeBounds(rectF, true);
        if (rectF.isEmpty()) {
            return rectF.width() > 1.0f && rectF.height() > 1.0f;
        }
        return true;
    }
}
