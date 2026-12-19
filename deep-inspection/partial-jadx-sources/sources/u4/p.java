package u4;

import android.content.ComponentName;
import android.content.Context;
import android.os.Binder;
import android.os.Bundle;
import android.os.Process;
import android.os.UserHandle;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.EncryptionUtils;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PackageSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import java.util.function.Supplier;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public abstract class p implements Supplier, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final q f23635e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Bundle f23636h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f23637i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f23638j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public DisplayType f23639k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f23640l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public String f23641m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f23642n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f23643o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final Bundle f23644p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f23645q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f23646r;

    public p(q qVar, Bundle bundle) {
        gi.k.m(qVar, "refsSupplier");
        this.f23635e = qVar;
        this.f23636h = bundle;
        this.f23637i = "ExternalMethodItem";
        this.f23639k = DeviceStatusSource.Companion.getDISPLAY_MAIN();
        this.f23641m = "";
        this.f23642n = -999;
        this.f23643o = -1;
        this.f23644p = new Bundle();
    }

    public final int a(ComponentName componentName) {
        Object next;
        n nVar = (n) this.f23635e;
        HoneySystemSource honeySystemSource = nVar.honeySystemSource;
        mm.n nVar2 = null;
        if (honeySystemSource == null) {
            gi.k.Z("honeySystemSource");
            throw null;
        }
        Iterator<T> it = honeySystemSource.getPackageSource().getActivityList().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!gi.k.d(((ComponentKey) next).getComponentName(), componentName));
        if (((ComponentKey) next) != null) {
            return 0;
        }
        if (componentName != null) {
            HoneySystemSource honeySystemSource2 = nVar.honeySystemSource;
            if (honeySystemSource2 == null) {
                gi.k.Z("honeySystemSource");
                throw null;
            }
            PackageSource packageSource = honeySystemSource2.getPackageSource();
            UserHandle userHandleMyUserHandle = Process.myUserHandle();
            gi.k.l(userHandleMyUserHandle, "myUserHandle()");
            if (!packageSource.isComponentExist(new ComponentKey(componentName, userHandleMyUserHandle))) {
                return -3;
            }
            nVar2 = mm.n.f17980a;
        }
        return nVar2 == null ? -4 : 0;
    }

    public int b() {
        return this.f23640l;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0085  */
    @Override // java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public Bundle get() {
        int callingUid;
        int i6 = this.f23642n;
        boolean z2 = false;
        if (i6 != -999) {
            if (i6 != 1 || (callingUid = Binder.getCallingUid()) == Process.myUid()) {
                z2 = true;
            } else {
                q qVar = this.f23635e;
                String nameForUid = ((n) qVar).f23623e.getPackageManager().getNameForUid(callingUid);
                if (nameForUid == null) {
                    k("callingPackageName is null");
                } else {
                    try {
                        String strStringToHex = EncryptionUtils.stringToHex((String) dn.n.D0(nameForUid, new String[]{PairAppsItem.DELIMITER_USER_ID}).get(0));
                        Context context = ((n) qVar).f23623e;
                        String[] stringArray = context.getResources().getStringArray(R.array.write_allow_pkg_for_external_method);
                        gi.k.l(stringArray, "context.resources\n      …_pkg_for_external_method)");
                        if ((context.checkCallingPermission("com.samsung.android.launcher.permission.WRITE_SETTINGS") == 0) || nm.j.b1(strStringToHex, stringArray)) {
                            z2 = true;
                        } else {
                            k("Not allowed package name : ".concat(nameForUid));
                        }
                    } catch (Exception e3) {
                        LogTagBuildersKt.warn(this, "Error while checking permission : " + e3);
                    }
                }
            }
        }
        if (z2) {
            String str = this.f23638j;
            gi.k.j(str);
            if (dn.n.F0(str, "get_") || this.f23636h != null) {
                int iB = b();
                this.f23640l = iB;
                if (iB == 0) {
                    l();
                }
            } else {
                this.f23640l = -4;
                k("param is null");
            }
        } else {
            this.f23640l = -100;
        }
        int i10 = this.f23640l;
        Bundle bundle = this.f23644p;
        bundle.putInt("invocation_result", i10);
        bundle.putString("result_reason", this.f23641m);
        bundle.putInt("added_item_id", this.f23643o);
        return bundle;
    }

    public final int d(String str, DisplayType displayType) {
        gi.k.m(str, "containerType");
        gi.k.m(displayType, "displayType");
        ItemGroupData itemGroupData = (ItemGroupData) nm.m.I0(((n) this.f23635e).f().getHoneyGroupData(str, displayType));
        if (itemGroupData != null) {
            return itemGroupData.getId();
        }
        return -1;
    }

    public final int e() {
        StateFlow<Integer> hotseatCountForCover;
        DisplayType displayType = this.f23639k;
        DisplayType display_main = DeviceStatusSource.Companion.getDISPLAY_MAIN();
        q qVar = this.f23635e;
        if (displayType != display_main && (hotseatCountForCover = ((n) qVar).h().getHotseatCountForCover()) != null) {
            return hotseatCountForCover.getValue().intValue();
        }
        return ((n) qVar).h().getHotseatCount().getValue().intValue();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final ItemGroupData f(int i6, DisplayType displayType, ArrayList arrayList) {
        Object next;
        ItemGroupData itemGroupData;
        gi.k.m(displayType, "displayType");
        n nVar = (n) this.f23635e;
        int id2 = nVar.f().getHoneyGroupData(HoneyType.WORKSPACE.getType(), displayType).get(0).getId();
        List<ItemGroupData> honeyGroupData = nVar.f().getHoneyGroupData(id2, displayType);
        Object next2 = null;
        if (i6 != -999) {
            if (!(this.f23646r || this.f23645q)) {
                Iterator<T> it = honeyGroupData.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!(((ItemGroupData) next).getRank() == i6));
                ItemGroupData itemGroupData2 = (ItemGroupData) next;
                if (itemGroupData2 != null) {
                    return itemGroupData2;
                }
                Iterator<T> it2 = honeyGroupData.iterator();
                if (!it2.hasNext()) {
                    throw new NoSuchElementException();
                }
                Object next3 = it2.next();
                if (it2.hasNext()) {
                    int rank = ((ItemGroupData) next3).getRank();
                    do {
                        Object next4 = it2.next();
                        int rank2 = ((ItemGroupData) next4).getRank();
                        if (rank < rank2) {
                            next3 = next4;
                            rank = rank2;
                        }
                    } while (it2.hasNext());
                }
                int rank3 = ((ItemGroupData) next3).getRank() + 1;
                if (rank3 <= i6) {
                    while (true) {
                        itemGroupData = new ItemGroupData(nVar.f().getNewHoneyGroupId(), HoneyType.PAGE.getType(), id2, null, 0, 0, rank3, this.f23639k, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32568, null);
                        nVar.f().insertItemGroup(itemGroupData);
                        arrayList.add(Integer.valueOf(itemGroupData.getRank()));
                        k("add page by external method - " + itemGroupData);
                        if (rank3 == i6) {
                            break;
                        }
                        rank3++;
                    }
                    next2 = itemGroupData;
                }
                return next2;
            }
        }
        Iterator<T> it3 = honeyGroupData.iterator();
        if (it3.hasNext()) {
            next2 = it3.next();
            if (it3.hasNext()) {
                int rank4 = ((ItemGroupData) next2).getRank();
                do {
                    Object next5 = it3.next();
                    int rank5 = ((ItemGroupData) next5).getRank();
                    if (rank4 < rank5) {
                        next2 = next5;
                        rank4 = rank5;
                    }
                } while (it3.hasNext());
            }
        }
        return (ItemGroupData) next2;
    }

    public final int g() {
        StateFlow<Integer> workspaceCellXForCover;
        DisplayType displayType = this.f23639k;
        DisplayType display_main = DeviceStatusSource.Companion.getDISPLAY_MAIN();
        q qVar = this.f23635e;
        if (displayType != display_main && (workspaceCellXForCover = ((n) qVar).h().getWorkspaceCellXForCover()) != null) {
            return workspaceCellXForCover.getValue().intValue();
        }
        return ((n) qVar).h().getWorkspaceCellX().getValue().intValue();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f23637i;
    }

    public final int h() {
        StateFlow<Integer> workspaceCellYForCover;
        DisplayType displayType = this.f23639k;
        DisplayType display_main = DeviceStatusSource.Companion.getDISPLAY_MAIN();
        q qVar = this.f23635e;
        if (displayType != display_main && (workspaceCellYForCover = ((n) qVar).h().getWorkspaceCellYForCover()) != null) {
            return workspaceCellYForCover.getValue().intValue();
        }
        return ((n) qVar).h().getWorkspaceCellY().getValue().intValue();
    }

    public final boolean i() {
        return CoverSyncHelper.getCurrentDisplay$default(((n) this.f23635e).c(), false, 1, null) != this.f23639k;
    }

    public final boolean j() {
        Bundle bundle = this.f23636h;
        if (bundle != null) {
            this.f23639k = DisplayType.Companion.getType(bundle.getInt("screenType", DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()));
        }
        DisplayType displayType = this.f23639k;
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        return displayType == companion.getDISPLAY_MAIN() || (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && this.f23639k == companion.getDISPLAY_COVER());
    }

    public final void k(String str) {
        gi.k.m(str, "msg");
        LogTagBuildersKt.info(this, this.f23638j + " - " + str);
    }

    public void l() {
    }
}
