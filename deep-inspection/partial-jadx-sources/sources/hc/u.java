package hc;

import android.view.View;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.honeyspace.ui.common.iconview.DeepShortcutIconSupplier;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ h0 f13500e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ShortcutItem f13501h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f13502i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ fc.i f13503j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(h0 h0Var, ShortcutItem shortcutItem, View view, fc.i iVar, Continuation continuation) {
        super(2, continuation);
        this.f13500e = h0Var;
        this.f13501h = shortcutItem;
        this.f13502i = view;
        this.f13503j = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new u(this.f13500e, this.f13501h, this.f13502i, this.f13503j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        u uVar = (u) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        uVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        h0 h0Var = this.f13500e;
        fc.m mVar = (fc.m) h0Var.f13301h.K().getValue();
        if (mVar != null) {
            View view = this.f13502i;
            ShortcutKey.Companion companion = ShortcutKey.Companion;
            ShortcutItem shortcutItem = this.f13501h;
            ShortcutKey shortcutKey = companion.getShortcutKey(shortcutItem.getIntent(), shortcutItem.getUser());
            if (shortcutKey != null) {
                shortcutItem.getSupplier().setValue(new DeepShortcutIconSupplier(h0Var.f13300e.getContext(), shortcutKey, mVar.f11011i.getIconSize(), h0Var.f13305l, h0Var.f13304k, ViewExtensionKt.getViewScope(view), this.f13503j.b().getIcon().getValue(), view));
            }
        }
        return mm.n.f17980a;
    }
}
