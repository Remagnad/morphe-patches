package pf;

import android.content.ComponentName;
import android.content.ContentValues;
import android.content.Intent;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.model.StatusLoggingHelper;
import java.net.URISyntaxException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f20104e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k f20105h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(k kVar, Continuation continuation) {
        super(2, continuation);
        this.f20105h = kVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i iVar = new i(this.f20105h, continuation);
        iVar.f20104e = obj;
        return iVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i iVar = (i) create((LocalDateTime) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        iVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:134:0x01a5 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:147:0x0218 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:52:0x019d  */
    /* JADX WARN: Code duplicated, block: B:58:0x01bb  */
    /* JADX WARN: Code duplicated, block: B:63:0x01c9  */
    /* JADX WARN: Code duplicated, block: B:66:0x0202  */
    /* JADX WARN: Code duplicated, block: B:68:0x020e  */
    /* JADX WARN: Code duplicated, block: B:69:0x0210  */
    /* JADX WARN: Code duplicated, block: B:71:0x0213  */
    /* JADX WARN: Code duplicated, block: B:75:0x023e  */
    /* JADX WARN: Code duplicated, block: B:76:0x0240  */
    /* JADX WARN: Code duplicated, block: B:78:0x0243  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        int iIntValue;
        int iIntValue2;
        List<ItemData> list;
        Intent uri;
        int i6;
        StringBuilder sb2;
        String string;
        boolean z2;
        boolean z3;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        LocalDateTime localDateTime = (LocalDateTime) this.f20104e;
        if (localDateTime != null) {
            String strValueOf = String.valueOf(localDateTime);
            k kVar = this.f20105h;
            LogTagBuildersKt.info(kVar, strValueOf);
            k.f(kVar, SALogging.Constants.Status.MINUS_ONE_PAGE, kVar.f20138i.getMediaPage().getValue().booleanValue() ? 1 : 0, null, 4);
            CommonSettingsDataSource commonSettingsDataSource = kVar.f20138i;
            k.f(kVar, SALogging.Constants.Status.MINUS_ONE_PAGE_ON_OFF, commonSettingsDataSource.getMediaPage().getValue().booleanValue() ? gi.k.d(commonSettingsDataSource.getMediaPageContents().getValue(), "com.google.android.googlequicksearchbox") ? 2 : 3 : 0, null, 4);
            DeviceStatusSource deviceStatusSource = kVar.f20139j;
            boolean zIsCoverState$default = DeviceStatusSource.DefaultImpls.isCoverState$default(deviceStatusSource, false, 1, null);
            PreferenceDataSource preferenceDataSource = kVar.f20140k;
            if (zIsCoverState$default) {
                StateFlow<Integer> defaultCoverHomePage = preferenceDataSource.getDefaultCoverHomePage();
                gi.k.j(defaultCoverHomePage);
                iIntValue = defaultCoverHomePage.getValue().intValue();
            } else {
                iIntValue = preferenceDataSource.getDefaultHomePage().getValue().intValue();
            }
            k.f(kVar, SALogging.Constants.Status.DEFAULT_PAGE_INDEX, 0, String.valueOf(iIntValue), 2);
            DisplayType currentDisplay = deviceStatusSource.getCurrentDisplay();
            StatusLoggingHelper statusLoggingHelper = kVar.f20142m;
            ContentValues folderData = statusLoggingHelper.getFolderData(true, currentDisplay);
            if (folderData != null) {
                String asString = folderData.getAsString(StatusLoggingHelper.FOLDER_CHILDREN_COUNT);
                gi.k.l(asString, "getAsString(StatusLoggin…er.FOLDER_CHILDREN_COUNT)");
                k.f(kVar, SALogging.Constants.Status.HOME_FOLDER_APP_COUNT, 0, asString, 2);
                String asString2 = folderData.getAsString(StatusLoggingHelper.FOLDER_COLOR);
                gi.k.l(asString2, "getAsString(StatusLoggingHelper.FOLDER_COLOR)");
                k.f(kVar, SALogging.Constants.Status.HOME_FOLDER_COLOR, 0, asString2, 2);
                String asString3 = folderData.getAsString(StatusLoggingHelper.FOLDER_COUNT);
                gi.k.l(asString3, "getAsString(StatusLoggingHelper.FOLDER_COUNT)");
                k.f(kVar, SALogging.Constants.Status.HOME_FOLDER_COUNT, 0, asString3, 2);
                String asString4 = folderData.getAsString(StatusLoggingHelper.FOLDER_CHILDREN_DETAIL);
                gi.k.l(asString4, "getAsString(StatusLoggin…r.FOLDER_CHILDREN_DETAIL)");
                k.f(kVar, SALogging.Constants.Status.HOME_FOLDER_APP_LIST, 0, asString4, 2);
                String asString5 = folderData.getAsString(StatusLoggingHelper.FOLDER_USE_TITLE);
                gi.k.l(asString5, "getAsString(StatusLoggingHelper.FOLDER_USE_TITLE)");
                k.f(kVar, SALogging.Constants.Status.HOME_FOLDER_CUSTOM_NAME, 0, asString5, 2);
            }
            if (DeviceStatusSource.DefaultImpls.isCoverState$default(deviceStatusSource, false, 1, null)) {
                StateFlow<Integer> defaultCoverHomePage2 = preferenceDataSource.getDefaultCoverHomePage();
                gi.k.j(defaultCoverHomePage2);
                iIntValue2 = defaultCoverHomePage2.getValue().intValue();
            } else {
                iIntValue2 = preferenceDataSource.getDefaultHomePage().getValue().intValue();
            }
            int workspacePageIdByRank$default = StatusLoggingHelper.getWorkspacePageIdByRank$default(statusLoggingHelper, iIntValue2, null, 2, null);
            DisplayType displayType = DisplayType.MAIN;
            ArrayList arrayList = new ArrayList();
            List<ItemData> items = statusLoggingHelper.getItems(HoneyType.WORKSPACE.getType(), displayType);
            List<ItemData> items2 = statusLoggingHelper.getItems(HoneyType.HOTSEAT.getType(), displayType);
            if (items.isEmpty() && items2.isEmpty()) {
                list = nm.o.f18313e;
            } else {
                arrayList.addAll(items);
                arrayList.addAll(items2);
                list = arrayList;
            }
            StringBuilder sb3 = new StringBuilder();
            StringBuilder sb4 = new StringBuilder();
            for (ItemData itemData : list) {
                if (itemData.getType() == ItemType.PAIR_APPS || itemData.getType() == ItemType.DEEP_SHORTCUT || itemData.getType() == ItemType.SHORTCUT || itemData.getType() == ItemType.APP) {
                    String component = itemData.getComponent();
                    if (component != null) {
                        ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(component);
                        string = componentNameUnflattenFromString != null ? componentNameUnflattenFromString.getPackageName() : null;
                        if (string == null) {
                            if (itemData.getIntent() == null) {
                                string = null;
                            } else {
                                uri = Intent.parseUri(itemData.getIntent(), 0);
                                i6 = j.f20120a[itemData.getType().ordinal()];
                                if (i6 == 1) {
                                    string = i6 == 2 ? uri.getPackage() : uri.getPackage();
                                } else {
                                    sb2 = new StringBuilder();
                                    for (PairAppsItem.PairAppChildren pairAppChildren : new PairAppsItem(-1, null, null, null, null, null, null, null, null, null, null, null, null, itemData.getIntent(), 8190, null).getChildren()) {
                                        if (sb2.length() > 0) {
                                            z3 = true;
                                        } else {
                                            z3 = false;
                                        }
                                        if (z3) {
                                            sb2.append("_");
                                        }
                                        sb2.append(pairAppChildren.getComponentKey().getComponentName().getPackageName());
                                    }
                                    string = sb2.toString();
                                    if (string.length() == 0) {
                                        z2 = true;
                                    } else {
                                        z2 = false;
                                    }
                                    if (z2) {
                                        string = null;
                                    }
                                }
                            }
                        }
                    } else if (itemData.getIntent() == null) {
                        string = null;
                    } else {
                        try {
                            uri = Intent.parseUri(itemData.getIntent(), 0);
                            i6 = j.f20120a[itemData.getType().ordinal()];
                            if (i6 == 1) {
                                sb2 = new StringBuilder();
                                while (r12.hasNext()) {
                                    if (sb2.length() > 0) {
                                        z3 = true;
                                    } else {
                                        z3 = false;
                                    }
                                    if (z3) {
                                        sb2.append("_");
                                    }
                                    sb2.append(pairAppChildren.getComponentKey().getComponentName().getPackageName());
                                }
                                string = sb2.toString();
                                if (string.length() == 0) {
                                    z2 = true;
                                } else {
                                    z2 = false;
                                }
                                if (z2) {
                                    string = null;
                                }
                            } else if ((i6 == 2 && i6 != 3) || uri == null) {
                                string = null;
                            }
                        } catch (URISyntaxException unused) {
                        }
                    }
                    String str = "";
                    if (string == null) {
                        string = "";
                    }
                    int i10 = j.f20120a[itemData.getType().ordinal()];
                    if (i10 == 1) {
                        str = "_PairedShortcut";
                    } else if (i10 == 2) {
                        str = "_Shortcut";
                    } else if (i10 == 3) {
                        str = "_DeepShortcut";
                    }
                    String strConcat = string.concat(str);
                    if (strConcat.length() == 0) {
                        strConcat = null;
                    }
                    if (strConcat != null) {
                        if (sb3.length() > 0) {
                            sb3.append(", ");
                        }
                        sb3.append(strConcat);
                        if (itemData.getContainerId() == workspacePageIdByRank$default) {
                            if (sb4.length() > 0) {
                                sb4.append(", ");
                            }
                            sb4.append(strConcat);
                        }
                    }
                }
            }
            String string2 = sb3.toString();
            gi.k.l(string2, "appListBuilder.toString()");
            if (string2.length() == 0) {
                string2 = "Empty";
            }
            String string3 = sb4.toString();
            gi.k.l(string3, "appListOnDefaultPageBuilder.toString()");
            String str2 = string3.length() == 0 ? "Empty" : string3;
            k.f(kVar, SALogging.Constants.Status.HOME_APP_ICON_LIST, 0, string2, 2);
            k.f(kVar, SALogging.Constants.Status.DEFAULT_APP_ICON_LIST, 0, str2, 2);
            um.a aVar = kVar.f20144o;
            if (aVar != null) {
                aVar.mo181invoke();
            }
        }
        return mm.n.f17980a;
    }
}
