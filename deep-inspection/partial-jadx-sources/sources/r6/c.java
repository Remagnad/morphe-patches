package r6;

import android.graphics.Bitmap;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import android.util.LruCache;
import android.view.View;
import androidx.preference.Preference;
import com.android.systemui.shared.system.QuickStepContract;
import com.google.android.material.behavior.SwipeDismissBehavior;
import com.honeyspace.common.di.ApplicationScopeModule;
import com.honeyspace.common.di.ConcurrencyModule;
import com.honeyspace.common.di.CoroutineModule;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.AboutEdgeScreenFragment;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.EdgeScreenSettingsMainFragment;
import com.samsung.app.honeyspace.edge.settings.CheckForUpdateProvider;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.internal.managers.ComponentSupplier;
import dagger.hilt.android.internal.modules.ApplicationContextModule;
import dagger.internal.Preconditions;
import fm.r;
import gl.c0;
import gl.t;
import java.io.IOException;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.ConcurrentModificationException;
import java.util.EnumSet;
import java.util.LinkedHashSet;
import java.util.Set;
import nn.d0;
import org.json.JSONObject;
import q7.x0;
import y0.x;
import y0.y1;

/* JADX INFO: loaded from: classes.dex */
public final class c implements t6.a, x, com.google.gson.internal.m, ih.a, hk.o, tk.b, ComponentSupplier, r {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21243e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f21244h;

    /* JADX WARN: Illegal instructions before constructor call */
    public c(int i6) {
        this.f21243e = i6;
        if (i6 != 9) {
            int i10 = 13;
            if (i6 == 13) {
                this(i10, null);
                return;
            } else {
                if (i6 != 15) {
                    return;
                }
                this.f21244h = new LinkedHashSet();
                return;
            }
        }
        int iMaxMemory = (int) (Runtime.getRuntime().maxMemory() / QuickStepContract.SYSUI_STATE_SEARCH_DISABLED);
        int i11 = iMaxMemory / 8;
        Log.i("Edge.PanelImageLruCache", "maxMemory = " + iMaxMemory + " cacheSize = " + i11);
        this.f21244h = new vj.a(i11);
    }

    @Override // ih.a
    public final void a(long j10, long j11) {
        int i6 = ih.e.f14548g;
        ch.c.a("e", "[" + ((ih.d) this.f21244h).f14545k + "] restore: onProgress: " + j10 + " / " + j11);
        hh.b bVar = ((ih.d) this.f21244h).f14547m;
        ((ih.c) bVar).f14540b.f14551c = j10;
        ((ih.c) bVar).f14540b.f14552d = j11;
    }

    @Override // fm.r
    public final void b(JSONObject jSONObject) {
        sh.d dVar;
        if (jSONObject instanceof fm.l) {
            dVar = new sh.d(1);
            dVar.f22559b = true;
        } else {
            sh.d dVar2 = new sh.d(1);
            boolean z2 = false;
            if (jSONObject.has("disabled") && jSONObject.optBoolean("disabled", false)) {
                z2 = true;
            }
            dVar2.f22559b = !z2;
            dVar = dVar2;
        }
        ((fm.p) this.f21244h).a(dVar);
    }

    @Override // t6.a
    public final void c(Typeface typeface) {
        d dVar = (d) this.f21244h;
        if (dVar.o(typeface)) {
            dVar.i(false);
        }
    }

    @Override // ih.a
    public final void d(boolean z2) {
        int i6 = ih.e.f14548g;
        ch.c.c("e", "[" + ((ih.d) this.f21244h).f14545k + "] restore: complete: isSuccess: " + z2);
        Object obj = this.f21244h;
        ((ih.c) ((ih.d) obj).f14547m).f14540b.f14553e = true;
        ((ih.c) ((ih.d) obj).f14547m).f14540b.f14554f = z2;
        Uri.Builder builderBuildUpon = ((ih.d) obj).f14546l.buildUpon();
        builderBuildUpon.appendQueryParameter("is_success", ((ih.c) ((ih.d) this.f21244h).f14547m).f14540b.f14554f ? "1" : "0");
        ((ih.d) this.f21244h).f14543i.getContentResolver().notifyChange(builderBuildUpon.build(), null);
        Object obj2 = this.f21244h;
        if (((ih.d) obj2).f14544j != null) {
            try {
                ((ih.d) obj2).f14544j.close();
            } catch (IOException e3) {
                e3.printStackTrace();
            }
        }
    }

    @Override // com.google.gson.internal.m
    public final Object e() {
        switch (this.f21243e) {
            case 4:
                Type type = (Type) this.f21244h;
                if (!(type instanceof ParameterizedType)) {
                    throw new com.google.gson.n("Invalid EnumSet type: " + ((Type) this.f21244h).toString());
                }
                Type type2 = ((ParameterizedType) type).getActualTypeArguments()[0];
                if (type2 instanceof Class) {
                    return EnumSet.noneOf((Class) type2);
                }
                throw new com.google.gson.n("Invalid EnumSet type: " + ((Type) this.f21244h).toString());
            default:
                try {
                    return ((Constructor) this.f21244h).newInstance(new Object[0]);
                } catch (IllegalAccessException e3) {
                    g.b bVar = b8.c.f3642a;
                    throw new RuntimeException("Unexpected IllegalAccessException occurred (Gson 2.10). Certain ReflectionAccessFilter features require Java >= 9 to work correctly. If you are not using ReflectionAccessFilter, report this to the Gson maintainers.", e3);
                } catch (InstantiationException e10) {
                    throw new RuntimeException("Failed to invoke constructor '" + b8.c.b((Constructor) this.f21244h) + "' with no args", e10);
                } catch (InvocationTargetException e11) {
                    throw new RuntimeException("Failed to invoke constructor '" + b8.c.b((Constructor) this.f21244h) + "' with no args", e11.getCause());
                }
        }
    }

    @Override // y0.x
    public final y1 f(View view, y1 y1Var) {
        ((x6.m) this.f21244h).f25206h = y1Var.a();
        ((x6.m) this.f21244h).f25207i = y1Var.b();
        ((x6.m) this.f21244h).f25208j = y1Var.c();
        ((x6.m) this.f21244h).f();
        return y1Var;
    }

    public final void g(x0 x0Var, x0 x0Var2) {
        if (this.f21244h != x0Var) {
            throw new ConcurrentModificationException();
        }
        this.f21244h = x0Var2;
    }

    @Override // dagger.hilt.android.internal.managers.ComponentSupplier
    public final Object get() {
        switch (this.f21243e) {
            case 3:
                return this.f21244h;
            default:
                ApplicationContextModule applicationContextModule = (ApplicationContextModule) Preconditions.checkNotNull(new ApplicationContextModule((c0) this.f21244h));
                Preconditions.checkBuilderRequirement(applicationContextModule, ApplicationContextModule.class);
                return new t(applicationContextModule, new ApplicationScopeModule(), new ConcurrencyModule(), new CoroutineModule(), new vi.b(), new qh.a(), new oc.a(), new oc.a(), new oc.a(), new qh.a());
        }
    }

    @Override // hk.o
    public final void getClickedBtn(boolean z2) {
        if (!z2) {
            ((AboutEdgeScreenFragment) this.f21244h).f7930l.setVisibility(8);
            ((AboutEdgeScreenFragment) this.f21244h).o();
            return;
        }
        tk.c cVar = ((AboutEdgeScreenFragment) this.f21244h).f7931m;
        cVar.getClass();
        Bundle bundle = new Bundle();
        bundle.putBoolean("confirmed", true);
        cVar.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "setNetworkConnConfirmed", (String) null, bundle);
        AboutEdgeScreenFragment aboutEdgeScreenFragment = (AboutEdgeScreenFragment) this.f21244h;
        aboutEdgeScreenFragment.getClass();
        Log.i("Edge.AboutEdgeScreenFragment", "checkUpdateAvailable");
        aboutEdgeScreenFragment.f7932n = 1;
        aboutEdgeScreenFragment.f7931m.l(new w6.f(9, aboutEdgeScreenFragment));
    }

    public final synchronized void h(d0 d0Var) {
        ((Set) this.f21244h).remove(d0Var);
    }

    public final Bitmap i(String str) {
        if (str != null) {
            return (Bitmap) ((LruCache) this.f21244h).get(str);
        }
        return null;
    }

    public final void j(Bitmap bitmap, String str) {
        if (i(str) == null) {
            ((LruCache) this.f21244h).put(str, bitmap);
        }
    }

    @Override // tk.b
    public final void onCancelCheck() {
    }

    @Override // hk.o
    public final void onDismiss() {
        switch (this.f21243e) {
            case 7:
                ((AboutEdgeScreenFragment) this.f21244h).f7930l.setVisibility(8);
                ((AboutEdgeScreenFragment) this.f21244h).o();
                break;
            default:
                if (((bl.c) this.f21244h).f3897j) {
                    bl.c.f3893q.removeMessages(0);
                    bl.c.f3893q.sendEmptyMessage(0);
                    ((bl.c) this.f21244h).f3897j = false;
                }
                break;
        }
    }

    @Override // tk.b
    public final void onFinishCheck(Integer num, boolean z2) {
        EdgeScreenSettingsMainFragment edgeScreenSettingsMainFragment = (EdgeScreenSettingsMainFragment) this.f21244h;
        boolean z3 = !z2 && num.intValue() == 0;
        int i6 = EdgeScreenSettingsMainFragment.S;
        Preference preference = edgeScreenSettingsMainFragment.C;
        if (preference != null) {
            if (z3) {
                preference.N = R.layout.settings_badge_layout;
            } else {
                preference.N = 0;
            }
        }
    }

    public /* synthetic */ c(int i6, Object obj) {
        this.f21243e = i6;
        this.f21244h = obj;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c() {
        this(3);
        this.f21243e = 3;
    }

    public c(SwipeDismissBehavior swipeDismissBehavior) {
        this.f21243e = 2;
        swipeDismissBehavior.getClass();
        swipeDismissBehavior.f5026f = Math.min(Math.max(0.0f, 0.1f), 1.0f);
        swipeDismissBehavior.f5027g = Math.min(Math.max(0.0f, 0.6f), 1.0f);
        swipeDismissBehavior.f5024d = 0;
    }
}
