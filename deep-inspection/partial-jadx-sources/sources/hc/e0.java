package hc;

import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.iconview.AppShortcutBadge;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13252e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h0 f13253h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ fc.i f13254i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ AppShortcutBadge f13255j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f13256k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(h0 h0Var, fc.i iVar, AppShortcutBadge appShortcutBadge, int i6, Continuation continuation) {
        super(2, continuation);
        this.f13253h = h0Var;
        this.f13254i = iVar;
        this.f13255j = appShortcutBadge;
        this.f13256k = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e0(this.f13253h, this.f13254i, this.f13255j, this.f13256k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Bitmap icon;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13252e;
        fc.i iVar = this.f13254i;
        h0 h0Var = this.f13253h;
        if (i6 == 0) {
            uh.a.l0(obj);
            IconSource iconSource = h0Var.f13304k.getIconSource();
            IconItem iconItemB = iVar.b();
            gi.k.k(iconItemB, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            ComponentKey component = ((AppItem) iconItemB).getComponent();
            this.f13252e = 1;
            obj = iconSource.getAppIconAndLabel(component, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        IconAndLabel iconAndLabel = (IconAndLabel) obj;
        mm.n nVar = mm.n.f17980a;
        if (iconAndLabel != null && (icon = iconAndLabel.getIcon()) != null) {
            iVar.b().getIcon().postValue(this.f13255j.get(new BitmapDrawable(h0Var.f13300e.getContext().getResources(), icon), this.f13256k));
        }
        return nVar;
    }
}
