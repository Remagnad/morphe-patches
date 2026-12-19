package w8;

import android.database.Cursor;
import android.graphics.Bitmap;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.appcompat.widget.SeslSwitchBar;
import androidx.appcompat.widget.Toolbar;
import androidx.fragment.app.u1;
import androidx.fragment.app.x0;
import com.google.api.client.http.HttpMethods;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.data.db.IconDB;
import com.honeyspace.sdk.database.entity.DenyIconData;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.components.ViewWithFragmentComponent;
import dagger.hilt.android.internal.builders.ViewWithFragmentComponentBuilder;
import dagger.internal.Preconditions;
import f3.l0;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class h implements u0.c, ViewWithFragmentComponentBuilder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24853e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f24854h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object f24855i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Object f24856j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Object f24857k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Object f24858l;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ h(gl.t tVar, gl.k kVar, gl.i iVar, gl.l lVar, int i6) {
        this(tVar, kVar, iVar, lVar);
        this.f24853e = 7;
    }

    public static h e(LayoutInflater layoutInflater) {
        View viewInflate = layoutInflater.inflate(R.layout.activity_add_item, (ViewGroup) null, false);
        int i6 = R.id.add_button;
        Button button = (Button) t5.f.k(R.id.add_button, viewInflate);
        if (button != null) {
            i6 = R.id.add_item_title;
            TextView textView = (TextView) t5.f.k(R.id.add_item_title, viewInflate);
            if (textView != null) {
                i6 = R.id.cancel_button;
                Button button2 = (Button) t5.f.k(R.id.cancel_button, viewInflate);
                if (button2 != null) {
                    i6 = R.id.item_container;
                    LinearLayout linearLayout = (LinearLayout) t5.f.k(R.id.item_container, viewInflate);
                    if (linearLayout != null) {
                        return new h((LinearLayout) viewInflate, button, textView, button2, linearLayout, 8, 0);
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(viewInflate.getResources().getResourceName(i6)));
    }

    public static h f(LayoutInflater layoutInflater) {
        View viewInflate = layoutInflater.inflate(R.layout.minus_one_page_setting, (ViewGroup) null, false);
        int i6 = R.id.minus_one_page_setting_scrollview;
        ScrollView scrollView = (ScrollView) t5.f.k(R.id.minus_one_page_setting_scrollview, viewInflate);
        if (scrollView != null) {
            i6 = R.id.minus_one_page_setting_selector;
            LinearLayout linearLayout = (LinearLayout) t5.f.k(R.id.minus_one_page_setting_selector, viewInflate);
            if (linearLayout != null) {
                i6 = R.id.minus_one_page_setting_switch_bar;
                SeslSwitchBar seslSwitchBar = (SeslSwitchBar) t5.f.k(R.id.minus_one_page_setting_switch_bar, viewInflate);
                if (seslSwitchBar != null) {
                    i6 = R.id.minus_one_page_setting_toolbar;
                    Toolbar toolbar = (Toolbar) t5.f.k(R.id.minus_one_page_setting_toolbar, viewInflate);
                    if (toolbar != null) {
                        return new h((LinearLayout) viewInflate, scrollView, linearLayout, seslSwitchBar, toolbar, 10, 0);
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(viewInflate.getResources().getResourceName(i6)));
    }

    public final nn.y a() {
        if (((nn.p) this.f24854h) != null) {
            return new nn.y(this);
        }
        throw new IllegalStateException("url == null");
    }

    public final void b() {
        ((f3.d0) this.f24854h).b();
        k3.j jVarC = ((k.d) this.f24857k).c();
        ((f3.d0) this.f24854h).c();
        try {
            jVarC.l();
            ((f3.d0) this.f24854h).p();
        } finally {
            ((f3.d0) this.f24854h).l();
            ((k.d) this.f24857k).h(jVarC);
        }
    }

    @Override // dagger.hilt.android.internal.builders.ViewWithFragmentComponentBuilder
    public final ViewWithFragmentComponent build() {
        Preconditions.checkBuilderRequirement((View) this.f24858l, View.class);
        return new gl.u();
    }

    public final ArrayList c() {
        l0 l0VarY = l0.Y(0, "SELECT * FROM denylist");
        ((f3.d0) this.f24854h).b();
        Cursor cursorT = zn.a.T((f3.d0) this.f24854h, l0VarY);
        try {
            int iU = xn.s.u(cursorT, "component_name");
            int iU2 = xn.s.u(cursorT, ParserConstants.ATTR_ICON);
            int iU3 = xn.s.u(cursorT, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            ArrayList arrayList = new ArrayList(cursorT.getCount());
            while (cursorT.moveToNext()) {
                String string = null;
                String string2 = cursorT.isNull(iU) ? null : cursorT.getString(iU);
                byte[] blob = cursorT.isNull(iU2) ? null : cursorT.getBlob(iU2);
                ((oc.a) this.f24856j).getClass();
                Bitmap bitmapA = oc.a.A(blob);
                if (!cursorT.isNull(iU3)) {
                    string = cursorT.getString(iU3);
                }
                arrayList.add(new DenyIconData(string2, bitmapA, string));
            }
            return arrayList;
        } finally {
            cursorT.close();
            l0VarY.Z();
        }
    }

    public final LinearLayout d() {
        switch (this.f24853e) {
            case 8:
                break;
            default:
                break;
        }
        return (LinearLayout) this.f24854h;
    }

    public final void g(String str, androidx.activity.result.j jVar) {
        if (str.length() == 0) {
            throw new IllegalArgumentException("method.length() == 0");
        }
        if (jVar != null && !gi.k.L(str)) {
            throw new IllegalArgumentException(android.support.v4.media.e.r("method ", str, " must not have a request body."));
        }
        if (jVar == null) {
            if (str.equals(HttpMethods.POST) || str.equals(HttpMethods.PUT) || str.equals(HttpMethods.PATCH) || str.equals("PROPPATCH") || str.equals("REPORT")) {
                throw new IllegalArgumentException(android.support.v4.media.e.r("method ", str, " must have a request body."));
            }
        }
        this.f24855i = str;
        this.f24857k = jVar;
    }

    public final void h(String str) {
        ((c4.c) this.f24856j).c(str);
    }

    public final void i(nn.p pVar) {
        if (pVar == null) {
            throw new NullPointerException("url == null");
        }
        this.f24854h = pVar;
    }

    @Override // u0.c
    public final void onCancel() {
        ((View) this.f24854h).clearAnimation();
        ((ViewGroup) this.f24855i).endViewTransition((View) this.f24854h);
        ((androidx.fragment.app.j) this.f24856j).a();
        if (x0.I(2)) {
            Log.v("FragmentManager", "Animation from operation " + ((u1) this.f24857k) + " has been cancelled.");
        }
    }

    @Override // dagger.hilt.android.internal.builders.ViewWithFragmentComponentBuilder
    public final ViewWithFragmentComponentBuilder view(View view) {
        this.f24858l = (View) Preconditions.checkNotNull(view);
        return this;
    }

    public /* synthetic */ h(Object obj, Object obj2, Object obj3, Object obj4, Object obj5, int i6) {
        this.f24853e = i6;
        this.f24858l = obj;
        this.f24854h = obj2;
        this.f24855i = obj3;
        this.f24856j = obj4;
        this.f24857k = obj5;
    }

    public /* synthetic */ h(Object obj, Object obj2, Object obj3, Object obj4, Object obj5, int i6, int i10) {
        this.f24853e = i6;
        this.f24854h = obj;
        this.f24855i = obj2;
        this.f24856j = obj3;
        this.f24857k = obj4;
        this.f24858l = obj5;
    }

    public h(IconDB iconDB) {
        int i6 = 0;
        this.f24853e = 0;
        this.f24856j = new oc.a();
        this.f24854h = iconDB;
        this.f24855i = new e(this, iconDB, i6);
        this.f24857k = new f(iconDB, i6);
        this.f24858l = new f(iconDB, 1);
    }

    public h() {
        this.f24853e = 12;
        this.f24858l = Collections.emptyMap();
        this.f24855i = HttpMethods.GET;
        this.f24856j = new c4.c(2);
    }

    public h(nn.y yVar) {
        Map linkedHashMap;
        this.f24853e = 12;
        this.f24858l = Collections.emptyMap();
        this.f24854h = yVar.f18512a;
        this.f24855i = yVar.f18513b;
        this.f24857k = yVar.f18515d;
        Map map = yVar.f18516e;
        if (map.isEmpty()) {
            linkedHashMap = Collections.emptyMap();
        } else {
            linkedHashMap = new LinkedHashMap(map);
        }
        this.f24858l = linkedHashMap;
        this.f24856j = yVar.f18514c.e();
    }

    public h(gl.t tVar, gl.k kVar, gl.i iVar, gl.l lVar) {
        this.f24853e = 7;
        this.f24854h = tVar;
        this.f24855i = kVar;
        this.f24856j = iVar;
        this.f24857k = lVar;
    }
}
