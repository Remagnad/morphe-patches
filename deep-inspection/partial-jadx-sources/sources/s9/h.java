package s9;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.ui.common.iconview.AppShortcutBadge;
import com.honeyspace.ui.common.iconview.AppShortcutBadgeCreator;
import com.honeyspace.ui.common.util.BitmapUtils;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ComponentName f22173e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f22174h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ u9.c f22175i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ i0 f22176j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(u9.c cVar, i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f22175i = cVar;
        this.f22176j = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f22175i, this.f22176j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:28:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:30:0x00a3 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:31:0x00a5 A[Catch: Exception -> 0x00c2, TryCatch #0 {Exception -> 0x00c2, blocks: (B:17:0x006f, B:20:0x0079, B:23:0x0086, B:25:0x008c, B:27:0x0097, B:31:0x00a5, B:34:0x00b2, B:36:0x00b8), top: B:53:0x006f }] */
    /* JADX WARN: Code duplicated, block: B:32:0x00af  */
    /* JADX WARN: Code duplicated, block: B:34:0x00b2 A[Catch: Exception -> 0x00c2, TryCatch #0 {Exception -> 0x00c2, blocks: (B:17:0x006f, B:20:0x0079, B:23:0x0086, B:25:0x008c, B:27:0x0097, B:31:0x00a5, B:34:0x00b2, B:36:0x00b8), top: B:53:0x006f }] */
    /* JADX WARN: Code duplicated, block: B:36:0x00b8 A[Catch: Exception -> 0x00c2, TRY_LEAVE, TryCatch #0 {Exception -> 0x00c2, blocks: (B:17:0x006f, B:20:0x0079, B:23:0x0086, B:25:0x008c, B:27:0x0097, B:31:0x00a5, B:34:0x00b2, B:36:0x00b8), top: B:53:0x006f }] */
    /* JADX WARN: Code duplicated, block: B:38:0x00c2  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ComponentName componentName;
        Drawable bitmapDrawable;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22174h;
        i0 i0Var = this.f22176j;
        u9.c cVar = this.f22175i;
        if (i6 == 0) {
            uh.a.l0(obj);
            String str = cVar.E;
            gi.k.j(str);
            String str2 = cVar.F;
            gi.k.j(str2);
            ComponentName componentName2 = new ComponentName(str, str2);
            g gVar = i0Var.f22181h;
            int i10 = cVar.G;
            boolean zD = i0Var.f22182i.d();
            this.f22173e = componentName2;
            this.f22174h = 1;
            Object objA = gVar.a(componentName2, i10, zD, this);
            if (objA == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = objA;
            componentName = componentName2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            componentName = this.f22173e;
            uh.a.l0(obj);
        }
        IconAndLabel iconAndLabel = (IconAndLabel) obj;
        w9.d dVar = i0Var.f22184k;
        ComponentKey componentKey = new ComponentKey(componentName, UserHandleWrapper.INSTANCE.getUserHandle(cVar.G));
        String strValueOf = null;
        Bitmap icon = iconAndLabel != null ? iconAndLabel.getIcon() : null;
        dVar.getClass();
        Context context = i0Var.f22180e;
        gi.k.m(context, "context");
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(null);
        try {
            AppShortcutBadge appShortcutBadgeCreate = AppShortcutBadgeCreator.INSTANCE.create(context, componentKey);
            if (appShortcutBadgeCreate == null) {
                if (icon != null) {
                    bitmapDrawable = new BitmapDrawable(context.getResources(), icon);
                } else {
                    bitmapDrawable = null;
                }
                if (bitmapDrawable != null) {
                    bitmapDrawable = null;
                } else if (w9.d.f(context, componentKey)) {
                    bitmapDrawable.setColorFilter(BitmapUtils.INSTANCE.getGrayFilter());
                }
            } else {
                BitmapDrawable bitmapDrawable2 = icon != null ? new BitmapDrawable(context.getResources(), icon) : null;
                if (bitmapDrawable2 == null) {
                    bitmapDrawable = null;
                } else {
                    if (w9.d.f(context, componentKey)) {
                        bitmapDrawable2.setColorFilter(BitmapUtils.INSTANCE.getGrayFilter());
                    }
                    if (icon != null) {
                        bitmapDrawable = appShortcutBadgeCreate.get(bitmapDrawable2, icon.getWidth());
                    } else {
                        bitmapDrawable = null;
                    }
                }
                if (bitmapDrawable == null) {
                    if (icon != null) {
                        bitmapDrawable = new BitmapDrawable(context.getResources(), icon);
                    } else {
                        bitmapDrawable = null;
                    }
                    if (bitmapDrawable != null) {
                        bitmapDrawable = null;
                    } else if (w9.d.f(context, componentKey)) {
                        bitmapDrawable.setColorFilter(BitmapUtils.INSTANCE.getGrayFilter());
                    }
                }
            }
        } catch (Exception unused) {
        }
        MutableStateFlow.setValue(bitmapDrawable);
        cVar.f23717k = MutableStateFlow;
        String str3 = cVar.f23710d;
        if (str3 != null) {
            if (str3.length() == 0) {
                strValueOf = String.valueOf(iconAndLabel != null ? iconAndLabel.getLabel() : null);
            } else {
                strValueOf = str3;
            }
        }
        cVar.f23710d = strValueOf;
        return mm.n.f17980a;
    }
}
