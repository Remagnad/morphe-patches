package of;

import android.graphics.Point;
import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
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
public final class j4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19126e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19127h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19127h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j4 j4Var = new j4(this.f19127h, continuation);
        j4Var.f19126e = obj;
        return j4Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j4) create((OpenDexDockedFolderData) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        OpenDexDockedFolderData openDexDockedFolderData = (OpenDexDockedFolderData) this.f19126e;
        b5 b5Var = this.f19127h;
        HoneyScreen.Name currentHoneyScreen = b5Var.getHoneyScreenManager().getCurrentHoneyScreen();
        HoneyScreen.Name name = HoneyScreen.Name.HOME;
        mm.n nVar = mm.n.f17980a;
        if (currentHoneyScreen != name) {
            return nVar;
        }
        LogTagBuildersKt.info(b5Var, "openDockedFolder " + openDexDockedFolderData);
        FolderItem folderItem = openDexDockedFolderData.getFolderItem();
        Point location = openDexDockedFolderData.getLocation();
        Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this.f19127h, null, HoneyType.FOLDER.getType(), folderItem.getId(), uh.a.Q(ItemType.FOLDER.getValue(), new FolderOption(folderItem, HomeScreen.Normal.INSTANCE, new androidx.datastore.preferences.protobuf.g(1), 7, null, false, false, 112, null)), 1, null);
        if (honeyCreateHoney$default == null) {
            LogTagBuildersKt.info(b5Var, "HoneyIcon is null...");
            throw new IllegalStateException("kotlin.Unit");
        }
        View view = honeyCreateHoney$default.getView();
        IconStyle value = folderItem.getStyle().getValue();
        int iconSize = value != null ? value.getIconSize() : 0;
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(iconSize, iconSize);
        view.setX(location.x);
        view.setY(location.y);
        view.setVisibility(4);
        kf.m mVar = b5Var.J;
        if (mVar == null) {
            gi.k.Z("workspaceBinding");
            throw null;
        }
        mVar.f16527l.addView(view, layoutParams);
        view.post(new ka.y0(view, 3));
        return nVar;
    }
}
