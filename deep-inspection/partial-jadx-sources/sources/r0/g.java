package r0;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.graphics.fonts.Font;
import android.graphics.fonts.FontFamily;
import android.os.Handler;
import android.os.Looper;
import android.support.v4.media.n;
import com.samsung.android.gtscell.GtsCellProvider;
import f.u0;
import gi.k;
import java.io.IOException;
import java.util.ArrayList;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* JADX INFO: loaded from: classes.dex */
public abstract class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final h f21088a = new h();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final androidx.collection.e f21089b = new androidx.collection.e(16);

    /* JADX WARN: Code duplicated, block: B:14:0x002d  */
    public static Typeface a(Context context, q0.e eVar, Resources resources, int i6, String str, int i10, int i11, k kVar, boolean z2) {
        Typeface typefaceCreate;
        Typeface typeface;
        int i12 = 0;
        Typeface typefaceBuild = null;
        int i13 = 1;
        int i14 = -3;
        if (eVar instanceof q0.h) {
            q0.h hVar = (q0.h) eVar;
            String str2 = hVar.f20471d;
            if (str2 == null || str2.isEmpty()) {
                typefaceCreate = null;
            } else {
                typefaceCreate = Typeface.create(str2, 0);
                Typeface typefaceCreate2 = Typeface.create(Typeface.DEFAULT, 0);
                if (typefaceCreate == null || typefaceCreate.equals(typefaceCreate2)) {
                    typefaceCreate = null;
                }
            }
            if (typefaceCreate != null) {
                if (kVar != null) {
                    kVar.h(typefaceCreate);
                }
                return typefaceCreate;
            }
            boolean z3 = !z2 ? kVar != null : hVar.f20470c != 0;
            int i15 = z2 ? hVar.f20469b : -1;
            Handler handler = new Handler(Looper.getMainLooper());
            u0 u0Var = new u0(kVar);
            v0.c cVar = hVar.f20468a;
            n nVar = new n(5, u0Var, handler);
            if (z3) {
                androidx.collection.e eVar2 = v0.g.f24177a;
                String str3 = ((String) cVar.f24166f) + "-" + i11;
                typeface = (Typeface) v0.g.f24177a.b(str3);
                if (typeface != null) {
                    ((Handler) nVar.f588i).post(new android.support.v4.media.i(nVar, (u0) nVar.f587h, 1, typeface));
                    typefaceBuild = typeface;
                } else if (i15 == -1) {
                    v0.f fVarA = v0.g.a(str3, context, cVar, i11);
                    nVar.q(fVarA);
                    typefaceBuild = fVarA.f24175a;
                } else {
                    try {
                        try {
                            v0.f fVar = (v0.f) v0.g.f24178b.submit(new v0.d(str3, context, cVar, i11, 0)).get(i15, TimeUnit.MILLISECONDS);
                            nVar.q(fVar);
                            typefaceBuild = fVar.f24175a;
                        } catch (InterruptedException e3) {
                            throw e3;
                        } catch (ExecutionException e10) {
                            throw new RuntimeException(e10);
                        } catch (TimeoutException unused) {
                            throw new InterruptedException(GtsCellProvider.EXTRA_TIMEOUT);
                        }
                    } catch (InterruptedException unused2) {
                        ((Handler) nVar.f588i).post(new a.b(nVar, (u0) nVar.f587h, i14, 4));
                    }
                }
            } else {
                androidx.collection.e eVar3 = v0.g.f24177a;
                String str4 = ((String) cVar.f24166f) + "-" + i11;
                typeface = (Typeface) v0.g.f24177a.b(str4);
                if (typeface != null) {
                    ((Handler) nVar.f588i).post(new android.support.v4.media.i(nVar, (u0) nVar.f587h, 1, typeface));
                    typefaceBuild = typeface;
                } else {
                    v0.e eVar4 = new v0.e(i12, nVar);
                    synchronized (v0.g.f24179c) {
                        androidx.collection.k kVar2 = v0.g.f24180d;
                        ArrayList arrayList = (ArrayList) kVar2.get(str4);
                        if (arrayList != null) {
                            arrayList.add(eVar4);
                        } else {
                            ArrayList arrayList2 = new ArrayList();
                            arrayList2.add(eVar4);
                            kVar2.put(str4, arrayList2);
                            v0.g.f24178b.execute(new android.support.v4.media.i(Looper.myLooper() == null ? new Handler(Looper.getMainLooper()) : new Handler(), new v0.d(str4, context, cVar, i11, 1), 3, new v0.e(i13, str4)));
                        }
                    }
                }
            }
        } else {
            q0.f fVar2 = (q0.f) eVar;
            f21088a.getClass();
            try {
                FontFamily.Builder builder = null;
                for (q0.g gVar : fVar2.f20462a) {
                    try {
                        try {
                            try {
                                Font fontBuild = new Font.Builder(resources, gVar.f20467e).setWeight(gVar.f20463a).setSlant(gVar.f20464b ? 1 : 0).setTtcIndex(gVar.f20466d).setFontVariationSettings(gVar.f20465c).build();
                                if (builder == null) {
                                    builder = new FontFamily.Builder(fontBuild);
                                } else {
                                    builder.addFont(fontBuild);
                                }
                            } catch (IOException unused3) {
                            }
                        } catch (Exception unused4) {
                        }
                    } catch (IOException unused5) {
                    }
                }
                if (builder != null) {
                    FontFamily fontFamilyBuild = builder.build();
                    typefaceBuild = new Typeface.CustomFallbackBuilder(fontFamilyBuild).setStyle(h.G(fontFamilyBuild, i11).getStyle()).build();
                }
            } catch (Exception unused6) {
            }
            if (kVar != null) {
                if (typefaceBuild != null) {
                    kVar.h(typefaceBuild);
                } else {
                    kVar.g(-3);
                }
            }
        }
        if (typefaceBuild != null) {
            f21089b.c(b(resources, i6, str, i10, i11), typefaceBuild);
        }
        return typefaceBuild;
    }

    public static String b(Resources resources, int i6, String str, int i10, int i11) {
        return resources.getResourcePackageName(i6) + '-' + str + '-' + i10 + '-' + i6 + '-' + i11;
    }
}
