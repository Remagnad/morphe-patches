package a4;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.Callable;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.logging.Logger;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

/* JADX INFO: loaded from: classes.dex */
public abstract class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f111a = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final byte[] f112b = {80, 75, 3, 4};

    public static d0 a(final String str, Callable callable) {
        Throwable th2;
        Object obj;
        final j jVar = str == null ? null : (j) f4.g.f10329b.f10330a.b(str);
        final int i6 = 0;
        if (jVar != null) {
            return new d0(new Callable() { // from class: a4.l
                @Override // java.util.concurrent.Callable
                public final Object call() {
                    return new b0(jVar);
                }
            }, false);
        }
        HashMap map = f111a;
        if (str != null && map.containsKey(str)) {
            return (d0) map.get(str);
        }
        d0 d0Var = new d0(callable, false);
        if (str != null) {
            final AtomicBoolean atomicBoolean = new AtomicBoolean(false);
            z zVar = new z() { // from class: a4.m
                @Override // a4.z
                public final void onResult(Object obj2) {
                    int i10 = i6;
                    AtomicBoolean atomicBoolean2 = atomicBoolean;
                    String str2 = str;
                    switch (i10) {
                        case 0:
                            o.f111a.remove(str2);
                            atomicBoolean2.set(true);
                            break;
                        default:
                            o.f111a.remove(str2);
                            atomicBoolean2.set(true);
                            break;
                    }
                }
            };
            synchronized (d0Var) {
                b0 b0Var = d0Var.f57d;
                if (b0Var != null && (obj = b0Var.f47a) != null) {
                    zVar.onResult(obj);
                }
                d0Var.f54a.add(zVar);
            }
            final int i10 = 1;
            z zVar2 = new z() { // from class: a4.m
                @Override // a4.z
                public final void onResult(Object obj2) {
                    int i11 = i10;
                    AtomicBoolean atomicBoolean2 = atomicBoolean;
                    String str2 = str;
                    switch (i11) {
                        case 0:
                            o.f111a.remove(str2);
                            atomicBoolean2.set(true);
                            break;
                        default:
                            o.f111a.remove(str2);
                            atomicBoolean2.set(true);
                            break;
                    }
                }
            };
            synchronized (d0Var) {
                b0 b0Var2 = d0Var.f57d;
                if (b0Var2 != null && (th2 = b0Var2.f48b) != null) {
                    zVar2.onResult(th2);
                }
                d0Var.f55b.add(zVar2);
            }
            if (!atomicBoolean.get()) {
                map.put(str, d0Var);
            }
        }
        return d0Var;
    }

    public static b0 b(Context context, String str, String str2) {
        try {
            if (!str.endsWith(".zip") && !str.endsWith(".lottie")) {
                return c(context.getAssets().open(str), str2);
            }
            return f(new ZipInputStream(context.getAssets().open(str)), str2);
        } catch (IOException e3) {
            return new b0(e3);
        }
    }

    public static b0 c(InputStream inputStream, String str) {
        try {
            Logger logger = xn.m.f25786a;
            xn.x xVar = new xn.x();
            if (inputStream == null) {
                throw new IllegalArgumentException("in == null");
            }
            xn.q qVar = new xn.q(new xn.b(inputStream, xVar));
            String[] strArr = l4.b.f16711k;
            b0 b0VarD = d(new l4.c(qVar), str, true);
            m4.g.b(inputStream);
            return b0VarD;
        } catch (Throwable th2) {
            m4.g.b(inputStream);
            throw th2;
        }
    }

    public static b0 d(l4.c cVar, String str, boolean z2) {
        try {
            j jVarA = k4.s.a(cVar);
            if (str != null) {
                f4.g.f10329b.f10330a.c(str, jVarA);
            }
            return new b0(jVarA);
        } catch (Exception e3) {
            return new b0(e3);
        } finally {
            if (z2) {
                m4.g.b(cVar);
            }
        }
    }

    public static b0 e(Context context, int i6, String str) {
        Boolean bool;
        try {
            InputStream inputStreamOpenRawResource = context.getResources().openRawResource(i6);
            Logger logger = xn.m.f25786a;
            xn.x xVar = new xn.x();
            if (inputStreamOpenRawResource == null) {
                throw new IllegalArgumentException("in == null");
            }
            xn.q qVar = new xn.q(new xn.b(inputStreamOpenRawResource, xVar));
            try {
                xn.q qVarU = qVar.U();
                byte[] bArr = f112b;
                int length = bArr.length;
                int i10 = 0;
                while (true) {
                    if (i10 >= length) {
                        qVarU.close();
                        bool = Boolean.TRUE;
                        break;
                    }
                    if (qVarU.G() != bArr[i10]) {
                        bool = Boolean.FALSE;
                        break;
                    }
                    i10++;
                }
            } catch (Exception unused) {
                m4.b.f17415a.getClass();
                bool = Boolean.FALSE;
            } catch (NoSuchMethodError unused2) {
                bool = Boolean.FALSE;
            }
            return bool.booleanValue() ? f(new ZipInputStream(qVar.X()), str) : c(qVar.X(), str);
        } catch (Resources.NotFoundException e3) {
            return new b0(e3);
        }
    }

    public static b0 f(ZipInputStream zipInputStream, String str) {
        try {
            return g(zipInputStream, str);
        } finally {
            m4.g.b(zipInputStream);
        }
    }

    public static b0 g(ZipInputStream zipInputStream, String str) {
        y yVar;
        HashMap map = new HashMap();
        try {
            ZipEntry nextEntry = zipInputStream.getNextEntry();
            j jVar = null;
            while (nextEntry != null) {
                String name = nextEntry.getName();
                if (name.contains("__MACOSX")) {
                    zipInputStream.closeEntry();
                } else if (nextEntry.getName().equalsIgnoreCase("manifest.json")) {
                    zipInputStream.closeEntry();
                } else if (nextEntry.getName().contains(".json")) {
                    Logger logger = xn.m.f25786a;
                    xn.q qVar = new xn.q(new xn.b(zipInputStream, new xn.x()));
                    String[] strArr = l4.b.f16711k;
                    jVar = (j) d(new l4.c(qVar), null, false).f47a;
                } else if (name.contains(".png") || name.contains(".webp") || name.contains(".jpg") || name.contains(".jpeg")) {
                    String[] strArrSplit = name.split("/");
                    map.put(strArrSplit[strArrSplit.length - 1], BitmapFactory.decodeStream(zipInputStream));
                } else {
                    zipInputStream.closeEntry();
                }
                nextEntry = zipInputStream.getNextEntry();
            }
            if (jVar == null) {
                return new b0(new IllegalArgumentException("Unable to parse composition"));
            }
            for (Map.Entry entry : map.entrySet()) {
                String str2 = (String) entry.getKey();
                Iterator it = jVar.f87d.values().iterator();
                do {
                    if (!it.hasNext()) {
                        yVar = null;
                        break;
                    }
                    yVar = (y) it.next();
                } while (!yVar.f154c.equals(str2));
                if (yVar != null) {
                    Bitmap bitmap = (Bitmap) entry.getValue();
                    m4.f fVar = m4.g.f17430a;
                    int width = bitmap.getWidth();
                    int i6 = yVar.f152a;
                    int i10 = yVar.f153b;
                    if (width != i6 || bitmap.getHeight() != i10) {
                        Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmap, i6, i10, true);
                        bitmap.recycle();
                        bitmap = bitmapCreateScaledBitmap;
                    }
                    yVar.f155d = bitmap;
                }
            }
            for (Map.Entry entry2 : jVar.f87d.entrySet()) {
                if (((y) entry2.getValue()).f155d == null) {
                    return new b0(new IllegalStateException("There is no image for " + ((y) entry2.getValue()).f154c));
                }
            }
            if (str != null) {
                f4.g.f10329b.f10330a.c(str, jVar);
            }
            return new b0(jVar);
        } catch (IOException e3) {
            return new b0(e3);
        }
    }

    public static String h(Context context, int i6) {
        StringBuilder sb2 = new StringBuilder("rawRes");
        sb2.append((context.getResources().getConfiguration().uiMode & 48) == 32 ? "_night_" : "_day_");
        sb2.append(i6);
        return sb2.toString();
    }
}
