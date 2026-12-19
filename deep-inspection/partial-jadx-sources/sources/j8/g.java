package j8;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.GridList;
import dagger.hilt.android.EntryPointAccessors;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import javax.inject.Provider;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes.dex */
public final class g implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f14960e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final DisplayType f14961h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HashMap f14962i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f14963j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CoroutineScope f14964k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final PreferenceDataSource f14965l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f14966m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f14967n;

    public g(Context context, DisplayType displayType, HashMap map) {
        gi.k.m(context, "context");
        this.f14960e = context;
        this.f14961h = displayType;
        this.f14962i = map;
        this.f14963j = "AppsLayoutRestoreParser";
        this.f14964k = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO());
        EntryPointAccessors entryPointAccessors = EntryPointAccessors.INSTANCE;
        Context applicationContext = context.getApplicationContext();
        gi.k.l(applicationContext, "context.applicationContext");
        Object obj = ((gl.t) ((b) EntryPointAccessors.fromApplication(applicationContext, b.class))).l0().get(HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME);
        if (obj == null) {
            throw new IllegalArgumentException("Required value was null.".toString());
        }
        Object obj2 = ((Provider) obj).get();
        gi.k.l(obj2, "requireNotNull(dataSourc…I_HOME_SPACE_NAME]).get()");
        this.f14965l = (PreferenceDataSource) obj2;
        this.f14966m = -1;
        this.f14967n = -1;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final void a(String str, XmlPullParser xmlPullParser, boolean z2) {
        int iHashCode = str.hashCode();
        h0 h0Var = h0.ONE_UI;
        HashMap map = this.f14962i;
        switch (iHashCode) {
            case -1832407057:
                if (str.equals("Columns_appOrder")) {
                    if ((z2 || !gi.k.d(map.get(h0Var), Boolean.TRUE)) && xmlPullParser.next() == 4) {
                        int i6 = Integer.parseInt(xmlPullParser.getText());
                        this.f14967n = i6;
                        int i10 = this.f14966m;
                        if (i10 != -1) {
                            b(i6, i10);
                            this.f14967n = -1;
                            this.f14966m = -1;
                        }
                    }
                    break;
                }
                break;
            case -639265171:
                if (str.equals("viewType_appOrder") && xmlPullParser.next() == 4) {
                    BuildersKt__Builders_commonKt.launch$default(this.f14964k, null, null, new c(this, gi.k.d(BnrUtils.APPS_VIEW_TYPE_CUSTOM, xmlPullParser.getText()) ? PreferenceDataSource.SortType.CUSTOM_GRID : PreferenceDataSource.SortType.ALPHABETIC_GRID, null), 3, null);
                }
                break;
            case -110482125:
                if (str.equals("Rows_appOrder")) {
                    if ((z2 || !gi.k.d(map.get(h0Var), Boolean.TRUE)) && xmlPullParser.next() == 4) {
                        int i11 = Integer.parseInt(xmlPullParser.getText());
                        this.f14966m = i11;
                        int i12 = this.f14967n;
                        if (i12 != -1) {
                            b(i12, i11);
                            this.f14967n = -1;
                            this.f14966m = -1;
                        }
                    }
                    break;
                }
                break;
            case 576772202:
                if (str.equals("apps_grid_list") && xmlPullParser.next() == 4) {
                    String text = xmlPullParser.getText();
                    gi.k.l(text, "grids");
                    if (!(text.length() == 0)) {
                        BnrUtils bnrUtils = BnrUtils.INSTANCE;
                        bnrUtils.setAppsGrid(dn.n.D0(text, new String[]{","}));
                        LogTagBuildersKt.info(this, "restore AppsGridList : " + bnrUtils.getAppsGrid());
                        break;
                    }
                }
                break;
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void b(int i6, int i10) {
        kotlin.jvm.internal.x xVar = new kotlin.jvm.internal.x();
        xVar.f16617e = i6;
        kotlin.jvm.internal.x xVar2 = new kotlin.jvm.internal.x();
        xVar2.f16617e = i10;
        LogTagBuildersKt.info(this, "restoreGrid : " + xVar.f16617e + "x" + i10);
        DisplayType displayType = DisplayType.COVER;
        Context context = this.f14960e;
        DisplayType displayType2 = this.f14961h;
        List<Point> foldableCoverGridList = displayType2 == displayType ? GridList.INSTANCE.getFoldableCoverGridList() : l.a(context);
        BnrUtils bnrUtils = BnrUtils.INSTANCE;
        if (bnrUtils.isNeededToRestoreHomeUpGrid(foldableCoverGridList, xVar.f16617e, xVar2.f16617e, this.f14961h, false)) {
            int i11 = Rune.Companion.getSUPPORT_TABLET_TYPE() ? 12 : 7;
            ArrayList arrayList = new ArrayList();
            if (4 <= i11) {
                int i12 = 4;
                while (true) {
                    if (4 <= i11) {
                        int i13 = 4;
                        while (true) {
                            arrayList.add(new Point(i12, i13));
                            if (i13 == i11) {
                                break;
                            } else {
                                i13++;
                            }
                        }
                    }
                    if (i12 == i11) {
                        break;
                    } else {
                        i12++;
                    }
                }
            }
            foldableCoverGridList = arrayList;
        } else if (bnrUtils.needToSetDefaultGrid(displayType2)) {
            Rune.Companion companion = Rune.Companion;
            if (companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                xVar.f16617e = 6;
                xVar2.f16617e = 6;
            } else if (companion.getSUPPORT_TABLET_TYPE()) {
                if (l.c(context) >= 14.0d) {
                    xVar.f16617e = 8;
                    xVar2.f16617e = 5;
                } else {
                    xVar.f16617e = 6;
                    xVar2.f16617e = 5;
                }
            }
            String strName = displayType2.name();
            int i14 = xVar.f16617e;
            int i15 = xVar2.f16617e;
            StringBuilder sbU = android.support.v4.media.e.u("[", strName, "] restore default AppsGrid : ", i14, "x");
            sbU.append(i15);
            LogTagBuildersKt.info(this, sbU.toString());
            BuildersKt__Builders_commonKt.launch$default(this.f14964k, null, null, new d(this, xVar, xVar2, null), 3, null);
            return;
        }
        if (!foldableCoverGridList.contains(new Point(xVar.f16617e, xVar2.f16617e))) {
            int i16 = xVar.f16617e;
            int i17 = xVar2.f16617e;
            int[] iArr = new int[2];
            int i18 = 0;
            int i19 = 0;
            for (Point point : foldableCoverGridList) {
                try {
                    i18 = point.x;
                    i19 = point.y;
                    if (i16 <= i18 && i17 <= i19) {
                        break;
                    }
                } catch (NumberFormatException unused) {
                }
            }
            if (i18 > 0 && i19 > 0) {
                iArr[0] = i18;
                iArr[1] = i19;
            }
            xVar.f16617e = iArr[0];
            int i20 = iArr[1];
            xVar2.f16617e = i20;
            LogTagBuildersKt.info(this, "findNearestGridSize : " + xVar.f16617e + "x" + i20);
        }
        String strName2 = displayType2.name();
        int i21 = xVar.f16617e;
        int i22 = xVar2.f16617e;
        StringBuilder sbU2 = android.support.v4.media.e.u("[", strName2, "] restore AppsGrid : ", i21, "x");
        sbU2.append(i22);
        LogTagBuildersKt.info(this, sbU2.toString());
        if (displayType2 == DisplayType.MAIN) {
            BuildersKt__Builders_commonKt.launch$default(this.f14964k, null, null, new e(this, xVar, xVar2, null), 3, null);
        } else {
            BuildersKt__Builders_commonKt.launch$default(this.f14964k, null, null, new f(this, xVar, xVar2, null), 3, null);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14963j;
    }
}
