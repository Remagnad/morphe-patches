package ff;

import android.graphics.Point;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11213e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ d f11214h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(d dVar, int i6) {
        super(0);
        this.f11213e = i6;
        this.f11214h = dVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f11213e;
        d dVar = this.f11214h;
        switch (i6) {
            case 0:
                return Integer.valueOf(dVar.f11216b ? dVar.f11217c.getTaskbarHeight(dVar.f11215a) : dVar.a().getInsets().bottom);
            case 1:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(dVar.f11215a), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(dVar.f11215a);
            default:
                int i10 = dVar.f11221g;
                a aVar = dVar.f11223i;
                int i11 = aVar.f11188e;
                return new Point(i10 - (aVar.G * 2), ((((dVar.f11220f - aVar.H) - aVar.I) - ((Number) aVar.f11212d.getValue()).intValue()) - aVar.J) - aVar.K);
        }
    }
}
