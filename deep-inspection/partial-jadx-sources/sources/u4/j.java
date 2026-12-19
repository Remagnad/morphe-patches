package u4;

import android.appwidget.AppWidgetHost;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.graphics.Point;
import android.os.Bundle;
import android.os.Process;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.ExternalMethodActionType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.ExternalMethodTarget;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolderKt;
import com.honeyspace.ui.common.widget.HoneyAppWidgetProviderInfo;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class j extends p {
    public int A;
    public int B;
    public boolean C;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23600s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23601t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public ComponentName f23602u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public ComponentKey f23603v;
    public AppWidgetProviderInfo w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f23604x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f23605y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f23606z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23600s = nVar;
        this.f23601t = bundle;
        this.f23604x = -999;
        this.f23605y = -1;
        this.f23606z = -1;
        this.A = -999;
        this.B = -999;
        this.f23638j = "add_widget";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        int i6;
        int i10;
        int i11;
        HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfoM;
        Bundle bundle = this.f23601t;
        if (bundle == null || !j()) {
            return -4;
        }
        ComponentName componentName = (ComponentName) bundle.getParcelable("component", ComponentName.class);
        this.f23602u = componentName;
        boolean z2 = true;
        if (componentName == null) {
            k("component name is null");
            return -4;
        }
        if (componentName != null) {
            ComponentName componentName2 = new ComponentName(componentName.getPackageName(), com.honeyspace.ui.common.parser.a.j(componentName.getPackageName(), "."));
            UserHandle userHandleMyUserHandle = Process.myUserHandle();
            gi.k.l(userHandleMyUserHandle, "myUserHandle()");
            this.f23603v = new ComponentKey(componentName2, userHandleMyUserHandle);
        }
        HoneySystemSource honeySystemSource = ((n) this.f23600s).honeySystemSource;
        Object obj = null;
        if (honeySystemSource == null) {
            gi.k.Z("honeySystemSource");
            throw null;
        }
        List<AppWidgetProviderInfo> list = honeySystemSource.getPackageSource().getWidgetMap().get(this.f23603v);
        if (list != null) {
            for (Object obj2 : list) {
                if (gi.k.d(((AppWidgetProviderInfo) obj2).provider, this.f23602u)) {
                    obj = obj2;
                    break;
                }
            }
            this.w = (AppWidgetProviderInfo) obj;
        }
        if (this.w == null) {
            k(this.f23602u + " is not exist");
            return -3;
        }
        Point point = (Point) bundle.getParcelable("coordination_size", Point.class);
        if (point != null) {
            this.A = point.x;
            this.B = point.y;
        }
        this.C = bundle.getBoolean(ExternalMethodEvent.ADD_BY_POSTPOSITION, false);
        if (bundle.getBoolean("add_to_last_position", false)) {
            this.f23645q = true;
            return 0;
        }
        if (bundle.getBoolean("add_to_empty_position", false)) {
            this.f23646r = true;
            return 0;
        }
        int i12 = bundle.getInt("page", -999);
        this.f23604x = i12;
        if (i12 < 0 || i12 > 5) {
            k("exceed page request.");
        } else {
            Point point2 = (Point) bundle.getParcelable("coordination_position", Point.class);
            if (this.f23604x != -999 && point2 != null) {
                this.f23605y = point2.x;
                this.f23606z = point2.y;
            }
            int iG = g();
            int iH = h();
            int i13 = this.f23605y;
            if (i13 < 0 || (i6 = this.f23606z) < 0 || (i10 = this.A) <= 0 || (i11 = this.B) <= 0) {
                k("request position is not valid");
            } else if (i13 >= iG || i6 >= iH || i13 + i10 > iG || i6 + i11 > iH) {
                if ((i10 > iG || i11 > iH) && (honeyAppWidgetProviderInfoM = m()) != null) {
                    int i14 = this.A;
                    int i15 = this.B;
                    int minSpanX = honeyAppWidgetProviderInfoM.getMinSpanX();
                    int minSpanY = honeyAppWidgetProviderInfoM.getMinSpanY();
                    StringBuilder sbS = android.support.v4.media.e.s("span XY exceed current grid. use min span xy ", i14, " ", i15, " ");
                    sbS.append(minSpanX);
                    sbS.append(" ");
                    sbS.append(minSpanY);
                    k(sbS.toString());
                    this.A = honeyAppWidgetProviderInfoM.getMinSpanX();
                    this.B = honeyAppWidgetProviderInfoM.getMinSpanY();
                }
                if (this.A > iG || this.B > iH) {
                    k("invalid span xy");
                } else {
                    k("request position exceed current grid. so add to empty position");
                    this.f23605y = -1;
                    this.f23606z = -1;
                    this.f23646r = true;
                    z2 = false;
                }
            } else {
                z2 = false;
            }
        }
        if (z2) {
            return -4;
        }
        return this.f23640l;
    }

    @Override // u4.p
    public final void l() {
        HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfoM = m();
        if (honeyAppWidgetProviderInfoM != null) {
            if (this.f23646r && (this.A == -999 || this.B == -999)) {
                this.A = honeyAppWidgetProviderInfoM.getMinSpanX();
                this.B = honeyAppWidgetProviderInfoM.getMinSpanY();
            }
            if (!honeyAppWidgetProviderInfoM.getSupportedSpans().isAvailableSize(this.A, this.B) || this.A < honeyAppWidgetProviderInfoM.getMinSpanX() || this.B < honeyAppWidgetProviderInfoM.getMinSpanY()) {
                k(this.f23602u + " is not supported " + this.A + " x " + this.B + " size");
                this.f23640l = -2;
                return;
            }
            int i6 = this.f23639k == DisplayType.COVER ? HoneyAppWidgetHostHolderKt.COVER_HOST_ID : 1024;
            n nVar = (n) this.f23600s;
            AppWidgetHost appWidgetHost = new AppWidgetHost(nVar.f23623e, i6);
            int iAllocateAppWidgetId = appWidgetHost.allocateAppWidgetId();
            ComponentName componentName = this.f23602u;
            gi.k.j(componentName);
            boolean z2 = true;
            if (!AppWidgetManager.getInstance(nVar.f23623e).bindAppWidgetIdIfAllowed(iAllocateAppWidgetId, componentName)) {
                LogTagBuildersKt.infoToFile$default(this, nVar.f23623e, nVar.f23624h, android.support.v4.media.e.l("remove widget - ", iAllocateAppWidgetId), null, 8, null);
                appWidgetHost.deleteAppWidgetId(iAllocateAppWidgetId);
                z2 = false;
            }
            if (!z2) {
                k("fail bindAppWidget - " + this.f23602u);
                this.f23640l = -2;
                return;
            }
            ArrayList arrayList = new ArrayList();
            ItemGroupData itemGroupDataF = f(this.f23604x, this.f23639k, arrayList);
            if (itemGroupDataF == null) {
                k("page is not exist");
                this.f23640l = -2;
                return;
            }
            int id2 = itemGroupDataF.getId();
            int newHoneyId = nVar.f().getNewHoneyId();
            ItemType itemType = ItemType.WIDGET;
            String str = null;
            String str2 = null;
            ComponentName componentName2 = this.f23602u;
            ItemData itemData = new ItemData(newHoneyId, itemType, str, str2, componentName2 != null ? componentName2.flattenToShortString() : null, iAllocateAppWidgetId, null, null, null, 0, 0, 0, 0, null, this.A, this.B, 0, null, this.f23605y, this.f23606z, ContainerType.ITEM_GROUP, id2, 0.0f, 0.0f, 0.0f, null, 0, 130236364, null);
            nVar.f().insertItem(itemData);
            this.f23643o = itemData.getId();
            if (i()) {
                k("skip to send event to view");
                return;
            }
            Bundle bundle = new Bundle();
            bundle.putInt(ExternalMethodEvent.ITEM_ID, itemData.getId());
            bundle.putInt(ExternalMethodEvent.CONTAINER_ID, itemGroupDataF.getId());
            bundle.putInt(ExternalMethodEvent.PAGE_RANK, itemGroupDataF.getRank());
            bundle.putInt(ExternalMethodEvent.POSITION_X, this.f23605y);
            bundle.putInt(ExternalMethodEvent.POSITION_Y, this.f23606z);
            bundle.putBoolean(ExternalMethodEvent.ADD_BY_POSTPOSITION, this.C);
            if (!arrayList.isEmpty()) {
                bundle.putIntArray(ExternalMethodEvent.ADDED_PAGE, nm.m.V0(arrayList));
            }
            nVar.d().getEvent().tryEmit(new ExternalMethodEvent(ExternalMethodTarget.WORKSPACE, ExternalMethodActionType.ADD_ITEM, bundle));
        }
    }

    public final HoneyAppWidgetProviderInfo m() {
        AppWidgetProviderInfo appWidgetProviderInfo = this.w;
        if (appWidgetProviderInfo == null) {
            return null;
        }
        q qVar = this.f23600s;
        return HoneyAppWidgetProviderInfo.Companion.fromProviderInfo(((n) qVar).f23623e, appWidgetProviderInfo, new Point(((n) qVar).h().getWorkspaceCellX().getValue().intValue(), ((n) qVar).h().getWorkspaceCellY().getValue().intValue()));
    }
}
