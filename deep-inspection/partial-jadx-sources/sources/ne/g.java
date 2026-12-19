package ne;

import androidx.dynamicanimation.animation.q;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.x1;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import gi.k;
import mm.j;
import xd.z;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends a implements LogTag {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f18211j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final j f18212k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(RecyclerView recyclerView) {
        super(recyclerView);
        k.m(recyclerView, "view");
        this.f18211j = "StackSnapScrollHelper";
        this.f18212k = k.G(new b(recyclerView, 1));
        c6.a aVar = this.f18175i;
        Object obj = aVar.f4108c;
        ((f) obj).w = true;
        Object obj2 = aVar.f4109d;
        ((f) obj2).w = true;
        ((f) obj).f18209x = true;
        ((f) obj2).f18209x = true;
    }

    @Override // ne.a
    public final void a() {
        c6.a aVar = this.f18175i;
        if (aVar.a()) {
            int i6 = ((f) aVar.f4108c).f18188b;
            RecyclerView recyclerView = this.f18173e;
            recyclerView.scrollBy(i6 - recyclerView.computeHorizontalScrollOffset(), 0);
        }
    }

    @Override // ne.a
    public final boolean b(int i6, int i10) {
        q qVar;
        RecyclerView recyclerView = this.f18173e;
        if (recyclerView.getChildCount() == 0) {
            LogTagBuildersKt.info(this, "return false : childCount 0");
            return false;
        }
        int iComputeHorizontalScrollOffset = recyclerView.computeHorizontalScrollOffset();
        int iWidth = (int) ((RecentStyler) this.f18212k.getValue()).getRecent().getValue().getTaskViewCoordinate().width();
        x1 layoutManager = recyclerView.getLayoutManager();
        int iD = layoutManager != null ? layoutManager.D() : 0;
        float f10 = iWidth == 0 ? 0.0f : (iD - 1) - (iComputeHorizontalScrollOffset / iWidth);
        float f11 = i6;
        re.b bVar = re.b.f21652f;
        if (bVar == null) {
            k.Z("instance");
            throw null;
        }
        int i11 = (iD - 1) * iWidth;
        int iK = k9.c.k(((iD - 1) - c(f10, (int) (f11 / bVar.f21653a))) * iWidth, 0, i11);
        int iComputeHorizontalScrollOffset2 = recyclerView.computeHorizontalScrollOffset();
        c6.a aVar = this.f18175i;
        aVar.getClass();
        aVar.b(iComputeHorizontalScrollOffset2, 0, i6, i10, i11, 0, new z(1));
        f fVar = (f) aVar.f4108c;
        fVar.f18189c = iK;
        if (fVar.f18200n == 3 && (qVar = fVar.f18208v) != null) {
            qVar.k(iK);
        }
        fVar.f18196j = fVar.f18189c - fVar.f18187a;
        fVar.f18197k = false;
        recyclerView.invalidate();
        return true;
    }

    @Override // ne.a
    public final int c(float f10, int i6) {
        int iM0 = tm.a.m0(f10);
        if (Math.abs(i6) < 1000) {
            return iM0;
        }
        int iAbs = (i6 > 0 ? (Math.abs(i6) - 1000) / 2300 : (Math.abs(i6) - 1000) / 2600) + 1;
        if (i6 > 0) {
            iAbs = -iAbs;
        }
        return iM0 + iAbs;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f18211j;
    }
}
