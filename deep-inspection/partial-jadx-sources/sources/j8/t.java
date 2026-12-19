package j8;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.GridList;
import dagger.hilt.android.EntryPointAccessors;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import javax.inject.Provider;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes.dex */
public final class t implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f15088e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final DisplayType f15089h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HashMap f15090i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f15091j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final mm.j f15092k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final CoroutineScope f15093l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final List f15094m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public List f15095n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final HashMap f15096o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f15097p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f15098q;

    public t(Context context, DisplayType displayType, HashMap map) {
        PreferenceDataSource preferenceDataSource;
        gi.k.m(context, "context");
        this.f15088e = context;
        this.f15089h = displayType;
        this.f15090i = map;
        this.f15091j = "HomeLayoutRestoreParser";
        this.f15092k = gi.k.G(new g1.y(18, this));
        this.f15093l = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO());
        EntryPointAccessors entryPointAccessors = EntryPointAccessors.INSTANCE;
        Context applicationContext = context.getApplicationContext();
        gi.k.l(applicationContext, "context.applicationContext");
        q7.i0 i0VarL0 = ((gl.t) ((m) EntryPointAccessors.fromApplication(applicationContext, m.class))).l0();
        Object obj = i0VarL0.get(HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME);
        if (obj == null) {
            throw new IllegalArgumentException("Required value was null.".toString());
        }
        PreferenceDataSource preferenceDataSource2 = (PreferenceDataSource) ((Provider) obj).get();
        Provider provider = (Provider) i0VarL0.get(HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME);
        PreferenceDataSource preferenceDataSource3 = (provider == null || (preferenceDataSource3 = (PreferenceDataSource) provider.get()) == null) ? preferenceDataSource2 : preferenceDataSource3;
        Provider provider2 = (Provider) i0VarL0.get(HoneySpaceConstants.DEFAULT_EASY_SPACE_NAME);
        PreferenceDataSource preferenceDataSource4 = (provider2 == null || (preferenceDataSource4 = (PreferenceDataSource) provider2.get()) == null) ? preferenceDataSource2 : preferenceDataSource4;
        Provider provider3 = (Provider) i0VarL0.get(HoneySpaceConstants.DEFAULT_DEX_SPACE_NAME);
        this.f15094m = uh.a.P(preferenceDataSource2, preferenceDataSource3, preferenceDataSource4, (provider3 == null || (preferenceDataSource = (PreferenceDataSource) provider3.get()) == null) ? preferenceDataSource2 : preferenceDataSource);
        this.f15095n = nm.o.f18313e;
        this.f15096o = new HashMap();
        this.f15097p = -1;
        this.f15098q = -1;
    }

    public final int a(h0 h0Var) {
        Integer num = (Integer) this.f15096o.get(h0Var);
        if (num == null) {
            num = 1;
        }
        return num.intValue();
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final void b(String str, XmlPullParser xmlPullParser, boolean z2) {
        int i6;
        Integer num;
        int iHashCode = str.hashCode();
        h0 h0Var = h0.EASY;
        h0 h0Var2 = h0.ONE_UI;
        h0 h0Var3 = h0.HOME_ONLY;
        switch (iHashCode) {
            case -1749818191:
                if (str.equals("Rows_homeOnly")) {
                    g(xmlPullParser, h0Var3, z2);
                    break;
                }
                break;
            case -1680592963:
                if (str.equals("Columns")) {
                    c(xmlPullParser, h0Var2, z2);
                    break;
                }
                break;
            case -1624706026:
                if (str.equals("FolderGrid_homeOnly")) {
                    e(xmlPullParser, h0Var3);
                    break;
                }
                break;
            case -1473549916:
                if (str.equals("ScreenIndex_homeOnly")) {
                    d(xmlPullParser, h0Var3, z2);
                    break;
                }
                break;
            case -1433116768:
                if (str.equals("PageCount")) {
                    f(xmlPullParser, h0Var2, z2);
                    break;
                }
                break;
            case -751474966:
                if (str.equals("PageCount_homeOnly")) {
                    f(xmlPullParser, h0Var3, z2);
                    break;
                }
                break;
            case 2553337:
                if (str.equals("Rows")) {
                    g(xmlPullParser, h0Var2, z2);
                    break;
                }
                break;
            case 50511102:
                if (str.equals("category") && xmlPullParser.next() == 4) {
                    String text = xmlPullParser.getText();
                    gi.k.l(text, "categories");
                    List listD0 = dn.n.D0(text, new String[]{","});
                    this.f15095n = listD0;
                    LogTagBuildersKt.info(this, "restore category : " + listD0);
                }
                break;
            case 79724865:
                if (str.equals("PageCount_easy")) {
                    f(xmlPullParser, h0Var, z2);
                    break;
                }
                break;
            case 626499223:
                if (str.equals("home_grid_list") && xmlPullParser.next() == 4) {
                    String text2 = xmlPullParser.getText();
                    gi.k.l(text2, "grids");
                    if (!(text2.length() == 0)) {
                        BnrUtils bnrUtils = BnrUtils.INSTANCE;
                        bnrUtils.setHomeGrid(dn.n.D0(text2, new String[]{","}));
                        LogTagBuildersKt.info(this, "restore homeGrid : " + bnrUtils.getHomeGrid());
                        break;
                    }
                }
                break;
            case 823224173:
                if (str.equals("Columns_homeOnly")) {
                    c(xmlPullParser, h0Var3, z2);
                    break;
                }
                break;
            case 847924691:
                if (str.equals("expand_hotseat_size")) {
                    if ((((PreferenceDataSource) this.f15094m.get(0)).getHomeUp().getEnabled().getValue().getEnabled() || BnrUtils.INSTANCE.getNeedToRestoreHomeup()) && xmlPullParser.next() == 4) {
                        Rune.Companion companion = Rune.Companion;
                        boolean z3 = companion.getSUPPORT_FOLDABLE_COVER_HOME() && companion.getHOME_SUPPORT_TASKBAR() && (num = (Integer) ((GlobalSettingsDataSource) this.f15092k.getValue()).get(GlobalSettingKeys.INSTANCE.getTASK_BAR_ENABLED()).getValue()) != null && num.intValue() == 1;
                        Context context = this.f15088e;
                        if (z3) {
                            i6 = 8;
                        } else {
                            i6 = companion.getSUPPORT_TABLET_TYPE() && l.c(context) >= 10.0d ? 14 : (companion.getSUPPORT_FOLDABLE_COVER_HOME() || companion.getSUPPORT_TABLET_TYPE()) ? 12 : 9;
                        }
                        int i10 = Integer.parseInt(xmlPullParser.getText());
                        kotlin.jvm.internal.x xVar = new kotlin.jvm.internal.x();
                        if (i6 > i10) {
                            i6 = i10;
                        }
                        xVar.f16617e = i6;
                        int i11 = companion.getSUPPORT_TABLET_TYPE() && l.c(context) >= 10.0d ? 14 : (companion.getSUPPORT_FOLDABLE_COVER_HOME() || companion.getSUPPORT_TABLET_TYPE()) ? 8 : 5;
                        if (xVar.f16617e <= i11) {
                            LogTagBuildersKt.info(this, "Expanded hotseat same or smaller than default hotseat sizetherefore restoring to default hotseat size: " + i11);
                            xVar.f16617e = i11;
                        }
                        LogTagBuildersKt.info(this, "restore ExpandHotseatCount : " + xVar.f16617e);
                        BuildersKt__Builders_commonKt.launch$default(this.f15093l, null, null, new o(this, xVar, null), 3, null);
                    }
                    break;
                }
                break;
            case 927527163:
                if (str.equals("ScreenIndex_easy")) {
                    d(xmlPullParser, h0Var, z2);
                    break;
                }
                break;
            case 1165037812:
                if (str.equals("FolderGrid")) {
                    e(xmlPullParser, h0Var2);
                    break;
                }
                break;
            case 1604289446:
                if (str.equals("ScreenIndex")) {
                    d(xmlPullParser, h0Var2, z2);
                    break;
                }
                break;
        }
    }

    public final void c(XmlPullParser xmlPullParser, h0 h0Var, boolean z2) {
        if ((z2 || !gi.k.d(this.f15090i.get(h0Var), Boolean.TRUE)) && xmlPullParser.next() == 4) {
            int i6 = Integer.parseInt(xmlPullParser.getText());
            this.f15098q = i6;
            int i10 = this.f15097p;
            if (i10 != -1) {
                h(i6, i10, (PreferenceDataSource) this.f15094m.get(h0Var.ordinal()));
                this.f15098q = -1;
                this.f15097p = -1;
            }
        }
    }

    public final void d(XmlPullParser xmlPullParser, h0 h0Var, boolean z2) {
        if ((z2 || !gi.k.d(this.f15090i.get(h0Var), Boolean.TRUE)) && xmlPullParser.next() == 4) {
            Integer num = (Integer) this.f15096o.get(h0Var);
            if (num == null) {
                num = 0;
            }
            int iIntValue = num.intValue();
            kotlin.jvm.internal.x xVar = new kotlin.jvm.internal.x();
            int i6 = Integer.parseInt(xmlPullParser.getText());
            xVar.f16617e = i6;
            if (i6 < 0) {
                LogTagBuildersKt.info(this, "restore defaultPage error - " + i6);
                xVar.f16617e = 0;
            } else if (i6 > iIntValue) {
                LogTagBuildersKt.info(this, "restore defaultPage error - expect:" + i6 + ", pageCount:" + iIntValue);
                xVar.f16617e = Math.min(0, iIntValue + (-1));
            }
            LogTagBuildersKt.info(this, "restore defaultPage : " + h0Var + ", index-" + xVar.f16617e);
            BuildersKt__Builders_commonKt.launch$default(this.f15093l, null, null, new n(this, h0Var, xVar, null), 3, null);
        }
    }

    public final void e(XmlPullParser xmlPullParser, h0 h0Var) {
        if (xmlPullParser.next() != 4) {
            return;
        }
        kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
        String text = xmlPullParser.getText();
        gi.k.l(text, "parser.text");
        String upperCase = text.toUpperCase(Locale.ROOT);
        gi.k.l(upperCase, "this as java.lang.String).toUpperCase(Locale.ROOT)");
        zVar.f16619e = upperCase;
        ArrayList arrayList = new ArrayList();
        if (h0Var == h0.HOME_ONLY) {
            arrayList.add(1);
        } else if (this.f15095n.contains("home")) {
            arrayList.add(0);
            arrayList.add(1);
        } else {
            zVar.f16619e = "3X4";
            arrayList.add(0);
        }
        BuildersKt__Builders_commonKt.launch$default(this.f15093l, null, null, new p(arrayList, this, zVar, null), 3, null);
        LogTagBuildersKt.info(this, "[" + this.f15089h.name() + "] restore FolderGrid : " + h0Var + ", " + zVar.f16619e);
    }

    public final void f(XmlPullParser xmlPullParser, h0 h0Var, boolean z2) {
        if ((z2 || !gi.k.d(this.f15090i.get(h0Var), Boolean.TRUE)) && xmlPullParser.next() == 4) {
            int i6 = Integer.parseInt(xmlPullParser.getText());
            this.f15096o.put(h0Var, Integer.valueOf(i6));
            LogTagBuildersKt.info(this, "restore pageCount : " + h0Var + ", " + i6);
        }
    }

    public final void g(XmlPullParser xmlPullParser, h0 h0Var, boolean z2) {
        if ((z2 || !gi.k.d(this.f15090i.get(h0Var), Boolean.TRUE)) && xmlPullParser.next() == 4) {
            int i6 = Integer.parseInt(xmlPullParser.getText());
            this.f15097p = i6;
            int i10 = this.f15098q;
            if (i10 != -1) {
                h(i10, i6, (PreferenceDataSource) this.f15094m.get(h0Var.ordinal()));
                this.f15098q = -1;
                this.f15097p = -1;
            }
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f15091j;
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
    public final void h(int i6, int i10, PreferenceDataSource preferenceDataSource) {
        kotlin.jvm.internal.x xVar = new kotlin.jvm.internal.x();
        xVar.f16617e = i6;
        kotlin.jvm.internal.x xVar2 = new kotlin.jvm.internal.x();
        xVar2.f16617e = i10;
        LogTagBuildersKt.info(this, "restoreGrid : " + xVar.f16617e + "x" + i10);
        DisplayType displayType = DisplayType.COVER;
        Context context = this.f15088e;
        DisplayType displayType2 = this.f15089h;
        List<Point> foldableCoverGridList = displayType2 == displayType ? GridList.INSTANCE.getFoldableCoverGridList() : l.b(context);
        BnrUtils bnrUtils = BnrUtils.INSTANCE;
        if (bnrUtils.isNeededToRestoreHomeUpGrid(foldableCoverGridList, xVar.f16617e, xVar2.f16617e, this.f15089h, true)) {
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
                xVar2.f16617e = 5;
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
            String sharedPreferencesFileName = preferenceDataSource.getSharedPreferencesFileName();
            int i14 = xVar.f16617e;
            int i15 = xVar2.f16617e;
            StringBuilder sbM = i4.e.m("[", strName, "] restore default HomeGrid : ", sharedPreferencesFileName, ", ");
            sbM.append(i14);
            sbM.append("x");
            sbM.append(i15);
            LogTagBuildersKt.info(this, sbM.toString());
            BuildersKt__Builders_commonKt.launch$default(this.f15093l, null, null, new q(preferenceDataSource, xVar, this, xVar2, null), 3, null);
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
        String sharedPreferencesFileName2 = preferenceDataSource.getSharedPreferencesFileName();
        int i21 = xVar.f16617e;
        int i22 = xVar2.f16617e;
        StringBuilder sbM2 = i4.e.m("[", strName2, "] restore HomeGrid : ", sharedPreferencesFileName2, ", ");
        sbM2.append(i21);
        sbM2.append("x");
        sbM2.append(i22);
        LogTagBuildersKt.info(this, sbM2.toString());
        if (displayType2 == DisplayType.MAIN) {
            BuildersKt__Builders_commonKt.launch$default(this.f15093l, null, null, new r(preferenceDataSource, xVar, this, xVar2, null), 3, null);
        } else {
            BuildersKt__Builders_commonKt.launch$default(this.f15093l, null, null, new s(preferenceDataSource, xVar, this, xVar2, null), 3, null);
        }
    }
}
