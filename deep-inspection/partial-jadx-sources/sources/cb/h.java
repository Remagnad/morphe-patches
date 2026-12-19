package cb;

import android.content.Context;
import android.graphics.Point;
import androidx.fragment.app.y;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.ui.common.model.FolderType;
import com.samsung.android.lib.episode.EternalContract;
import ha.z;

/* JADX INFO: loaded from: classes2.dex */
public final class h implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f4413e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final g f4414h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final FolderType f4415i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f4416j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f4417k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f4418l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final mm.j f4419m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f4420n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f4421o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f4422p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f4423q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final boolean f4424r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f4425s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final i f4426t;

    public h(Context context, int i6, g gVar, FolderType folderType, int i10, int i11) {
        i dVar;
        gi.k.m(context, "context");
        gi.k.m(gVar, EternalContract.EXTRA_DEVICE_TYPE);
        gi.k.m(folderType, "folderType");
        this.f4413e = context;
        this.f4414h = gVar;
        this.f4415i = folderType;
        this.f4416j = i10;
        this.f4417k = i11;
        this.f4418l = "FolderLayoutStyle";
        this.f4419m = gi.k.G(new z(i6, 2, this));
        this.f4420n = a().isLandscape();
        boolean z2 = false;
        this.f4421o = android.support.v4.media.e.i(context) == 1;
        int height = a().getHeight();
        this.f4422p = height;
        this.f4423q = a().getWidth();
        int i12 = (i6 == 3 || i6 == 4 || i6 == 5 || i6 == 6) ? height - a().getInsetsIgnoreCutout(context).bottom : a().getBaseScreenSize().y;
        int i13 = a().getBaseScreenSize().x;
        this.f4424r = gi.k.d(folderType, FolderType.PopupType.INSTANCE);
        this.f4425s = context.getResources().getConfiguration().hashCode();
        Point point = new Point(i10, i11);
        int iOrdinal = gVar.ordinal();
        if (iOrdinal != 0) {
            if (iOrdinal == 1) {
                dVar = new s(context, i13, i12);
            } else if (iOrdinal != 2) {
                if (iOrdinal != 3) {
                    if (iOrdinal != 4) {
                        throw new y();
                    }
                    dVar = i6 == 0 || i6 == 2 ? new s(context, i13, i12) : new d(1200, context, 800, 1);
                } else if (!(folderType instanceof FolderType.PopupType)) {
                    dVar = t5.f.v(4, point) ? new o(context, i13, i12) : new a(context, i13, i12);
                } else if (t5.f.v(4, point)) {
                    dVar = new p(context, i13, i12);
                } else {
                    if (point.x == 3 && point.y == 3) {
                        z2 = true;
                    }
                    dVar = z2 ? new r(context, i13, i12) : new p(context, i13, i12);
                }
            } else if (folderType instanceof FolderType.PopupType) {
                if (t5.f.v(4, point)) {
                    dVar = new c(context, i13, i12);
                } else {
                    if (point.x == 3 && point.y == 3) {
                        z2 = true;
                    }
                    dVar = z2 ? new f(context, i13, i12) : new e(context, i13, i12);
                }
            } else if (t5.f.v(4, point) || point.x > 4) {
                dVar = new b(context, i13, i12, point.x > 4);
            } else {
                dVar = new d(i13, context, i12, 0);
            }
        } else if (!(folderType instanceof FolderType.PopupType)) {
            dVar = t5.f.v(3, point) ? new d(i13, context, i12, 1) : new o(context, i13, i12);
        } else if (t5.f.v(3, point)) {
            dVar = new q(context, i13, i12);
        } else {
            if (point.x == 3 && point.y == 3) {
                z2 = true;
            }
            dVar = z2 ? new r(context, i13, i12) : new p(context, i13, i12);
        }
        this.f4426t = dVar;
    }

    public final WindowBounds a() {
        return (WindowBounds) this.f4419m.getValue();
    }

    public final boolean b(Context context, int i6, int i10, FolderType folderType, g gVar) {
        gi.k.m(context, "context");
        gi.k.m(folderType, "folderType");
        gi.k.m(gVar, EternalContract.EXTRA_DEVICE_TYPE);
        return (this.f4425s == context.getResources().getConfiguration().hashCode() && this.f4416j == i6 && this.f4417k == i10 && gi.k.d(this.f4415i, folderType) && this.f4414h == gVar) ? false : true;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f4418l;
    }
}
