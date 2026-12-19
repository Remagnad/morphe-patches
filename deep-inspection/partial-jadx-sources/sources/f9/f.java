package f9;

import android.util.Log;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.PreferenceDataSource;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PreferenceDataSource f10502a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HoneySpaceInfo f10503b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CoverSyncHelper f10504c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final s f10505d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f10506e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f10507f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f10508g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f10509h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f10510i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f10511j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f10512k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f10513l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f10514m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f10515n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f10516o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f10517p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f10518q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f10519r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final Integer[] f10520s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Integer[] f10521t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final Integer[] f10522u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final MutableSharedFlow f10523v;

    @Inject
    public f(CoroutineScope coroutineScope, PreferenceDataSource preferenceDataSource, HoneySpaceInfo honeySpaceInfo, CoverSyncHelper coverSyncHelper, s sVar) {
        gi.k.m(coroutineScope, "spaceScope");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(honeySpaceInfo, "honeySpaceInfo");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(sVar, "foldStateManager");
        this.f10502a = preferenceDataSource;
        this.f10503b = honeySpaceInfo;
        this.f10504c = coverSyncHelper;
        this.f10505d = sVar;
        this.f10506e = "AppGridManager";
        this.f10507f = 3;
        this.f10508g = 12;
        this.f10509h = 3;
        Rune.Companion companion = Rune.Companion;
        this.f10510i = companion.getSUPPORT_FOLDABLE_COVER_HOME();
        this.f10511j = companion.getSUPPORT_TABLET_TYPE();
        this.f10512k = -1;
        this.f10514m = 4;
        this.f10515n = 4;
        this.f10516o = 8;
        this.f10517p = 6;
        this.f10518q = -1;
        this.f10519r = -1;
        this.f10520s = new Integer[]{3, 4, 5, 6, 7};
        this.f10521t = new Integer[]{4, 5, 6, 7, 8, 9, 10, 11, 12};
        this.f10522u = new Integer[]{4, 5, 6, 7, 8, 10};
        this.f10523v = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        a();
        this.f10512k = CoverSyncHelper.getCurrentDisplay$default(coverSyncHelper, false, 1, null) == DisplayType.COVER ? 0 : 3;
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new d(this, null), 3, null);
    }

    public final void a() {
        this.f10519r = this.f10518q;
        boolean zIsCoverMainSyncEnabled = this.f10504c.isCoverMainSyncEnabled();
        int i6 = 1;
        int i10 = this.f10509h;
        boolean z2 = zIsCoverMainSyncEnabled && this.f10512k == i10;
        String str = this.f10506e;
        if (z2) {
            Log.d(str, "full sync state");
            i6 = 2;
        }
        boolean zIsHomeOnlySpace = this.f10503b.isHomeOnlySpace();
        boolean z3 = this.f10510i;
        PreferenceDataSource preferenceDataSource = this.f10502a;
        if (zIsHomeOnlySpace) {
            if (z3 && (this.f10512k == 0 || z2)) {
                StateFlow<Integer> workspaceCellXForCover = preferenceDataSource.getWorkspaceCellXForCover();
                if (workspaceCellXForCover != null) {
                    this.f10518q = workspaceCellXForCover.getValue().intValue();
                }
            } else {
                this.f10518q = preferenceDataSource.getWorkspaceCellX().getValue().intValue();
            }
        } else if (z3 && (this.f10512k == 0 || z2)) {
            StateFlow<Integer> applistCellXForCover = preferenceDataSource.getApplistCellXForCover();
            if (applistCellXForCover != null) {
                this.f10518q = applistCellXForCover.getValue().intValue();
            }
        } else {
            this.f10518q = preferenceDataSource.getApplistCellX().getValue().intValue();
        }
        int i11 = this.f10518q * i6;
        this.f10518q = i11;
        int i12 = this.f10508g;
        if (i12 <= i11) {
            i11 = i12;
        }
        int i13 = this.f10507f;
        if (i13 >= i11) {
            i11 = i13;
        }
        this.f10518q = i11;
        if (this.f10513l) {
            this.f10518q = this.f10514m;
        } else {
            boolean z9 = this.f10511j;
            if (z9 && !nm.j.b1(Integer.valueOf(i11), this.f10521t)) {
                this.f10518q = this.f10516o;
            } else if (z3 && this.f10512k == i10 && !nm.j.b1(Integer.valueOf(this.f10518q), this.f10522u)) {
                this.f10518q = this.f10517p;
            } else if (!z9 && !z3 && !nm.j.b1(Integer.valueOf(this.f10518q), this.f10520s)) {
                this.f10518q = this.f10515n;
            }
        }
        if (this.f10519r != this.f10518q) {
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new e(this, null), 3, null);
        }
        Log.i(str, "updateGrid() : " + this.f10518q + " fold=" + this.f10512k);
    }
}
