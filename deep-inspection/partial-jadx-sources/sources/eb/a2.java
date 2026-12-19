package eb;

import android.view.View;
import com.honeyspace.sdk.quickoption.DragListener;
import com.honeyspace.sdk.source.entity.IconItem;

/* JADX INFO: loaded from: classes2.dex */
public final class a2 extends kotlin.jvm.internal.k implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ m2 f9272e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a2(m2 m2Var) {
        super(3);
        this.f9272e = m2Var;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        IconItem iconItem = (IconItem) obj;
        View view = (View) obj2;
        int iIntValue = ((Number) obj3).intValue();
        gi.k.m(iconItem, "iconItem");
        gi.k.m(view, "view");
        DragListener.DefaultImpls.startDrag$default(this.f9272e, iconItem, view, iIntValue, null, 8, null);
        return mm.n.f17980a;
    }
}
