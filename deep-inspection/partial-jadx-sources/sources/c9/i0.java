package c9;

import android.content.Intent;
import android.net.Uri;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class i0 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Uri f4210g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Intent f4212i;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public List f4214k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public List f4215l;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f4204a = "";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f4205b = "";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f4206c = "";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f4207d = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4208e = -1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public String f4209f = "";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f4211h = 12;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f4213j = "";

    public i0() {
        nm.o oVar = nm.o.f18313e;
        this.f4214k = oVar;
        this.f4215l = oVar;
    }

    public final ArrayList a() {
        return this.f4207d;
    }

    public final String b() {
        return this.f4209f;
    }

    public int c() {
        return this.f4211h;
    }

    public String d() {
        return this.f4204a;
    }

    public final Intent e() {
        return this.f4212i;
    }

    public final boolean f() {
        return (d().length() == 0) && this.f4210g == null && this.f4207d.isEmpty();
    }

    public String g() {
        int length = d().length();
        int i6 = this.f4208e;
        return com.honeyspace.ui.common.parser.a.m(android.support.v4.media.e.s("[content=", length, " ", i6, " "), nm.m.M0(this.f4207d, ",", null, null, j8.j0.f15019p, 30), "]");
    }

    public final void h(int i6) {
        this.f4208e = i6;
    }

    public void i(String str) {
        gi.k.m(str, "<set-?>");
        this.f4204a = str;
    }

    public final void j(Intent intent) {
        this.f4212i = intent;
    }
}
