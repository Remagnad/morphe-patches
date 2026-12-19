package s3;

/* JADX INFO: loaded from: classes.dex */
public abstract class i extends h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public r0.f[] f21960a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f21961b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21962c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f21963d;

    public i() {
        this.f21960a = null;
        this.f21962c = 0;
    }

    public r0.f[] getPathData() {
        return this.f21960a;
    }

    public String getPathName() {
        return this.f21961b;
    }

    public void setPathData(r0.f[] fVarArr) {
        if (!tm.a.e(this.f21960a, fVarArr)) {
            this.f21960a = tm.a.t(fVarArr);
            return;
        }
        r0.f[] fVarArr2 = this.f21960a;
        for (int i6 = 0; i6 < fVarArr.length; i6++) {
            fVarArr2[i6].f21086a = fVarArr[i6].f21086a;
            int i10 = 0;
            while (true) {
                float[] fArr = fVarArr[i6].f21087b;
                if (i10 < fArr.length) {
                    fVarArr2[i6].f21087b[i10] = fArr[i10];
                    i10++;
                }
            }
        }
    }

    public i(i iVar) {
        this.f21960a = null;
        this.f21962c = 0;
        this.f21961b = iVar.f21961b;
        this.f21963d = iVar.f21963d;
        this.f21960a = tm.a.t(iVar.f21960a);
    }
}
