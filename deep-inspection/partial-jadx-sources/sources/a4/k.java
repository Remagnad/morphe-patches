package a4;

import android.content.Context;
import android.util.Pair;
import com.android.systemui.plugins.omni.MainThreadInitializedObject;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.util.concurrent.Callable;
import java.util.zip.ZipInputStream;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class k implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f99a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Context f100b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f101c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f102d;

    public /* synthetic */ k(Context context, Object obj, Object obj2, int i6) {
        this.f99a = i6;
        this.f100b = context;
        this.f101c = obj;
        this.f102d = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:59:0x00da  */
    @Override // java.util.concurrent.Callable
    public final Object call() {
        j jVar;
        b0 b0Var;
        Object obj;
        Pair pair;
        j4.c cVar;
        switch (this.f99a) {
            case 0:
                Context context = this.f100b;
                String str = (String) this.f101c;
                String str2 = (String) this.f102d;
                j4.d dVar = k9.a.f16192h;
                int i6 = 2;
                int i10 = 0;
                if (dVar == null) {
                    synchronized (j4.d.class) {
                        dVar = k9.a.f16192h;
                        if (dVar == null) {
                            Context applicationContext = context.getApplicationContext();
                            j4.c cVar2 = k9.a.f16193i;
                            if (cVar2 == null) {
                                synchronized (j4.c.class) {
                                    cVar = k9.a.f16193i;
                                    if (cVar == null) {
                                        cVar = new j4.c(i10, new t5.e(applicationContext, i6));
                                        k9.a.f16193i = cVar;
                                    }
                                    break;
                                }
                                cVar2 = cVar;
                            }
                            dVar = new j4.d(cVar2, new oc.a());
                            k9.a.f16192h = dVar;
                        }
                    }
                }
                j4.b bVar = j4.b.ZIP;
                AutoCloseable autoCloseable = null;
                if (str2 == null) {
                    jVar = null;
                } else {
                    j4.c cVar3 = dVar.f14779a;
                    cVar3.getClass();
                    try {
                        File fileI = cVar3.i();
                        j4.b bVar2 = j4.b.JSON;
                        File file = new File(fileI, j4.c.g(str, bVar2, false));
                        if (!file.exists()) {
                            file = new File(cVar3.i(), j4.c.g(str, bVar, false));
                            if (!file.exists()) {
                                file = null;
                            }
                        }
                        if (file == null) {
                            pair = null;
                        } else {
                            FileInputStream fileInputStream = new FileInputStream(file);
                            if (file.getAbsolutePath().endsWith(".zip")) {
                                bVar2 = bVar;
                            }
                            file.getAbsolutePath();
                            m4.b.a();
                            pair = new Pair(bVar2, fileInputStream);
                        }
                    } catch (FileNotFoundException unused) {
                    }
                    if (pair == null) {
                        jVar = null;
                    } else {
                        j4.b bVar3 = (j4.b) pair.first;
                        InputStream inputStream = (InputStream) pair.second;
                        Object obj2 = (bVar3 == bVar ? o.f(new ZipInputStream(inputStream), str) : o.c(inputStream, str)).f47a;
                        if (obj2 != null) {
                            jVar = (j) obj2;
                        } else {
                            jVar = null;
                        }
                    }
                }
                if (jVar == null) {
                    m4.b.a();
                    m4.b.a();
                    try {
                        try {
                            dVar.f14780b.getClass();
                            j4.a aVarP = oc.a.p(str);
                            HttpURLConnection httpURLConnection = aVarP.f14772e;
                            try {
                                if (httpURLConnection.getResponseCode() / 100 == 2) {
                                    i10 = 1;
                                }
                            } catch (IOException unused2) {
                            }
                            if (i10 != 0) {
                                b0Var = dVar.a(str, httpURLConnection.getInputStream(), httpURLConnection.getContentType(), str2);
                                m4.b.a();
                            } else {
                                b0Var = new b0(new IllegalArgumentException(aVarP.N()));
                            }
                            try {
                                aVarP.close();
                            } catch (IOException e3) {
                                m4.b.c("LottieFetchResult close failed ", e3);
                            }
                        } catch (Throwable th2) {
                            if (0 != 0) {
                                try {
                                    autoCloseable.close();
                                } catch (IOException e10) {
                                    m4.b.c("LottieFetchResult close failed ", e10);
                                }
                                break;
                            }
                            throw th2;
                        }
                    } catch (Exception e11) {
                        b0 b0Var2 = new b0(e11);
                        if (0 != 0) {
                            try {
                                autoCloseable.close();
                            } catch (IOException e12) {
                                m4.b.c("LottieFetchResult close failed ", e12);
                            }
                        }
                        b0Var = b0Var2;
                    }
                    break;
                } else {
                    b0Var = new b0(jVar);
                }
                if (str2 != null && (obj = b0Var.f47a) != null) {
                    f4.g.f10329b.f10330a.c(str2, (j) obj);
                }
                return b0Var;
            case 1:
                return o.b(this.f100b, (String) this.f101c, (String) this.f102d);
            default:
                return ((MainThreadInitializedObject.SandboxContext) this.f100b).lambda$getObject$0((MainThreadInitializedObject) this.f101c, (MainThreadInitializedObject.ObjectProvider) this.f102d);
        }
    }
}
