package gf;

import android.util.Size;
import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandCellPreview;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f12156e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ListExpandCellPreview f12157h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f12158i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(ListExpandCellPreview listExpandCellPreview, View view, Continuation continuation) {
        super(2, continuation);
        this.f12157h = listExpandCellPreview;
        this.f12158i = view;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k kVar = new k(this.f12157h, this.f12158i, continuation);
        kVar.f12156e = obj;
        return kVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        k kVar = (k) create((Size) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        kVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Size size = (Size) this.f12156e;
        ListExpandCellPreview listExpandCellPreview = this.f12157h;
        StringBuilder sbS = android.support.v4.media.e.s("setPreviewLayoutParam - spanX: ", listExpandCellPreview.getSpanX(), ", spanY: ", listExpandCellPreview.getSpanY(), ", ");
        sbS.append(size);
        LogTagBuildersKt.info(listExpandCellPreview, sbS.toString());
        listExpandCellPreview.f7400n = size.getHeight();
        this.f12158i.setLayoutParams(new FrameLayout.LayoutParams(size.getWidth(), listExpandCellPreview.f7400n, 17));
        return mm.n.f17980a;
    }
}
