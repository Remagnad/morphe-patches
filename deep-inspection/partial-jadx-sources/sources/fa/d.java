package fa;

import android.content.pm.LauncherActivityInfo;
import android.view.View;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10854e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final d f10836h = new d(0);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final d f10837i = new d(1);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final d f10838j = new d(2);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final d f10839k = new d(3);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final d f10840l = new d(4);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final d f10841m = new d(5);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final d f10842n = new d(6);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final d f10843o = new d(7);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final d f10844p = new d(8);

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final d f10845q = new d(9);

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final d f10846r = new d(10);

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final d f10847s = new d(11);

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final d f10848t = new d(12);

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final d f10849u = new d(13);

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final d f10850v = new d(14);
    public static final d w = new d(15);

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final d f10851x = new d(16);

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final d f10852y = new d(17);

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final d f10853z = new d(18);
    public static final d A = new d(19);
    public static final d B = new d(20);
    public static final d C = new d(21);
    public static final d D = new d(22);
    public static final d E = new d(23);
    public static final d F = new d(24);
    public static final d G = new d(25);
    public static final d H = new d(26);
    public static final d I = new d(27);
    public static final d J = new d(28);
    public static final d K = new d(29);

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d(int i6) {
        super(1);
        this.f10854e = i6;
    }

    public final Integer a(ha.e eVar) {
        switch (this.f10854e) {
            case 1:
                gi.k.m(eVar, "it");
                return Integer.valueOf(eVar.d());
            case 2:
                gi.k.m(eVar, "it");
                return Integer.valueOf(eVar.e());
            case 3:
            case 4:
            default:
                return Integer.valueOf(eVar.e());
            case 5:
                return Integer.valueOf(eVar.d());
            case 6:
                return Integer.valueOf(eVar.e());
            case 7:
                return Integer.valueOf(eVar.d());
        }
    }

    public final Integer b(ha.l lVar) {
        switch (this.f10854e) {
            case 3:
                gi.k.m(lVar, "it");
                return Integer.valueOf(lVar.f12951b);
            default:
                gi.k.m(lVar, "it");
                return Integer.valueOf(lVar.f12952c);
        }
    }

    @Override // um.c
    public final Boolean invoke(Object obj) {
        switch (this.f10854e) {
            case 16:
                return Boolean.valueOf(obj instanceof IconView);
            case 17:
                return Boolean.valueOf(obj instanceof FolderIconView);
            case 18:
            case 21:
            case 22:
            default:
                return Boolean.valueOf(obj instanceof IconView);
            case 19:
                return Boolean.valueOf(obj instanceof IconView);
            case 20:
                return Boolean.valueOf(obj instanceof fc.f);
            case 23:
                return Boolean.valueOf(obj instanceof IconView);
            case 24:
                return Boolean.valueOf(obj instanceof IconView);
            case 25:
                return Boolean.valueOf(obj instanceof IconView);
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f10854e;
        switch (i6) {
            case 0:
                ItemGroupData itemGroupData = (ItemGroupData) obj;
                gi.k.m(itemGroupData, "it");
                return Integer.valueOf(itemGroupData.getRank());
            case 1:
                return a((ha.e) obj);
            case 2:
                return a((ha.e) obj);
            case 3:
                return b((ha.l) obj);
            case 4:
                return b((ha.l) obj);
            case 5:
                return a((ha.e) obj);
            case 6:
                return a((ha.e) obj);
            case 7:
                return a((ha.e) obj);
            case 8:
                return a((ha.e) obj);
            case 9:
                gi.k.m((ha.e) obj, "it");
                return ",";
            case 10:
                ((Boolean) obj).booleanValue();
                return nVar;
            case 11:
                List list = (List) obj;
                switch (i6) {
                    case 11:
                        gi.k.m(list, "<anonymous parameter 0>");
                        return nVar;
                    default:
                        gi.k.m(list, "it");
                        return nVar;
                }
            case 12:
                List list2 = (List) obj;
                switch (i6) {
                    case 11:
                        gi.k.m(list2, "<anonymous parameter 0>");
                        return nVar;
                    default:
                        gi.k.m(list2, "it");
                        return nVar;
                }
            case 13:
                LauncherActivityInfo launcherActivityInfo = (LauncherActivityInfo) obj;
                switch (i6) {
                    case 13:
                        gi.k.m(launcherActivityInfo, "it");
                        return nVar;
                    default:
                        gi.k.m(launcherActivityInfo, "it");
                        return nVar;
                }
            case 14:
                ((Number) obj).intValue();
                return nVar;
            case 15:
                gi.k.m((cb.n) obj, "it");
                return nVar;
            case 16:
                return invoke(obj);
            case 17:
                return invoke(obj);
            case 18:
                FolderIconView folderIconView = (FolderIconView) obj;
                gi.k.m(folderIconView, "it");
                return Boolean.valueOf(folderIconView.getLayoutParams() instanceof CellLayout.LayoutParams);
            case 19:
                return invoke(obj);
            case 20:
                return invoke(obj);
            case 21:
                View view = (View) obj;
                gi.k.m(view, "iconView");
                return view.getTag();
            case 22:
                fc.f fVar = (fc.f) obj;
                gi.k.m(fVar, ParserConstants.TAG_FOLDER);
                return fVar.f10981j;
            case 23:
                return invoke(obj);
            case 24:
                return invoke(obj);
            case 25:
                return invoke(obj);
            case 26:
                return invoke(obj);
            case 27:
                gi.k.m((String) obj, "<anonymous parameter 0>");
                return nVar;
            case 28:
                gi.k.m((fc.i) obj, "it");
                return ",";
            default:
                LauncherActivityInfo launcherActivityInfo2 = (LauncherActivityInfo) obj;
                switch (i6) {
                    case 13:
                        gi.k.m(launcherActivityInfo2, "it");
                        return nVar;
                    default:
                        gi.k.m(launcherActivityInfo2, "it");
                        return nVar;
                }
        }
    }
}
