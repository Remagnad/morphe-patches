package t4;

import android.content.SharedPreferences;
import android.net.Uri;
import com.android.launcher3.LauncherFacadeProviderID;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.PreferenceDataSource;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ LauncherFacadeProviderID f22750e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(LauncherFacadeProviderID launcherFacadeProviderID, Continuation continuation) {
        super(2, continuation);
        this.f22750e = launcherFacadeProviderID;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f22750e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f fVar = (f) create((CoroutineScope) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Uri uri = LauncherFacadeProviderID.f4812n;
        LauncherFacadeProviderID launcherFacadeProviderID = this.f22750e;
        if (launcherFacadeProviderID.b().f24216a.getInt("defaultScreen_HomeApps", -1) == -1) {
            PreferenceDataSource preferenceDataSource = (PreferenceDataSource) launcherFacadeProviderID.f4818l.getValue();
            k.k(preferenceDataSource, "null cannot be cast to non-null type com.honeyspace.ui.space.oneui.OneUiPreferenceDataSourceImpl");
            int iIntValue = ((xf.d) preferenceDataSource).getDefaultHomePage().getValue().intValue();
            LogTagBuildersKt.info(launcherFacadeProviderID, "LauncherFacadeProviderID initPreferences defaultHomePage = " + iIntValue);
            SharedPreferences.Editor editorEdit = launcherFacadeProviderID.b().f24216a.edit();
            editorEdit.putInt("defaultScreen_HomeApps", iIntValue);
            editorEdit.apply();
        }
        if (launcherFacadeProviderID.b().f24216a.getInt("numScreens_HomeApps", -1) == -1) {
            HoneyDataSource honeyDataSourceA = launcherFacadeProviderID.a();
            String type = HoneyType.HOME_SCREEN.getType();
            DisplayType displayType = DisplayType.MAIN;
            ItemGroupData honeyGroupData = honeyDataSourceA.getHoneyGroupData(type, -10, 0, displayType);
            ItemGroupData honeyGroupData2 = launcherFacadeProviderID.a().getHoneyGroupData(HoneyType.WORKSPACE.getType(), honeyGroupData != null ? honeyGroupData.getId() : 0, 0, displayType);
            List<ItemGroupData> honeyGroupData3 = launcherFacadeProviderID.a().getHoneyGroupData(HoneyType.PAGE.getType(), displayType);
            ArrayList arrayList = new ArrayList();
            for (Object obj2 : honeyGroupData3) {
                if (honeyGroupData2 != null && ((ItemGroupData) obj2).getContainerId() == honeyGroupData2.getId()) {
                    arrayList.add(obj2);
                }
            }
            LogTagBuildersKt.info(launcherFacadeProviderID, "LauncherFacadeProviderID initPreferences numScreens =  " + arrayList.size());
            v4.b bVarB = launcherFacadeProviderID.b();
            int size = arrayList.size();
            SharedPreferences.Editor editorEdit2 = bVarB.f24216a.edit();
            editorEdit2.putInt("numScreens_HomeApps", size);
            editorEdit2.apply();
        }
        return n.f17980a;
    }
}
