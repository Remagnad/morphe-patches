package qe;

import android.graphics.Point;
import android.view.View;
import android.view.ViewConfiguration;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.log.LogTag;
import dagger.hilt.EntryPoints;
import gl.t;

/* JADX INFO: loaded from: classes2.dex */
public final class p implements m, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RecyclerView f20913e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final um.a f20914h;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f20920n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public View f20921o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f20922p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final k f20923q;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final sf.g f20926t;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f20915i = "TouchControllerImpl";

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Point f20916j = new Point();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Point f20917k = new Point();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Point f20918l = new Point();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Point f20919m = new Point();

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f20924r = 1;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f20925s = -1;

    public p(ie.f fVar, ie.e eVar) {
        this.f20913e = fVar;
        this.f20914h = eVar;
        this.f20922p = ViewConfiguration.get(fVar.getContext()).getScaledTouchSlop();
        this.f20923q = new k(fVar, this);
        Object obj = EntryPoints.get(fVar.getContext().getApplicationContext(), re.c.class);
        gi.k.l(obj, "get(\n            recycle…int::class.java\n        )");
        this.f20926t = (sf.g) ((t) ((re.c) obj)).S0.get();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f20915i;
    }
}
