package v0;

import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.Typeface;
import androidx.collection.k;
import f.o;
import java.util.concurrent.LinkedBlockingDeque;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public abstract class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final androidx.collection.e f24177a = new androidx.collection.e(16);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final ThreadPoolExecutor f24178b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Object f24179c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final k f24180d;

    static {
        ThreadPoolExecutor threadPoolExecutor = new ThreadPoolExecutor(0, 1, 10000, TimeUnit.MILLISECONDS, new LinkedBlockingDeque(), new j());
        threadPoolExecutor.allowCoreThreadTimeOut(true);
        f24178b = threadPoolExecutor;
        f24179c = new Object();
        f24180d = new k();
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0036 A[EDGE_INSN: B:22:0x0036->B:27:0x003f BREAK  A[LOOP:0: B:18:0x002c->B:24:0x003a]] */
    public static f a(String str, Context context, c cVar, int i6) {
        int i10;
        androidx.collection.e eVar = f24177a;
        Typeface typeface = (Typeface) eVar.b(str);
        if (typeface != null) {
            return new f(typeface);
        }
        try {
            o oVarA = gi.k.A(context, cVar);
            int i11 = oVarA.f10081e;
            int i12 = 1;
            if (i11 == 0) {
                h[] hVarArr = (h[]) oVarA.f10082h;
                if (hVarArr == null || hVarArr.length == 0) {
                    i10 = i12;
                    break;
                }
                int length = hVarArr.length;
                int i13 = 0;
                while (true) {
                    if (i13 >= length) {
                        i12 = 0;
                        i10 = i12;
                        break;
                    }
                    int i14 = hVarArr[i13].f24185e;
                    if (i14 != 0) {
                        if (i14 >= 0) {
                            i10 = i14;
                            break;
                        }
                        i10 = -3;
                        break;
                    }
                    i13++;
                }
            } else {
                if (i11 != 1) {
                    i10 = -3;
                    break;
                }
                i10 = -2;
            }
            if (i10 != 0) {
                return new f(i10);
            }
            Typeface typefaceE = r0.g.f21088a.E(context, (h[]) oVarA.f10082h, i6);
            if (typefaceE == null) {
                return new f(-3);
            }
            eVar.c(str, typefaceE);
            return new f(typefaceE);
        } catch (PackageManager.NameNotFoundException unused) {
            return new f(-1);
        }
    }
}
