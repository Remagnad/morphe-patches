package nb;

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
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f18130e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ f f18131h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ b f18132i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ AppShortcutBadge f18133j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f18134k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(f fVar, b bVar, AppShortcutBadge appShortcutBadge, int i6, Continuation continuation) {
        super(2, continuation);
        this.f18131h = fVar;
        this.f18132i = bVar;
        this.f18133j = appShortcutBadge;
        this.f18134k = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f18131h, this.f18132i, this.f18133j, this.f18134k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Bitmap icon;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18130e;
        b bVar = this.f18132i;
        f fVar = this.f18131h;
        if (i6 == 0) {
            uh.a.l0(obj);
            IconSource iconSource = fVar.f18142m.getIconSource();
            IconItem iconItem = bVar.f18125e;
            gi.k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            ComponentKey component = ((AppItem) iconItem).getComponent();
            this.f18130e = 1;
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
        n nVar = n.f17980a;
        if (iconAndLabel != null && (icon = iconAndLabel.getIcon()) != null) {
            BitmapDrawable bitmapDrawable = new BitmapDrawable(fVar.f18137h.getContext().getResources(), icon);
            IconItem iconItem2 = bVar.f18125e;
            gi.k.k(iconItem2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            ((AppItem) iconItem2).getIcon().postValue(this.f18133j.get(bitmapDrawable, this.f18134k));
        }
        return nVar;
    }
}
