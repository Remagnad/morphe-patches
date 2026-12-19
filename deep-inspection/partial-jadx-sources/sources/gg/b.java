package gg;

import android.os.Bundle;
import android.util.Log;
import gi.k;
import java.util.ArrayList;
import zf.c;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final zf.a f12210a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f12211b;

    public b(zf.b bVar, c cVar) {
        this.f12210a = bVar;
        this.f12211b = cVar;
    }

    public final boolean a(int i6) {
        Log.i("WidgetRotationImpl", k.U(Integer.valueOf(i6), "disableWidgetFocus "));
        this.f12211b.getClass();
        Bundle bundle = new Bundle();
        bundle.putInt("smartWidgetIdKey", i6);
        Bundle bundleB = ((zf.b) this.f12210a).b(bundle, "disableWidgetFocus");
        if (bundleB == null) {
            return false;
        }
        return bundleB.getBoolean("result_widget_focus");
    }

    public final boolean b(int i6, ArrayList arrayList) {
        k.m(arrayList, "widgetComponentNameList");
        Log.i("WidgetRotationImpl", k.U(Integer.valueOf(i6), "enableWidgetFocus "));
        this.f12211b.getClass();
        Bundle bundle = new Bundle();
        bundle.putInt("smartWidgetIdKey", i6);
        bundle.putParcelableArrayList("widgetComponentNameListKey", arrayList);
        Bundle bundleB = ((zf.b) this.f12210a).b(bundle, "enableWidgetFocus");
        if (bundleB == null) {
            return false;
        }
        return bundleB.getBoolean("result_widget_focus");
    }

    public final boolean c(int i6) {
        Log.i("WidgetRotationImpl", k.U(Integer.valueOf(i6), "unsubscribeWidgetFocus "));
        this.f12211b.getClass();
        Bundle bundle = new Bundle();
        bundle.putInt("smartWidgetIdKey", i6);
        Bundle bundleB = ((zf.b) this.f12210a).b(bundle, "unsubscribeWidgetFocus");
        if (bundleB == null) {
            return false;
        }
        return bundleB.getBoolean("result_widget_focus");
    }
}
