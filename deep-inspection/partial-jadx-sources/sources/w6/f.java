package w6;

import android.content.ContentValues;
import android.content.Context;
import android.graphics.Color;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import androidx.preference.Preference;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.AboutEdgeScreenFragment;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.EdgeScreenSettingsMainFragment;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.ColorSelectorPreference;
import com.samsung.app.honeyspace.edge.settings.CheckForUpdateProvider;
import com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider;
import dagger.hilt.android.components.ActivityRetainedComponent;
import dagger.hilt.android.internal.builders.ActivityRetainedComponentBuilder;
import java.io.IOException;
import java.io.Serializable;
import java.lang.reflect.Field;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.EnumMap;

/* JADX INFO: loaded from: classes.dex */
public final class f implements com.google.gson.internal.m, ih.a, tk.b, hk.o, s2.i, r2.a, ActivityRetainedComponentBuilder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24682e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f24683h;

    public f() {
        this.f24682e = 15;
        this.f24683h = new jm.a();
    }

    @Override // ih.a
    public final void a(long j10, long j11) {
        int i6 = ih.e.f14548g;
        StringBuilder sb2 = new StringBuilder("[");
        ih.d dVar = (ih.d) this.f24683h;
        sb2.append(dVar.f14545k);
        sb2.append("] backup: onProgress: ");
        sb2.append(j10);
        sb2.append(" / ");
        sb2.append(j11);
        ch.c.a("e", sb2.toString());
        hh.b bVar = dVar.f14547m;
        ((ih.c) bVar).f14540b.f14551c = j10;
        ((ih.c) bVar).f14540b.f14552d = j11;
        dVar.f14543i.getContentResolver().notifyChange(dVar.f14546l, null);
    }

    @Override // r2.a
    public final void b(int i6) {
        Log.i("Edge.ColorSelectorPreference", "Color set Listener : " + Integer.toHexString(i6) + " alpha : " + Color.alpha(i6) + " alpha hex: " + Integer.toHexString(Color.alpha(i6)));
        ColorSelectorPreference colorSelectorPreference = (ColorSelectorPreference) this.f24683h;
        Context context = colorSelectorPreference.f2972e;
        ContentValues contentValues = new ContentValues();
        contentValues.put("handler_recently_used_color", Integer.valueOf(i6));
        context.getContentResolver().insert(EdgeSettingProvider.f8072m, contentValues);
        colorSelectorPreference.f7979e0 = 10;
        colorSelectorPreference.f7978d0.notifyDataSetChanged();
        ((qj.e) colorSelectorPreference.f7983j0).c(i6, true);
        zj.b bVar = colorSelectorPreference.f7983j0;
        Context context2 = colorSelectorPreference.f2972e;
        int i10 = colorSelectorPreference.f7979e0;
        ((qj.e) bVar).getClass();
        uh.a.Z(context2, i10, i6);
        colorSelectorPreference.f7981h0 = i6;
    }

    @Override // dagger.hilt.android.internal.builders.ActivityRetainedComponentBuilder
    public final ActivityRetainedComponent build() {
        return new gl.k((gl.t) this.f24683h);
    }

    @Override // s2.i
    public final boolean c(Preference preference, Serializable serializable) {
        boolean zBooleanValue = ((Boolean) serializable).booleanValue();
        if (!(preference instanceof rj.d)) {
            return true;
        }
        rj.d dVar = (rj.d) preference;
        dVar.f21785o0.f26160r = zBooleanValue;
        Log.i("Edge.HideContentOnLockScreenFragment", "panel: " + dVar.f21785o0.f() + ", isChecked  :" + zBooleanValue);
        return true;
    }

    @Override // ih.a
    public final void d(boolean z2) {
        int i6 = ih.e.f14548g;
        StringBuilder sb2 = new StringBuilder("[");
        Object obj = this.f24683h;
        sb2.append(((ih.d) obj).f14545k);
        sb2.append("] backup: complete: isSuccess: ");
        sb2.append(z2);
        ch.c.c("e", sb2.toString());
        ((ih.c) ((ih.d) obj).f14547m).f14540b.f14553e = true;
        ((ih.c) ((ih.d) obj).f14547m).f14540b.f14554f = z2;
        ((ih.d) obj).f14543i.getContentResolver().notifyChange(((ih.d) obj).f14546l, null);
        if (((ih.d) obj).f14544j != null) {
            try {
                ((ih.d) obj).f14544j.close();
            } catch (IOException e3) {
                e3.printStackTrace();
            }
        }
    }

    @Override // com.google.gson.internal.m
    public final Object e() {
        Object obj = this.f24683h;
        if (!(((Type) obj) instanceof ParameterizedType)) {
            throw new com.google.gson.n("Invalid EnumMap type: " + ((Type) obj).toString());
        }
        Type type = ((ParameterizedType) ((Type) obj)).getActualTypeArguments()[0];
        if (type instanceof Class) {
            return new EnumMap((Class) type);
        }
        throw new com.google.gson.n("Invalid EnumMap type: " + ((Type) obj).toString());
    }

    public final void f(View view) {
        if (view.getParent() != null) {
            view.setVisibility(8);
        }
        ((x6.m) this.f24683h).a(0);
    }

    @Override // hk.o
    public final void getClickedBtn(boolean z2) {
        Object obj = this.f24683h;
        if (!z2) {
            tk.c cVar = ((EdgeScreenSettingsMainFragment) obj).f7939y;
            long jCurrentTimeMillis = System.currentTimeMillis();
            cVar.getClass();
            Bundle bundle = new Bundle();
            bundle.putLong("time", jCurrentTimeMillis);
            cVar.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "updateTime", (String) null, bundle);
            return;
        }
        EdgeScreenSettingsMainFragment edgeScreenSettingsMainFragment = (EdgeScreenSettingsMainFragment) obj;
        tk.c cVar2 = edgeScreenSettingsMainFragment.f7939y;
        cVar2.getClass();
        Bundle bundle2 = new Bundle();
        bundle2.putBoolean("confirmed", true);
        cVar2.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "setDataTransConfirmed", (String) null, bundle2);
        edgeScreenSettingsMainFragment.getClass();
        edgeScreenSettingsMainFragment.R.execute(new com.honeyspace.ui.common.widget.a(26, edgeScreenSettingsMainFragment));
    }

    @Override // tk.b
    public final void onCancelCheck() {
        ((AboutEdgeScreenFragment) this.f24683h).f7930l.setVisibility(8);
    }

    @Override // hk.o
    public final void onDismiss() {
    }

    @Override // tk.b
    public final void onFinishCheck(Integer num, boolean z2) {
        Object obj = this.f24683h;
        ((AboutEdgeScreenFragment) obj).f7932n = num.intValue();
        ((AboutEdgeScreenFragment) obj).f7930l.setVisibility(8);
        ((AboutEdgeScreenFragment) obj).o();
    }

    public final String toString() {
        switch (this.f24682e) {
            case 3:
                return ((Field) this.f24683h).toString();
            default:
                return super.toString();
        }
    }

    public /* synthetic */ f(int i6, Object obj) {
        this.f24682e = i6;
        this.f24683h = obj;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f(gl.t tVar) {
        this(13, tVar);
        this.f24682e = 13;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f(w1.a aVar) {
        this();
        this.f24682e = 15;
    }
}
