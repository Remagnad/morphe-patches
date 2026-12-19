package ce;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.ui.common.iconview.AppShortcutBadge;
import com.honeyspace.ui.common.iconview.AppShortcutBadgeCreator;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4558e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f4559h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ j f4560i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ComponentKey f4561j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Task.TaskKey f4562k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(j jVar, ComponentKey componentKey, Task.TaskKey taskKey, Continuation continuation) {
        super(2, continuation);
        this.f4560i = jVar;
        this.f4561j = componentKey;
        this.f4562k = taskKey;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e eVar = new e(this.f4560i, this.f4561j, this.f4562k, continuation);
        eVar.f4559h = obj;
        return eVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:28:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:36:0x00f3  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        Bitmap icon;
        CharSequence label;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f4558e;
        ComponentKey componentKey = this.f4561j;
        j jVar = this.f4560i;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f4559h;
            IconSource iconSource = jVar.f4589i.getIconSource();
            this.f4559h = coroutineScope2;
            this.f4558e = 1;
            Object appIconAndLabel = iconSource.getAppIconAndLabel(componentKey, this);
            if (appIconAndLabel == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
            obj = appIconAndLabel;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            coroutineScope = (CoroutineScope) this.f4559h;
            uh.a.l0(obj);
        }
        IconAndLabel iconAndLabel = (IconAndLabel) obj;
        LogTagBuildersKt.info(jVar, "Request icon and label, id=" + this.f4562k.f4893id + ", iconAndLabel: " + iconAndLabel + ", componentKey: " + componentKey);
        Drawable bitmapDrawable = null;
        if ((iconAndLabel != null ? iconAndLabel.getIcon() : null) == null) {
            LogTagBuildersKt.warn(jVar, "failed to get iconAndLabel: " + iconAndLabel + ", componentKey: " + componentKey);
        }
        LiveIconSupplier.Companion companion = LiveIconSupplier.Companion;
        if (!((Boolean) companion.isAttachable().invoke(componentKey)).booleanValue()) {
            coroutineScope = null;
        }
        if (coroutineScope != null) {
            Bitmap icon2 = companion.getIcon(jVar.f4587e, componentKey);
            if (icon2 != null) {
                Resources resources = jVar.f4587e.getResources();
                gi.k.l(resources, "context.resources");
                bitmapDrawable = new BitmapDrawable(resources, icon2);
            }
            if (bitmapDrawable == null) {
                if (iconAndLabel != null) {
                    bitmapDrawable = (BitmapDrawable) jVar.f4592l.getValue();
                } else {
                    bitmapDrawable = (BitmapDrawable) jVar.f4592l.getValue();
                }
            }
        } else if (iconAndLabel != null || (icon = iconAndLabel.getIcon()) == null) {
            bitmapDrawable = (BitmapDrawable) jVar.f4592l.getValue();
        } else {
            Bitmap bitmapT = t5.f.t(icon);
            Context context = jVar.f4587e;
            int iconSize = jVar.f4590j.getRecent().getValue().getIconSize();
            gi.k.m(context, "context");
            gi.k.m(componentKey, "componentKey");
            AppShortcutBadge appShortcutBadgeCreate = AppShortcutBadgeCreator.INSTANCE.create(context, componentKey);
            if (appShortcutBadgeCreate == null || (bitmapDrawable = appShortcutBadgeCreate.get(bitmapT, iconSize)) == null) {
                bitmapDrawable = new BitmapDrawable(context.getResources(), bitmapT);
            }
        }
        if (iconAndLabel == null || (label = iconAndLabel.getLabel()) == null) {
            label = "";
        }
        return new mm.f(bitmapDrawable, label);
    }
}
