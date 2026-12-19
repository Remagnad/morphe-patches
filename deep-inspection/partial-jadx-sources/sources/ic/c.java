package ic;

import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.graphics.Point;
import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o f14216e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(o oVar, Continuation continuation) {
        super(2, continuation);
        this.f14216e = oVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c(this.f14216e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c cVar = (c) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        cVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        HotseatCellLayout hotseatCellLayout;
        View childWithRank;
        boolean z2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        o oVar = this.f14216e;
        oVar.getClass();
        LogTagBuildersKt.info(oVar, "dropAnimation start()");
        AnimatorSet animatorSet = new AnimatorSet();
        d dVar = oVar.w;
        if (dVar != null) {
            int i6 = 0;
            for (Object obj2 : dVar.f14217a) {
                int i10 = i6 + 1;
                if (i6 < 0) {
                    uh.a.k0();
                    throw null;
                }
                int cellX = dVar.f14219c + i6;
                if (i6 < dVar.f14218b && (childWithRank = (hotseatCellLayout = oVar.f14263h).getChildWithRank(cellX)) != null) {
                    ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(1.0f, 0.0f);
                    IconView iconView = childWithRank instanceof IconView ? (IconView) childWithRank : null;
                    if (hotseatCellLayout.isRtl()) {
                        cellX = (hotseatCellLayout.getCellX() - cellX) - 1;
                    }
                    int cellWidth = hotseatCellLayout.getCellWidth() * cellX;
                    int cellWidth2 = hotseatCellLayout.getCellWidth() + cellWidth;
                    if (iconView != null) {
                        z2 = iconView.getIconStyle().getOrientation() == 1;
                        if (z2) {
                            cellWidth += iconView.getIconStyle().getIconPadding().x;
                        }
                    } else {
                        z2 = false;
                    }
                    Point point = (!z2 || hotseatCellLayout.getChildCount() == 1) ? new Point((cellWidth + cellWidth2) / 2, (int) (hotseatCellLayout.getHeight() / 2.0f)) : new Point(cellWidth, (int) (hotseatCellLayout.getHeight() / 2.0f));
                    float left = dVar.f14220d - (hotseatCellLayout.getLeft() + point.x);
                    float top = dVar.f14221e - (hotseatCellLayout.getTop() + point.y);
                    childWithRank.setVisibility(0);
                    valueAnimatorOfFloat.addUpdateListener(new b(childWithRank, left, top, 0));
                    animatorSet.playTogether(valueAnimatorOfFloat);
                }
                i6 = i10;
            }
            animatorSet.addListener(new m6.s(10, oVar));
            animatorSet.start();
        }
        oVar.w = null;
        return mm.n.f17980a;
    }
}
