package f;

import android.content.Context;
import android.util.Log;
import android.view.ContentInfo;
import android.view.MenuItem;
import android.view.View;
import android.view.Window;
import android.widget.TextView;
import androidx.appcompat.widget.ActionMenuView;
import androidx.appcompat.widget.SeslSeekBar;
import androidx.appcompat.widget.Toolbar;
import androidx.appcompat.widget.e2;
import androidx.appcompat.widget.f2;
import androidx.appcompat.widget.u3;
import androidx.appcompat.widget.z1;
import androidx.preference.SeekBarPreference;
import androidx.recyclerview.widget.k1;
import androidx.viewpager2.widget.ViewPager2;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.appbar.SeslImmersiveScrollBehavior;
import com.google.android.material.behavior.SwipeDismissBehavior;
import com.google.android.material.button.MaterialButtonToggleGroup;
import com.sec.android.app.launcher.R;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.ArrayDeque;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.WeakHashMap;
import y0.w1;
import y0.y1;

/* JADX INFO: loaded from: classes.dex */
public final class u0 implements k.j, z1, k.y, androidx.recyclerview.widget.x0, u3, z0.u, g4.e, y0.x, k6.a, r6.h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10107e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f10108h;

    public /* synthetic */ u0(int i6, Object obj) {
        this.f10107e = i6;
        this.f10108h = obj;
    }

    @Override // z0.u
    public final boolean a(View view) {
        int i6 = this.f10107e;
        Object obj = this.f10108h;
        switch (i6) {
            case 22:
                int currentItem = ((ViewPager2) view).getCurrentItem() + 1;
                ViewPager2 viewPager2 = ((w3.l) obj).f24657l;
                if (viewPager2.f3614x) {
                    viewPager2.c(currentItem, true);
                }
                return true;
            default:
                SwipeDismissBehavior swipeDismissBehavior = (SwipeDismissBehavior) obj;
                boolean z2 = false;
                if (!swipeDismissBehavior.t(view)) {
                    return false;
                }
                WeakHashMap weakHashMap = y0.y0.f25901a;
                boolean z3 = y0.l0.d(view) == 1;
                int i10 = swipeDismissBehavior.f5024d;
                if ((i10 == 0 && z3) || (i10 == 1 && !z3)) {
                    z2 = true;
                }
                int width = view.getWidth();
                if (z2) {
                    width = -width;
                }
                view.offsetLeftAndRight(width);
                view.setAlpha(0.0f);
                w6.f fVar = swipeDismissBehavior.f5022b;
                if (fVar == null) {
                    return true;
                }
                fVar.f(view);
                return true;
        }
    }

    @Override // k.y
    public final void b(k.l lVar, boolean z2) {
        if (lVar instanceof k.f0) {
            lVar.k().c(false);
        }
        k.y yVar = ((androidx.appcompat.widget.n) this.f10108h).f1172k;
        if (yVar != null) {
            yVar.b(lVar, z2);
        }
    }

    @Override // androidx.recyclerview.widget.x0
    public final void c(int i6, int i10) {
        ((k1) this.f10108h).notifyItemMoved(i6, i10);
    }

    @Override // androidx.appcompat.widget.u3
    public final void d() {
        SeekBarPreference seekBarPreference = (SeekBarPreference) this.f10108h;
        seekBarPreference.f3052h0 = true;
        seekBarPreference.getClass();
    }

    @Override // androidx.appcompat.widget.u3
    public final void e(SeslSeekBar seslSeekBar) {
        SeekBarPreference seekBarPreference = (SeekBarPreference) this.f10108h;
        seekBarPreference.f3052h0 = false;
        if (seslSeekBar.getProgress() + seekBarPreference.f3050e0 != seekBarPreference.f3049d0) {
            SeekBarPreference.X(seekBarPreference, seslSeekBar);
        }
        seekBarPreference.getClass();
    }

    @Override // y0.x
    public final y1 f(View view, y1 y1Var) {
        int i6 = AppBarLayout.U;
        w1 w1Var = y1Var.f25905a;
        r0.c cVarF = w1Var.f(7);
        r0.c cVarF2 = w1Var.f(64);
        AppBarLayout appBarLayout = (AppBarLayout) this.f10108h;
        if (!cVarF2.equals(appBarLayout.S) || !cVarF.equals(appBarLayout.T)) {
            Log.d("AppBarLayout", "[onApplyWindowInsets] sysInsets : " + cVarF + ", tappableInsets : " + cVarF2);
            if (appBarLayout.getImmBehavior() != null) {
                SeslImmersiveScrollBehavior immBehavior = appBarLayout.getImmBehavior();
                if (immBehavior.D != null) {
                    immBehavior.N();
                    immBehavior.Z();
                    immBehavior.D.f(immBehavior.t());
                }
            }
            appBarLayout.T = cVarF;
            appBarLayout.S = cVarF2;
        }
        appBarLayout.getClass();
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y1 y1Var2 = y0.k0.b(appBarLayout) ? y1Var : null;
        if (!x0.c.a(appBarLayout.f4947m, y1Var2)) {
            appBarLayout.f4947m = y1Var2;
            appBarLayout.setWillNotDraw(!(appBarLayout.f4957x != null && appBarLayout.getTopInset() > 0));
            appBarLayout.requestLayout();
        }
        return y1Var;
    }

    @Override // k.y
    public final boolean g(k.l lVar) {
        Object obj = this.f10108h;
        if (lVar == ((androidx.appcompat.widget.n) obj).f1170i) {
            return false;
        }
        ((k.f0) lVar).A.getClass();
        ((androidx.appcompat.widget.n) obj).getClass();
        k.y yVar = ((androidx.appcompat.widget.n) obj).f1172k;
        if (yVar != null) {
            return yVar.g(lVar);
        }
        return false;
    }

    @Override // k.j
    public final boolean h(k.l lVar, MenuItem menuItem) {
        int i6 = this.f10107e;
        Object obj = this.f10108h;
        switch (i6) {
            case 1:
                return false;
            case 6:
                e2 e2Var = ((f2) obj).f1030d;
                if (e2Var != null) {
                    return e2Var.onMenuItemClick(menuItem);
                }
                return false;
            default:
                k.j jVar = ((Toolbar) obj).U;
                return jVar != null && jVar.h(lVar, menuItem);
        }
    }

    @Override // androidx.recyclerview.widget.x0
    public final void i(int i6, int i10) {
        int i11;
        k1 k1Var = (k1) this.f10108h;
        k1Var.notifyItemRangeInserted(i6, i10);
        int itemCount = k1Var.getItemCount() - 1;
        if (itemCount == i6 && (i11 = itemCount - 1) >= 0) {
            k1Var.notifyItemChanged(i11, 1);
        }
    }

    @Override // androidx.appcompat.widget.u3
    public final void j(SeslSeekBar seslSeekBar, int i6, boolean z2) {
        Object obj = this.f10108h;
        if (z2) {
            SeekBarPreference seekBarPreference = (SeekBarPreference) obj;
            if (seekBarPreference.f3055k0 || !seekBarPreference.f3052h0) {
                SeekBarPreference.X(seekBarPreference, seslSeekBar);
            }
        }
        ((SeekBarPreference) obj).getClass();
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0025  */
    @Override // k.j
    public final void k(k.l lVar) {
        boolean z2;
        int i6 = this.f10107e;
        Object obj = this.f10108h;
        switch (i6) {
            case 1:
                x0 x0Var = (x0) obj;
                ActionMenuView actionMenuView = x0Var.f10123a.f1291a.f919e;
                if (actionMenuView != null) {
                    androidx.appcompat.widget.n nVar = actionMenuView.f777z;
                    z2 = nVar != null && nVar.j();
                }
                Window.Callback callback = x0Var.f10124b;
                if (z2) {
                    callback.onPanelClosed(108, lVar);
                } else if (callback.onPreparePanel(0, null, lVar)) {
                    callback.onMenuOpened(108, lVar);
                }
                break;
            case 6:
                break;
            default:
                Toolbar toolbar = (Toolbar) obj;
                androidx.appcompat.widget.n nVar2 = toolbar.f919e.f777z;
                if (!(nVar2 != null && nVar2.j())) {
                    toolbar.M.b(lVar);
                }
                k.j jVar = toolbar.U;
                if (jVar != null) {
                    jVar.k(lVar);
                }
                break;
        }
    }

    @Override // androidx.appcompat.widget.z1
    public final void l(k.l lVar, k.n nVar) {
        android.support.v4.media.e.w(this.f10108h);
        throw null;
    }

    @Override // androidx.appcompat.widget.z1
    public final void m(k.l lVar, MenuItem menuItem) {
        android.support.v4.media.e.w(this.f10108h);
        throw null;
    }

    @Override // androidx.recyclerview.widget.x0
    public final void n(int i6, int i10) {
        int i11;
        k1 k1Var = (k1) this.f10108h;
        k1Var.notifyItemRangeRemoved(i6, i10);
        int itemCount = k1Var.getItemCount() - 1;
        if (itemCount == i6 && (i11 = itemCount - 1) >= 0) {
            k1Var.notifyItemChanged(i11, 1);
        }
    }

    @Override // g4.e
    public final d4.e o() {
        Object obj = this.f10108h;
        return ((n4.a) ((List) obj).get(0)).c() ? new d4.j((List) obj, 1) : new d4.n((List) obj);
    }

    @Override // androidx.recyclerview.widget.x0
    public final void p(int i6, int i10, Object obj) {
        ((k1) this.f10108h).notifyItemRangeChanged(i6, i10, obj);
    }

    @Override // g4.e
    public final List q() {
        return (List) this.f10108h;
    }

    @Override // g4.e
    public final boolean r() {
        Object obj = this.f10108h;
        return ((List) obj).size() == 1 && ((n4.a) ((List) obj).get(0)).c();
    }

    public final void s(Object obj, kotlin.jvm.internal.e eVar, y3.h hVar) {
        gi.k.m(obj, "obj");
        Class<?> cls = obj.getClass();
        Object obj2 = this.f10108h;
        Class<?> clsLoadClass = ((ClassLoader) obj2).loadClass("java.util.function.Consumer");
        gi.k.l(clsLoadClass, "loader.loadClass(\"java.util.function.Consumer\")");
        Method method = cls.getMethod("setSplitInfoCallback", clsLoadClass);
        x3.a aVar = new x3.a(eVar, hVar);
        ClassLoader classLoader = (ClassLoader) obj2;
        Class<?> clsLoadClass2 = ((ClassLoader) obj2).loadClass("java.util.function.Consumer");
        gi.k.l(clsLoadClass2, "loader.loadClass(\"java.util.function.Consumer\")");
        Object objNewProxyInstance = Proxy.newProxyInstance(classLoader, new Class[]{clsLoadClass2}, aVar);
        gi.k.l(objNewProxyInstance, "newProxyInstance(loader,…onsumerClass()), handler)");
        method.invoke(obj, objNewProxyInstance);
    }

    public final void t(vi.a... aVarArr) {
        gi.k.m(aVarArr, "migrations");
        for (vi.a aVar : aVarArr) {
            aVar.getClass();
            Map map = (Map) this.f10108h;
            Object treeMap = map.get(1);
            if (treeMap == null) {
                treeMap = new TreeMap();
                map.put(1, treeMap);
            }
            TreeMap treeMap2 = (TreeMap) treeMap;
            if (treeMap2.containsKey(2)) {
                Log.w("ROOM", "Overriding migration " + treeMap2.get(2) + " with " + aVar);
            }
            treeMap2.put(2, aVar);
        }
    }

    public final String toString() {
        switch (this.f10107e) {
            case 11:
                return "ContentInfoCompat{" + ((ContentInfo) this.f10108h) + "}";
            default:
                return super.toString();
        }
    }

    public u0(gi.k kVar) {
        this.f10107e = 8;
        this.f10108h = kVar;
    }

    public u0(t1.c cVar) {
        this.f10107e = 18;
        this.f10108h = cVar;
    }

    public u0(ClassLoader classLoader) {
        this.f10107e = 23;
        this.f10108h = classLoader;
    }

    public u0(int i6) {
        this.f10107e = i6;
        if (i6 == 5) {
            this.f10108h = new int[]{R.drawable.abc_btn_check_material_anim, R.drawable.abc_btn_radio_material_anim};
        } else if (i6 != 20) {
            this.f10108h = new ArrayDeque();
        } else {
            this.f10108h = new LinkedHashMap();
        }
    }

    public u0(TextView textView) {
        this.f10107e = 17;
        if (textView != null) {
            this.f10108h = new l1.i(textView);
            return;
        }
        throw new NullPointerException("textView cannot be null");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public u0(Context context, androidx.recyclerview.widget.m0 m0Var, int i6) {
        this(context, m0Var);
        this.f10107e = 12;
    }

    public u0(Context context, androidx.recyclerview.widget.m0 m0Var) {
        this.f10107e = 12;
        this.f10108h = new j4.c(context, m0Var);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ u0(MaterialButtonToggleGroup materialButtonToggleGroup) {
        this(27, materialButtonToggleGroup);
        this.f10107e = 27;
    }
}
