package j4;

import android.content.Context;
import android.graphics.Typeface;
import android.view.GestureDetector;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.ActionMenuView;
import androidx.appcompat.widget.Toolbar;
import androidx.appcompat.widget.q;
import androidx.appcompat.widget.q4;
import androidx.appcompat.widget.w0;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.datastore.preferences.protobuf.b0;
import androidx.datastore.preferences.protobuf.d1;
import androidx.datastore.preferences.protobuf.h;
import androidx.datastore.preferences.protobuf.o;
import androidx.profileinstaller.ProfileInstallReceiver;
import androidx.recyclerview.widget.m0;
import androidx.viewpager2.widget.ViewPager2;
import com.google.android.material.appbar.CollapsingToolbarLayout;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import f.v0;
import j6.g;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.WeakHashMap;
import java.util.concurrent.ConcurrentHashMap;
import k.j;
import t5.e;
import w3.l;
import y0.f;
import y0.k0;
import y0.w1;
import y0.x;
import y0.y0;
import y0.y1;
import z0.u;

/* JADX INFO: loaded from: classes.dex */
public class c implements j, w0, q, x, f, t2.d, u, t6.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14777e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f14778h;

    public /* synthetic */ c(int i6, Object obj) {
        this.f14777e = i6;
        this.f14778h = obj;
    }

    public static String g(String str, b bVar, boolean z2) {
        StringBuilder sb2 = new StringBuilder("lottie_cache_");
        sb2.append(str.replaceAll("\\W+", ""));
        String str2 = bVar.f14776e;
        if (z2) {
            str2 = ".temp" + str2;
        }
        sb2.append(str2);
        return sb2.toString();
    }

    public final void A(int i6, long j10) {
        ((o) this.f14778h).X(i6, (j10 >> 63) ^ (j10 << 1));
    }

    public final File B(String str, InputStream inputStream, b bVar) throws IOException {
        File file = new File(i(), g(str, bVar, true));
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                byte[] bArr = new byte[1024];
                while (true) {
                    int i6 = inputStream.read(bArr);
                    if (i6 == -1) {
                        fileOutputStream.flush();
                        fileOutputStream.close();
                        inputStream.close();
                        return file;
                    }
                    fileOutputStream.write(bArr, 0, i6);
                }
            } catch (Throwable th2) {
                fileOutputStream.close();
                throw th2;
            }
        } catch (Throwable th3) {
            inputStream.close();
            throw th3;
        }
    }

    public final void C(int i6, int i10) {
        ((o) this.f14778h).V(i6, i10);
    }

    public final void D(int i6, long j10) {
        ((o) this.f14778h).X(i6, j10);
    }

    @Override // z0.u
    public final boolean a(View view) {
        l lVar = (l) this.f14778h;
        int currentItem = ((ViewPager2) view).getCurrentItem() - 1;
        ViewPager2 viewPager2 = lVar.f24657l;
        if (viewPager2.f3614x) {
            viewPager2.c(currentItem, true);
        }
        return true;
    }

    @Override // t2.d
    public final void b(int i6, Object obj) {
        uh.a.f24096o.b(i6, obj);
        ((ProfileInstallReceiver) this.f14778h).setResultCode(i6);
    }

    @Override // t6.a
    public final void c(Typeface typeface) {
        r6.d dVar = (r6.d) this.f14778h;
        if (dVar.m(typeface)) {
            dVar.i(false);
        }
    }

    public void d(int i6) {
    }

    public void e(int i6) {
    }

    @Override // y0.x
    public final y1 f(View view, y1 y1Var) {
        w1 w1Var = y1Var.f25905a;
        switch (this.f14777e) {
            case 6:
                CoordinatorLayout coordinatorLayout = (CoordinatorLayout) this.f14778h;
                if (!x0.c.a(coordinatorLayout.f1660v, y1Var)) {
                    coordinatorLayout.f1660v = y1Var;
                    boolean z2 = y1Var.d() > 0;
                    coordinatorLayout.w = z2;
                    coordinatorLayout.setWillNotDraw(!z2 && coordinatorLayout.getBackground() == null);
                    if (!w1Var.j()) {
                        int childCount = coordinatorLayout.getChildCount();
                        for (int i6 = 0; i6 < childCount; i6++) {
                            View childAt = coordinatorLayout.getChildAt(i6);
                            WeakHashMap weakHashMap = y0.f25901a;
                            if (!k0.b(childAt) || ((k0.f) childAt.getLayoutParams()).f15998a == null || !w1Var.j()) {
                            }
                        }
                    }
                    coordinatorLayout.requestLayout();
                }
                return y1Var;
            case 25:
                CollapsingToolbarLayout collapsingToolbarLayout = (CollapsingToolbarLayout) this.f14778h;
                collapsingToolbarLayout.getClass();
                WeakHashMap weakHashMap2 = y0.f25901a;
                if (!k0.b(collapsingToolbarLayout)) {
                    y1Var = null;
                }
                if (!x0.c.a(collapsingToolbarLayout.E, y1Var)) {
                    collapsingToolbarLayout.E = y1Var;
                    collapsingToolbarLayout.requestLayout();
                }
                return w1Var.c();
            default:
                g gVar = (g) this.f14778h;
                j6.f fVar = gVar.f14881r;
                if (fVar != null) {
                    gVar.f14874k.U.remove(fVar);
                }
                g gVar2 = (g) this.f14778h;
                gVar2.f14881r = new j6.f(gVar2.f14877n, y1Var);
                g gVar3 = (g) this.f14778h;
                gVar3.f14881r.e(gVar3.getWindow());
                g gVar4 = (g) this.f14778h;
                BottomSheetBehavior bottomSheetBehavior = gVar4.f14874k;
                j6.f fVar2 = gVar4.f14881r;
                ArrayList arrayList = bottomSheetBehavior.U;
                if (!arrayList.contains(fVar2)) {
                    arrayList.add(fVar2);
                }
                return y1Var;
        }
    }

    @Override // k.j
    public final boolean h(k.l lVar, MenuItem menuItem) {
        boolean zOnMenuItemSelected;
        Object obj = this.f14778h;
        if (((ActionMenuView) obj).G == null) {
            return false;
        }
        c cVar = (c) ((ActionMenuView) obj).G;
        if (((Toolbar) cVar.f14778h).M.a(menuItem)) {
            zOnMenuItemSelected = true;
        } else {
            q4 q4Var = ((Toolbar) cVar.f14778h).O;
            zOnMenuItemSelected = q4Var != null ? ((v0) q4Var).f10109a.f10124b.onMenuItemSelected(0, menuItem) : false;
        }
        return zOnMenuItemSelected;
    }

    public final File i() {
        e eVar = (e) this.f14778h;
        eVar.getClass();
        File file = new File(eVar.f22762e.getCacheDir(), "lottie_network_cache");
        if (file.isFile()) {
            file.delete();
        }
        if (!file.exists()) {
            file.mkdirs();
        }
        return file;
    }

    public final long j() {
        return ((long) ((ByteBuffer) this.f14778h).getInt()) & 4294967295L;
    }

    @Override // k.j
    public final void k(k.l lVar) {
        j jVar = ((ActionMenuView) this.f14778h).B;
        if (jVar != null) {
            jVar.k(lVar);
        }
    }

    public final void l(int i6) {
        Object obj = this.f14778h;
        ((ByteBuffer) obj).position(((ByteBuffer) obj).position() + i6);
    }

    public final void m(int i6, boolean z2) {
        ((o) this.f14778h).G(i6, z2);
    }

    public final void n(int i6, h hVar) {
        ((o) this.f14778h).I(i6, hVar);
    }

    public final void o(int i6, double d3) {
        o oVar = (o) this.f14778h;
        oVar.getClass();
        oVar.M(i6, Double.doubleToRawLongBits(d3));
    }

    public final void p(int i6, int i10) {
        ((o) this.f14778h).O(i6, i10);
    }

    public final void q(int i6, int i10) {
        ((o) this.f14778h).K(i6, i10);
    }

    public final void r(int i6, long j10) {
        ((o) this.f14778h).M(i6, j10);
    }

    public final void s(float f10, int i6) {
        o oVar = (o) this.f14778h;
        oVar.getClass();
        oVar.K(i6, Float.floatToRawIntBits(f10));
    }

    public final void t(int i6, d1 d1Var, Object obj) {
        o oVar = (o) this.f14778h;
        oVar.U(i6, 3);
        d1Var.b((androidx.datastore.preferences.protobuf.b) obj, oVar.f1834c);
        oVar.U(i6, 4);
    }

    public final void u(int i6, int i10) {
        ((o) this.f14778h).O(i6, i10);
    }

    public final void v(int i6, long j10) {
        ((o) this.f14778h).X(i6, j10);
    }

    public final void w(int i6, d1 d1Var, Object obj) {
        ((o) this.f14778h).Q(i6, (androidx.datastore.preferences.protobuf.b) obj, d1Var);
    }

    public final void x(int i6, int i10) {
        ((o) this.f14778h).K(i6, i10);
    }

    public final void y(int i6, long j10) {
        ((o) this.f14778h).M(i6, j10);
    }

    public final void z(int i6, int i10) {
        ((o) this.f14778h).V(i6, (i10 >> 31) ^ (i10 << 1));
    }

    public c(ClassLoader classLoader) {
        this.f14777e = 23;
        this.f14778h = classLoader;
    }

    public c(i4.e eVar) {
        this.f14777e = 8;
        this.f14778h = new ConcurrentHashMap();
    }

    public c(o oVar) {
        this.f14777e = 13;
        Charset charset = b0.f1730a;
        if (oVar != null) {
            this.f14778h = oVar;
            oVar.f1834c = this;
            return;
        }
        throw new NullPointerException("output");
    }

    public c(ViewGroup viewGroup) {
        this.f14777e = 17;
        if (viewGroup != null) {
            this.f14778h = viewGroup;
            return;
        }
        throw new IllegalArgumentException("host must be non-null");
    }

    public c(ByteBuffer byteBuffer) {
        this.f14777e = 16;
        this.f14778h = byteBuffer;
        byteBuffer.order(ByteOrder.BIG_ENDIAN);
    }

    public c(Context context, m0 m0Var) {
        this.f14777e = 10;
        this.f14778h = new GestureDetector(context, m0Var, null);
    }
}
