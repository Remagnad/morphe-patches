package s3;

import android.graphics.Matrix;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class g extends h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Matrix f21948a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f21949b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f21950c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f21951d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f21952e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f21953f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f21954g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f21955h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f21956i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Matrix f21957j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f21958k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public String f21959l;

    public g(g gVar, androidx.collection.b bVar) {
        i eVar;
        this.f21948a = new Matrix();
        this.f21949b = new ArrayList();
        this.f21950c = 0.0f;
        this.f21951d = 0.0f;
        this.f21952e = 0.0f;
        this.f21953f = 1.0f;
        this.f21954g = 1.0f;
        this.f21955h = 0.0f;
        this.f21956i = 0.0f;
        Matrix matrix = new Matrix();
        this.f21957j = matrix;
        this.f21959l = null;
        this.f21950c = gVar.f21950c;
        this.f21951d = gVar.f21951d;
        this.f21952e = gVar.f21952e;
        this.f21953f = gVar.f21953f;
        this.f21954g = gVar.f21954g;
        this.f21955h = gVar.f21955h;
        this.f21956i = gVar.f21956i;
        String str = gVar.f21959l;
        this.f21959l = str;
        this.f21958k = gVar.f21958k;
        if (str != null) {
            bVar.put(str, this);
        }
        matrix.set(gVar.f21957j);
        ArrayList arrayList = gVar.f21949b;
        for (int i6 = 0; i6 < arrayList.size(); i6++) {
            Object obj = arrayList.get(i6);
            if (obj instanceof g) {
                this.f21949b.add(new g((g) obj, bVar));
            } else {
                if (obj instanceof f) {
                    eVar = new f((f) obj);
                } else {
                    if (!(obj instanceof e)) {
                        throw new IllegalStateException("Unknown object in the tree!");
                    }
                    eVar = new e((e) obj);
                }
                this.f21949b.add(eVar);
                Object obj2 = eVar.f21961b;
                if (obj2 != null) {
                    bVar.put(obj2, eVar);
                }
            }
        }
    }

    @Override // s3.h
    public final boolean a() {
        int i6 = 0;
        while (true) {
            ArrayList arrayList = this.f21949b;
            if (i6 >= arrayList.size()) {
                return false;
            }
            if (((h) arrayList.get(i6)).a()) {
                return true;
            }
            i6++;
        }
    }

    @Override // s3.h
    public final boolean b(int[] iArr) {
        int i6 = 0;
        boolean zB = false;
        while (true) {
            ArrayList arrayList = this.f21949b;
            if (i6 >= arrayList.size()) {
                return zB;
            }
            zB |= ((h) arrayList.get(i6)).b(iArr);
            i6++;
        }
    }

    public final void c() {
        Matrix matrix = this.f21957j;
        matrix.reset();
        matrix.postTranslate(-this.f21951d, -this.f21952e);
        matrix.postScale(this.f21953f, this.f21954g);
        matrix.postRotate(this.f21950c, 0.0f, 0.0f);
        matrix.postTranslate(this.f21955h + this.f21951d, this.f21956i + this.f21952e);
    }

    public String getGroupName() {
        return this.f21959l;
    }

    public Matrix getLocalMatrix() {
        return this.f21957j;
    }

    public float getPivotX() {
        return this.f21951d;
    }

    public float getPivotY() {
        return this.f21952e;
    }

    public float getRotation() {
        return this.f21950c;
    }

    public float getScaleX() {
        return this.f21953f;
    }

    public float getScaleY() {
        return this.f21954g;
    }

    public float getTranslateX() {
        return this.f21955h;
    }

    public float getTranslateY() {
        return this.f21956i;
    }

    public void setPivotX(float f10) {
        if (f10 != this.f21951d) {
            this.f21951d = f10;
            c();
        }
    }

    public void setPivotY(float f10) {
        if (f10 != this.f21952e) {
            this.f21952e = f10;
            c();
        }
    }

    public void setRotation(float f10) {
        if (f10 != this.f21950c) {
            this.f21950c = f10;
            c();
        }
    }

    public void setScaleX(float f10) {
        if (f10 != this.f21953f) {
            this.f21953f = f10;
            c();
        }
    }

    public void setScaleY(float f10) {
        if (f10 != this.f21954g) {
            this.f21954g = f10;
            c();
        }
    }

    public void setTranslateX(float f10) {
        if (f10 != this.f21955h) {
            this.f21955h = f10;
            c();
        }
    }

    public void setTranslateY(float f10) {
        if (f10 != this.f21956i) {
            this.f21956i = f10;
            c();
        }
    }

    public g() {
        this.f21948a = new Matrix();
        this.f21949b = new ArrayList();
        this.f21950c = 0.0f;
        this.f21951d = 0.0f;
        this.f21952e = 0.0f;
        this.f21953f = 1.0f;
        this.f21954g = 1.0f;
        this.f21955h = 0.0f;
        this.f21956i = 0.0f;
        this.f21957j = new Matrix();
        this.f21959l = null;
    }
}
