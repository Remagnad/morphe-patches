package eb;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.honeyspace.ui.common.iconview.DeepShortcutIconSupplier;
import com.honeyspace.ui.common.iconview.IconView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class p2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ cb.k f9519e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f9520h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ r2 f9521i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p2(cb.k kVar, View view, r2 r2Var, Continuation continuation) {
        super(2, continuation);
        this.f9519e = kVar;
        this.f9520h = view;
        this.f9521i = r2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p2(this.f9519e, this.f9520h, this.f9521i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        p2 p2Var = (p2) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        p2Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ShortcutKey.Companion companion = ShortcutKey.Companion;
        cb.k kVar = this.f9519e;
        ShortcutKey shortcutKey = companion.getShortcutKey(kVar.f4433e.getIntent(), kVar.f4433e.getUser());
        if (shortcutKey != null) {
            MutableLiveData<x0.h> supplier = kVar.f4433e.getSupplier();
            View view = this.f9520h;
            Context context = view.getContext();
            gi.k.l(context, "context");
            r2 r2Var = this.f9521i;
            IconStyle iconStyle = r2Var.f9545e.I;
            int iconSize = iconStyle != null ? iconStyle.getIconSize() : 0;
            ShortcutDataSource shortcutDataSource = r2Var.f9547i;
            HoneySystemSource honeySystemSource = r2Var.f9548j;
            CoroutineScope viewScope = ViewExtensionKt.getViewScope(view);
            ShortcutItem shortcutItem = kVar.f4433e;
            supplier.setValue(new DeepShortcutIconSupplier(context, shortcutKey, iconSize, shortcutDataSource, honeySystemSource, viewScope, shortcutItem.getIcon().getValue(), null, 128, null));
            x0.h value = shortcutItem.getSupplier().getValue();
            Drawable drawable = value != null ? (Drawable) value.get() : null;
            ((IconView) view).setIcon(drawable);
            shortcutItem.getIcon().setValue(drawable);
        }
        return mm.n.f17980a;
    }
}
