package c9;

import android.content.ComponentName;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class w0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f4268a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f4269b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f4270c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f4271d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f4272e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public String f4273f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f4274g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f4275h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Drawable f4276i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ComponentName f4277j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Intent f4278k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Intent f4279l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public um.a f4280m;

    public w0(String str, String str2) {
        gi.k.m(str, "informantKey");
        gi.k.m(str2, "query");
        this.f4268a = str;
        this.f4269b = str2;
        this.f4270c = "";
        this.f4271d = -1;
        this.f4272e = new ArrayList();
        this.f4273f = "";
        this.f4274g = "";
    }

    public final String a() {
        return this.f4274g;
    }

    public final ArrayList b() {
        return this.f4272e;
    }

    public final ComponentName c() {
        return this.f4277j;
    }

    public final String d() {
        return this.f4273f;
    }

    public final String e() {
        return this.f4269b;
    }

    public final String f() {
        return this.f4268a + "_" + this.f4270c;
    }

    public final String g() {
        String str = this.f4270c;
        int length = this.f4269b.length();
        int i6 = this.f4271d;
        String strM0 = nm.m.M0(this.f4272e, null, null, null, j8.j0.f15020q, 31);
        StringBuilder sb2 = new StringBuilder("result=");
        android.support.v4.media.e.A(sb2, this.f4268a, " ", str, " for ql=");
        i4.e.u(sb2, length, " ", i6, " ");
        sb2.append(strM0);
        return sb2.toString();
    }

    public final void h(String str) {
        gi.k.m(str, "<set-?>");
        this.f4274g = str;
    }

    public final void i(int i6) {
        this.f4271d = i6;
    }

    public final void j(Drawable drawable) {
        this.f4276i = drawable;
    }

    public final void k(String str) {
        this.f4275h = str;
    }

    public final void l(ComponentName componentName) {
        this.f4277j = componentName;
    }

    public final void m(Intent intent) {
        this.f4279l = intent;
    }

    public final void n(String str) {
        gi.k.m(str, "<set-?>");
        this.f4273f = str;
    }

    public final void o(String str) {
        gi.k.m(str, "<set-?>");
        this.f4269b = str;
    }

    public final void p(Intent intent) {
        this.f4278k = intent;
    }
}
