package ka;

import android.graphics.Point;
import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.FolderOption;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.OpenDexDockedFolderData;
import com.honeyspace.ui.common.entity.HoneyPot;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class z0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16432e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16433h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16433h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        z0 z0Var = new z0(this.f16433h, continuation);
        z0Var.f16432e = obj;
        return z0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((z0) create((OpenDexDockedFolderData) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        OpenDexDockedFolderData openDexDockedFolderData = (OpenDexDockedFolderData) this.f16432e;
        y1 y1Var = this.f16433h;
        HoneyScreen.Name currentHoneyScreen = y1Var.getHoneyScreenManager().getCurrentHoneyScreen();
        HoneyScreen.Name name = HoneyScreen.Name.APPS;
        mm.n nVar = mm.n.f17980a;
        if (currentHoneyScreen != name) {
            return nVar;
        }
        LogTagBuildersKt.info(y1Var, "openDockedFolder " + openDexDockedFolderData);
        FolderItem folderItem = openDexDockedFolderData.getFolderItem();
        Point location = openDexDockedFolderData.getLocation();
        Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this.f16433h, null, HoneyType.FOLDER.getType(), folderItem.getId(), uh.a.Q(ItemType.FOLDER.getValue(), new FolderOption(folderItem, AppScreen.Normal.INSTANCE, new androidx.datastore.preferences.protobuf.g(0), 7, null, false, false, 112, null)), 1, null);
        if (honeyCreateHoney$default == null) {
            LogTagBuildersKt.info(y1Var, "HoneyIcon is null...");
            throw new IllegalStateException("kotlin.Unit");
        }
        View view = honeyCreateHoney$default.getView();
        IconStyle value = folderItem.getStyle().getValue();
        int iconSize = value != null ? value.getIconSize() : 0;
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(iconSize, iconSize);
        view.setX(location.x);
        view.setY(location.y);
        view.setVisibility(4);
        ga.c cVar = y1Var.f16424v;
        if (cVar == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        cVar.f12091e.addView(view, layoutParams);
        view.post(new y0(view, 0));
        return nVar;
    }
}
