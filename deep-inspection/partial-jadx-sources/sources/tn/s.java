package tn;

import java.io.IOException;
import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends on.a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f23425h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ f.o f23426i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ r f23427j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(r rVar, Object[] objArr, f.o oVar) {
        super("OkHttp %s ACK Settings", objArr);
        this.f23427j = rVar;
        this.f23426i = oVar;
    }

    @Override // on.a
    public final void a() {
        z[] zVarArr;
        long j10;
        r rVar = this.f23427j;
        boolean z2 = this.f23425h;
        f.o oVar = this.f23426i;
        synchronized (((u) rVar.f23424j).w) {
            synchronized (((u) rVar.f23424j)) {
                try {
                    int iC = ((u) rVar.f23424j).f23444u.c();
                    if (z2) {
                        f.o oVar2 = ((u) rVar.f23424j).f23444u;
                        oVar2.f10081e = 0;
                        Arrays.fill((int[]) oVar2.f10082h, 0);
                    }
                    f.o oVar3 = ((u) rVar.f23424j).f23444u;
                    oVar3.getClass();
                    int i6 = 0;
                    while (true) {
                        boolean z3 = true;
                        if (i6 >= 10) {
                            break;
                        }
                        if (((1 << i6) & oVar.f10081e) == 0) {
                            z3 = false;
                        }
                        if (z3) {
                            oVar3.f(i6, ((int[]) oVar.f10082h)[i6]);
                        }
                        i6++;
                    }
                    int iC2 = ((u) rVar.f23424j).f23444u.c();
                    zVarArr = null;
                    if (iC2 == -1 || iC2 == iC) {
                        j10 = 0;
                    } else {
                        j10 = iC2 - iC;
                        if (!((u) rVar.f23424j).f23432i.isEmpty()) {
                            zVarArr = (z[]) ((u) rVar.f23424j).f23432i.values().toArray(new z[((u) rVar.f23424j).f23432i.size()]);
                        }
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            try {
                Object obj = rVar.f23424j;
                ((u) obj).w.N(((u) obj).f23444u);
            } catch (IOException unused) {
                ((u) rVar.f23424j).U();
            }
        }
        if (zVarArr != null) {
            for (z zVar : zVarArr) {
                synchronized (zVar) {
                    zVar.f23470b += j10;
                    if (j10 > 0) {
                        zVar.notifyAll();
                    }
                }
            }
        }
        u.f23429z.execute(new t(rVar, ((u) rVar.f23424j).f23433j));
    }
}
