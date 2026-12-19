package ic;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.graphics.drawable.Drawable;
import android.os.UserHandle;
import android.view.DragEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.quickoption.DragItemInfo;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public DragItemInfo f14257e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f14258h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ DragEvent f14259i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ o f14260j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ IconView f14261k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(DragEvent dragEvent, o oVar, IconView iconView, Continuation continuation) {
        super(2, continuation);
        this.f14259i = dragEvent;
        this.f14260j = oVar;
        this.f14261k = iconView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f14259i, this.f14260j, this.f14261k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws PackageManager.NameNotFoundException {
        DragItemInfo dragItemInfo;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14258h;
        DragEvent dragEvent = this.f14259i;
        o oVar = this.f14260j;
        if (i6 == 0) {
            uh.a.l0(obj);
            DragItemInfo dragItemInfo2 = new DragItemInfo(dragEvent);
            this.f14257e = dragItemInfo2;
            this.f14258h = 1;
            oVar.getClass();
            ComponentName componentName = dragItemInfo2.getComponentName();
            IconItemDataCreator iconItemDataCreator = (IconItemDataCreator) oVar.f14279y.getValue();
            int id2 = dragItemInfo2.getId();
            UserHandle userHandleForUid = UserHandle.getUserHandleForUid(dragItemInfo2.getUserId());
            gi.k.l(userHandleForUid, "getUserHandleForUid(info.userId)");
            Object objCreateAppItem$default = IconItemDataCreator.createAppItem$default(iconItemDataCreator, id2, new ComponentKey(componentName, userHandleForUid), (IconStyle) null, false, (Continuation) this, 12, (Object) null);
            if (objCreateAppItem$default == coroutine_suspended) {
                return coroutine_suspended;
            }
            dragItemInfo = dragItemInfo2;
            obj = objCreateAppItem$default;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            dragItemInfo = this.f14257e;
            uh.a.l0(obj);
        }
        int iconSize = dragItemInfo.getIconSize();
        ComponentName componentName2 = dragItemInfo.getComponentName();
        int[] iArr = new int[2];
        Object parent = oVar.f14263h.getParent();
        gi.k.k(parent, "null cannot be cast to non-null type android.view.View");
        ((View) parent).getLocationOnScreen(iArr);
        Context context = oVar.f14262e;
        ActivityInfo activityInfo = context.getPackageManager().getActivityInfo(componentName2, 0);
        gi.k.l(activityInfo, "componentName.let {\n    …vityInfo(it, 0)\n        }");
        Drawable drawableLoadIcon = activityInfo.loadIcon(context.getPackageManager());
        HotseatCellLayout hotseatCellLayout = oVar.f14263h;
        ImageView imageViewCreateDropView = hotseatCellLayout.createDropView(drawableLoadIcon, dragEvent, iconSize, iArr);
        View rootView = hotseatCellLayout.getRootView();
        gi.k.l(rootView, "hotseatCellLayout.rootView");
        ViewExtensionKt.addView(rootView, imageViewCreateDropView, new ViewGroup.LayoutParams(iconSize, iconSize));
        ArrayList arrayList = new ArrayList();
        arrayList.add((IconItem) obj);
        oVar.g(this.f14261k, arrayList, uh.a.O(imageViewCreateDropView), true);
        return mm.n.f17980a;
    }
}
