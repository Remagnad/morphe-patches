package ml;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.sdk.gts.GtsConstants;
import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends c {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f17928h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final i f17929i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f17930j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(i iVar, int i6) {
        super(iVar);
        this.f17928h = i6;
        if (i6 == 1) {
            gi.k.m(iVar, "refsSupplier");
            super(iVar);
            this.f17929i = iVar;
            this.f17930j = "AppListMainGridItem";
            return;
        }
        if (i6 == 2) {
            gi.k.m(iVar, "refsSupplier");
            super(iVar);
            this.f17929i = iVar;
            this.f17930j = "FolderCoverGridItem";
            return;
        }
        if (i6 == 3) {
            gi.k.m(iVar, "refsSupplier");
            super(iVar);
            this.f17929i = iVar;
            this.f17930j = "FolderMainGridItem";
            return;
        }
        if (i6 == 4) {
            gi.k.m(iVar, "refsSupplier");
            super(iVar);
            this.f17929i = iVar;
            this.f17930j = "HomeCoverGridItem";
            return;
        }
        if (i6 != 5) {
            gi.k.m(iVar, "refsSupplier");
            this.f17929i = iVar;
            this.f17930j = "AppListCoverGridItem";
            return;
        }
        gi.k.m(iVar, "refsSupplier");
        super(iVar);
        this.f17929i = iVar;
        this.f17930j = "HomeMainGridItem";
    }

    @Override // ml.c
    public final String a() {
        Point value;
        int i6 = this.f17928h;
        i iVar = this.f17929i;
        switch (i6) {
            case 0:
                PreferenceDataSource preferenceDataSourceB = ((o) iVar).b();
                StateFlow<Integer> applistCellXForCover = preferenceDataSourceB.getApplistCellXForCover();
                if (applistCellXForCover == null) {
                    applistCellXForCover = preferenceDataSourceB.getApplistCellX();
                }
                int iIntValue = applistCellXForCover.getValue().intValue();
                StateFlow<Integer> applistCellYForCover = preferenceDataSourceB.getApplistCellYForCover();
                return iIntValue + "X" + (applistCellYForCover != null ? applistCellYForCover.getValue() : preferenceDataSourceB.getApplistCellY().getValue()).intValue();
            case 1:
                o oVar = (o) iVar;
                return oVar.b().getApplistCellX().getValue() + "X" + oVar.b().getApplistCellY().getValue();
            case 2:
                o oVar2 = (o) iVar;
                StateFlow<Point> folderGridForCover = oVar2.b().getFolderGridForCover();
                if (folderGridForCover == null || (value = folderGridForCover.getValue()) == null) {
                    value = oVar2.b().getFolderGrid().getValue();
                }
                return value.x + "X" + value.y;
            case 3:
                Point value2 = ((o) iVar).b().getFolderGrid().getValue();
                return value2.x + "X" + value2.y;
            case 4:
                PreferenceDataSource preferenceDataSourceB2 = ((o) iVar).b();
                StateFlow<Integer> workspaceCellXForCover = preferenceDataSourceB2.getWorkspaceCellXForCover();
                if (workspaceCellXForCover == null) {
                    workspaceCellXForCover = preferenceDataSourceB2.getWorkspaceCellX();
                }
                int iIntValue2 = workspaceCellXForCover.getValue().intValue();
                StateFlow<Integer> workspaceCellYForCover = preferenceDataSourceB2.getWorkspaceCellYForCover();
                return iIntValue2 + "X" + (workspaceCellYForCover != null ? workspaceCellYForCover.getValue() : preferenceDataSourceB2.getWorkspaceCellY().getValue()).intValue();
            default:
                o oVar3 = (o) iVar;
                return oVar3.b().getWorkspaceCellX().getValue() + "X" + oVar3.b().getWorkspaceCellY().getValue();
        }
    }

    @Override // com.honeyspace.sdk.gts.HoneySpaceGtsItem
    public final String getKey() {
        switch (this.f17928h) {
            case 0:
                return GtsConstants.KEY_GTS_APPS_COVER_GRID;
            case 1:
                return GtsConstants.KEY_GTS_APPS_GRID;
            case 2:
                return GtsConstants.KEY_GTS_FOLDER_COVER_GRID;
            case 3:
                return GtsConstants.KEY_GTS_FOLDER_GRID;
            case 4:
                return GtsConstants.KEY_GTS_HOME_COVER_GRID;
            default:
                return GtsConstants.KEY_GTS_HOME_GRID;
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17930j;
    }

    @Override // com.honeyspace.sdk.gts.HoneySpaceGtsItem
    public final boolean isEnabled(Context context) {
        int i6 = this.f17928h;
        i iVar = this.f17929i;
        switch (i6) {
            case 0:
                gi.k.m(context, "context");
                return ((o) iVar).a().isOneUiSpace();
            case 1:
                gi.k.m(context, "context");
                return ((o) iVar).a().isOneUiSpace();
            case 2:
                gi.k.m(context, "context");
                o oVar = (o) iVar;
                return oVar.a().isOneUiSpace() || oVar.a().isHomeOnlySpace();
            case 3:
                gi.k.m(context, "context");
                o oVar2 = (o) iVar;
                return oVar2.a().isOneUiSpace() || oVar2.a().isHomeOnlySpace();
            case 4:
                gi.k.m(context, "context");
                o oVar3 = (o) iVar;
                return oVar3.a().isOneUiSpace() || oVar3.a().isHomeOnlySpace();
            default:
                gi.k.m(context, "context");
                o oVar4 = (o) iVar;
                return oVar4.a().isOneUiSpace() || oVar4.a().isHomeOnlySpace();
        }
    }
}
