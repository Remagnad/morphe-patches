package eb;

import android.view.View;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.IconItem;

/* JADX INFO: loaded from: classes2.dex */
public final class b2 extends kotlin.jvm.internal.k implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9289e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f9290h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b2(int i6, Object obj) {
        super(3);
        this.f9289e = i6;
        this.f9290h = obj;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f9289e;
        Object obj4 = this.f9290h;
        switch (i6) {
            case 0:
                View view = (View) obj;
                IconItem iconItem = (IconItem) obj2;
                PopupAnchorInfo popupAnchorInfo = (PopupAnchorInfo) obj3;
                gi.k.m(view, "view");
                gi.k.m(iconItem, ParserConstants.TAG_ITEM);
                gi.k.m(popupAnchorInfo, "info");
                m2 m2Var = (m2) obj4;
                m2.a(m2Var, view, iconItem, popupAnchorInfo, m2Var);
                return Boolean.TRUE;
            case 1:
                View view2 = (View) obj;
                IconItem iconItem2 = (IconItem) obj2;
                int iIntValue = ((Number) obj3).intValue();
                gi.k.m(view2, "v");
                gi.k.m(iconItem2, ParserConstants.TAG_ITEM);
                ((r2) obj4).f9545e.e1(iIntValue, view2, iconItem2);
                return nVar;
            default:
                int iIntValue2 = ((Number) obj).intValue();
                boolean zBooleanValue = ((Boolean) obj2).booleanValue();
                um.a aVar = (um.a) obj3;
                if (aVar != null) {
                    ((kf.m) obj4).f16525j.addCallbackOnEndTransitionCancellable(aVar);
                }
                if (zBooleanValue) {
                    ((kf.m) obj4).f16525j.setCurrentPageCallback();
                }
                ((kf.m) obj4).f16525j.snapToPage(iIntValue2);
                return nVar;
        }
    }
}
