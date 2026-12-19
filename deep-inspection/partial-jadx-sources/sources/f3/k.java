package f3;

import android.content.Context;
import android.content.Intent;
import f.u0;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10227a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10228b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final k3.e f10229c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final u0 f10230d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final List f10231e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f10232f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f10233g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Executor f10234h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Executor f10235i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Intent f10236j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f10237k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f10238l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Set f10239m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Callable f10240n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final List f10241o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final List f10242p;

    public k(Context context, String str, qh.a aVar, u0 u0Var, ArrayList arrayList, boolean z2, int i6, Executor executor, Executor executor2, boolean z3, boolean z9, LinkedHashSet linkedHashSet, ArrayList arrayList2, ArrayList arrayList3) {
        gi.k.m(context, "context");
        gi.k.m(u0Var, "migrationContainer");
        com.honeyspace.ui.common.parser.a.u(i6, "journalMode");
        gi.k.m(arrayList2, "typeConverters");
        gi.k.m(arrayList3, "autoMigrationSpecs");
        this.f10227a = context;
        this.f10228b = str;
        this.f10229c = aVar;
        this.f10230d = u0Var;
        this.f10231e = arrayList;
        this.f10232f = z2;
        this.f10233g = i6;
        this.f10234h = executor;
        this.f10235i = executor2;
        this.f10236j = null;
        this.f10237k = z3;
        this.f10238l = z9;
        this.f10239m = linkedHashSet;
        this.f10240n = null;
        this.f10241o = arrayList2;
        this.f10242p = arrayList3;
    }

    public final boolean a(int i6, int i10) {
        Set set;
        if ((i6 > i10) && this.f10238l) {
            return false;
        }
        return this.f10237k && ((set = this.f10239m) == null || !set.contains(Integer.valueOf(i6)));
    }
}
