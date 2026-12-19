package oc;

import android.animation.ValueAnimator;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.util.Log;
import androidx.cardview.widget.CardView;
import com.android.systemui.flags.FlagManager;
import com.android.systemui.shared.system.PeopleProviderUtils;
import com.google.api.client.http.HttpMethods;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DropTarget;
import com.honeyspace.ui.common.entity.HoneyPot;
import f.u0;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.locks.ReentrantLock;
import kotlin.coroutines.CoroutineContext;
import lf.i0;

/* JADX INFO: loaded from: classes2.dex */
public class a implements pf.n, CoroutineContext.Key, yl.c, fm.q, d4.b, o9.g, oe.c, w0.g, x3.d {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static a f18859h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static ExecutorService f18860i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static a f18861j;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ a f18858e = new a();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final a f18862k = new a();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final a f18863l = new a();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final /* synthetic */ a f18864m = new a();

    public /* synthetic */ a() {
    }

    public static Bitmap A(byte[] bArr) {
        if (bArr == null) {
            return null;
        }
        return BitmapFactory.decodeByteArray(bArr, 0, bArr.length);
    }

    public static byte[] B(Bitmap bitmap) {
        if (bitmap == null) {
            return null;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        bitmap.compress(Bitmap.CompressFormat.PNG, 100, byteArrayOutputStream);
        return byteArrayOutputStream.toByteArray();
    }

    public static void C(Context context, String str, String str2) {
        E(context, str, str2, new vk.a());
    }

    public static void D(Context context, String str, String str2) {
        E(context, str, str2, new vk.b());
    }

    public static void E(Context context, String str, String str2, g.b bVar) {
        Log.i(str, str2);
        ContentResolver contentResolver = context.getContentResolver();
        Bundle bundle = new Bundle();
        bundle.putString(FlagManager.EXTRA_NAME, str + " " + str2);
        try {
            contentResolver.call(bVar.f(), bVar.k(), (String) null, bundle);
        } catch (IllegalArgumentException e3) {
            Log.e("Edge.CocktailProviderManager", "CocktailProviderManager : " + e3.getMessage());
        }
    }

    public static y3.s k(float f10) {
        y3.s sVar = y3.s.f25953c;
        return (f10 > sVar.f25957b ? 1 : (f10 == sVar.f25957b ? 0 : -1)) == 0 ? sVar : x(f10);
    }

    public static void m(int i6, int i10, int i11) {
        if (i6 < 0 || i10 > i11) {
            StringBuilder sbS = android.support.v4.media.e.s("startIndex: ", i6, ", endIndex: ", i10, ", size: ");
            sbS.append(i11);
            throw new IndexOutOfBoundsException(sbS.toString());
        }
        if (i6 > i10) {
            throw new IllegalArgumentException(android.support.v4.media.e.m("startIndex: ", i6, " > endIndex: ", i10));
        }
    }

    public static void n(int i6, int i10, int i11) {
        if (i6 < 0 || i10 > i11) {
            StringBuilder sbS = android.support.v4.media.e.s("fromIndex: ", i6, ", toIndex: ", i10, ", size: ");
            sbS.append(i11);
            throw new IndexOutOfBoundsException(sbS.toString());
        }
        if (i6 > i10) {
            throw new IllegalArgumentException(android.support.v4.media.e.m("fromIndex: ", i6, " > toIndex: ", i10));
        }
    }

    public static j4.a p(String str) throws IOException {
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
        httpURLConnection.setRequestMethod(HttpMethods.GET);
        httpURLConnection.connect();
        return new j4.a(httpURLConnection);
    }

    public static ContentValues q(Context context, String str, String str2) {
        gi.k.m(str2, "title");
        gi.k.m(context, "context");
        ContentValues contentValues = new ContentValues();
        contentValues.put("db_name", str);
        contentValues.put("title", str2);
        contentValues.put("unique_key", str2);
        contentValues.put(PeopleProviderUtils.EXTRAS_KEY_PACKAGE_NAME, context.getPackageName());
        return contentValues;
    }

    public static a r() {
        if (f18859h == null) {
            f18859h = new a(3);
        }
        return f18859h;
    }

    public static y3.a s(Context context) {
        gi.k.m(context, "context");
        y3.f.f25925a.getClass();
        t.f fVar = t.f.f22680n;
        y3.m mVar = y3.m.f25934e;
        if (y3.m.f25934e == null) {
            ReentrantLock reentrantLock = y3.m.f25935f;
            reentrantLock.lock();
            try {
                if (y3.m.f25934e == null) {
                    Context applicationContext = context.getApplicationContext();
                    gi.k.l(applicationContext, "applicationContext");
                    y3.m.f25934e = new y3.m(applicationContext, u(applicationContext));
                }
                reentrantLock.unlock();
            } catch (Throwable th2) {
                reentrantLock.unlock();
                throw th2;
            }
        }
        y3.m mVar2 = y3.m.f25934e;
        gi.k.j(mVar2);
        return new y3.a((y3.f) fVar.invoke(mVar2));
    }

    public static a t() {
        if (f18861j == null) {
            f18861j = new a(15);
        }
        return f18861j;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0051  */
    /* JADX WARN: Code duplicated, block: B:21:0x0054  */
    public static y3.i u(Context context) {
        y3.i iVar;
        boolean z2;
        ClassLoader classLoader;
        try {
            Integer numValueOf = Integer.valueOf(x3.b.a());
            if (numValueOf != null) {
                z2 = true;
                if (numValueOf.intValue() >= 1) {
                }
                if (z2 || !hi.a.d0() || (classLoader = y3.f.class.getClassLoader()) == null) {
                    iVar = null;
                } else {
                    iVar = new y3.i(hi.a.j(), new y3.e(new j4.c(classLoader)), new u0(classLoader), context);
                }
                if (iVar == null) {
                    Log.d("EmbeddingBackend", "No supported embedding extension found");
                }
                return iVar;
            }
            z2 = false;
            if (z2) {
                iVar = null;
            } else {
                iVar = null;
            }
        } catch (Throwable th2) {
            Log.d("EmbeddingBackend", "Failed to load embedding extension: " + th2);
        }
        if (iVar == null) {
            Log.d("EmbeddingBackend", "No supported embedding extension found");
        }
        return iVar;
    }

    public static boolean v() {
        return e9.c.f9253d;
    }

    public static boolean w(Context context) {
        gi.k.m(context, "context");
        if (f9.o.a()) {
            return context.getSharedPreferences("pref_search_locations", 0).getBoolean("WEB_SEARCH", false);
        }
        return true;
    }

    public static y3.s x(float f10) {
        Float fValueOf = Float.valueOf(f10);
        int i6 = y3.t.f25958c;
        a aVar = f18863l;
        gi.k.m(fValueOf, "<this>");
        x3.e eVar = new x3.e(fValueOf, 1, aVar);
        y3.r rVar = new y3.r(f10);
        Object obj = eVar.f25142x;
        zn.a cVar = eVar;
        if (!((Boolean) rVar.invoke(obj)).booleanValue()) {
            cVar = new x3.c(obj, eVar.f25143y, eVar.A, eVar.f25144z);
        }
        Object objJ = cVar.j();
        gi.k.j(objJ);
        float fFloatValue = ((Number) objJ).floatValue();
        return new y3.s("ratio:" + fFloatValue, fFloatValue);
    }

    public static void z(el.b bVar, float f10, float f11) {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(f10, f11);
        valueAnimatorOfFloat.addUpdateListener(new al.c(bVar, 0));
        valueAnimatorOfFloat.addListener(new al.d(valueAnimatorOfFloat, bVar, f11));
        valueAnimatorOfFloat.setDuration(330L);
        valueAnimatorOfFloat.setInterpolator(hk.u.f13913a);
        valueAnimatorOfFloat.start();
    }

    public void F(android.support.v4.media.n nVar) {
        float f10;
        if (!((CardView) nVar.f588i).getUseCompatPadding()) {
            nVar.t(0, 0, 0, 0);
            return;
        }
        p.a aVar = (p.a) ((Drawable) nVar.f587h);
        float f11 = aVar.f19566e;
        float f12 = aVar.f19562a;
        if (((CardView) nVar.f588i).getPreventCornerOverlap()) {
            f10 = (float) (((1.0d - p.b.f19573a) * ((double) f12)) + ((double) f11));
        } else {
            int i6 = p.b.f19574b;
            f10 = f11;
        }
        int iCeil = (int) Math.ceil(f10);
        int iCeil2 = (int) Math.ceil(p.b.a(f11, f12, ((CardView) nVar.f588i).getPreventCornerOverlap()));
        nVar.t(iCeil, iCeil2, iCeil, iCeil2);
    }

    public yf.a G(Context context) {
        gi.k.m(context, "context");
        yf.a aVar = yf.a.f26113e;
        if (aVar == null) {
            synchronized (this) {
                aVar = yf.a.f26113e;
                if (aVar == null) {
                    aVar = new yf.a(context);
                    yf.a.f26113e = aVar;
                    Log.i("DeepSkyLibrary", "Version = 1.9.0");
                }
            }
        }
        return aVar;
    }

    @Override // o9.g
    public HoneyPot a() {
        return null;
    }

    @Override // pf.n
    public void b(DropTarget.Workspace workspace, DragInfo dragInfo) {
        gi.k.m(workspace, "dropTarget");
    }

    @Override // pf.n
    public void c(i0 i0Var, AppItem appItem) {
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0021  */
    @Override // w0.g
    public int d(CharSequence charSequence, int i6) {
        int i10 = 0;
        int i11 = i6 + 0;
        i10 = 2;
        for (int i12 = 0; i12 < i11 && i10 == 2; i12++) {
            byte directionality = Character.getDirectionality(charSequence.charAt(i12));
            w0.i iVar = w0.j.f24617a;
            if (directionality == 0) {
                i10 = 1;
                continue;
            } else if (directionality != 1 && directionality != 2) {
                switch (directionality) {
                    case 14:
                    case 15:
                        i10 = 1;
                        continue;
                    case 16:
                    case 17:
                        break;
                    default:
                        i10 = 2;
                        continue;
                }
            }
        }
        return i10;
    }

    @Override // d4.b
    public boolean e(float f10) {
        throw new IllegalStateException("not implemented");
    }

    @Override // d4.b
    public n4.a f() {
        throw new IllegalStateException("not implemented");
    }

    @Override // d4.b
    public boolean g(float f10) {
        return false;
    }

    @Override // d4.b
    public float getEndProgress() {
        return 1.0f;
    }

    @Override // oe.c
    public boolean h() {
        return true;
    }

    @Override // pf.n
    public void i(ArrayList arrayList) {
    }

    @Override // d4.b
    public boolean isEmpty() {
        return true;
    }

    @Override // d4.b
    public float j() {
        return 0.0f;
    }

    @Override // pf.n
    public void l(i0 i0Var, um.a aVar) {
    }

    public void o(yl.b bVar) {
        f18860i.submit(new android.support.v4.media.j(12, this, bVar));
    }

    public void y(android.support.v4.media.n nVar, float f10) {
        p.a aVar = (p.a) ((Drawable) nVar.f587h);
        boolean useCompatPadding = ((CardView) nVar.f588i).getUseCompatPadding();
        boolean preventCornerOverlap = ((CardView) nVar.f588i).getPreventCornerOverlap();
        if (f10 != aVar.f19566e || aVar.f19567f != useCompatPadding || aVar.f19568g != preventCornerOverlap) {
            aVar.f19566e = f10;
            aVar.f19567f = useCompatPadding;
            aVar.f19568g = preventCornerOverlap;
            aVar.c(null);
            aVar.invalidateSelf();
        }
        F(nVar);
    }

    public /* synthetic */ a(Object obj) {
    }

    public /* synthetic */ a(int i6) {
        if (i6 != 15) {
            Log.i("Edge.CocktailProviderManager", "CocktailProviderManager");
        } else {
            f18860i = Executors.newSingleThreadExecutor(new yl.d(this));
        }
    }

    public a(int[] iArr, ValueAnimator valueAnimator) {
    }
}
