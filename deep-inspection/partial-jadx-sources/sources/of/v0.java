package of;

import android.graphics.Rect;
import com.samsung.android.gtscell.data.FieldName;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class v0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f19301a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f19302b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f19303c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final w0 f19304d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Rect f19305e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int[] f19306f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int[] f19307g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int[] f19308h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int[] f19309i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f19310j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f19311k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final u0 f19312l;

    public v0(ArrayList arrayList, w0 w0Var, int i6, int i10) {
        gi.k.m(arrayList, FieldName.ITEMS);
        this.f19301a = i6;
        this.f19302b = i10;
        this.f19305e = new Rect();
        this.f19306f = new int[i10];
        this.f19307g = new int[i10];
        this.f19308h = new int[i6];
        this.f19309i = new int[i6];
        this.f19312l = new u0(this);
        Object objClone = arrayList.clone();
        gi.k.k(objClone, "null cannot be cast to non-null type java.util.ArrayList<com.honeyspace.ui.honeypots.workspace.domain.model.WorkspaceItem>{ kotlin.collections.TypeAliasesKt.ArrayList<com.honeyspace.ui.honeypots.workspace.domain.model.WorkspaceItem> }");
        this.f19303c = (ArrayList) objClone;
        this.f19304d = w0Var;
        a();
    }

    public final void a() {
        for (int i6 = 0; i6 < this.f19301a; i6++) {
            this.f19308h[i6] = -1;
            this.f19309i[i6] = -1;
        }
        for (int i10 = 0; i10 < this.f19302b; i10++) {
            this.f19306f[i10] = -1;
            this.f19307g[i10] = -1;
        }
        this.f19310j = 15;
        this.f19311k = true;
    }
}
