package v8;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.os.UserHandle;
import android.util.SparseArray;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BitmapExtensionKt;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.IconBaseInfo;
import com.honeyspace.common.utils.ThreadVerifier;
import com.honeyspace.data.db.IconDB;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.SemWrapperKt;
import com.honeyspace.sdk.database.entity.IconData;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.sdk.cover.ScoverState;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.channels.BufferOverflow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class i0 implements LogTag {
    public String A;
    public Integer B;
    public Integer C;
    public int D;
    public int E;
    public int F;
    public int G;
    public int H;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f24300e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final IconDB f24301h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineScope f24302i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CoroutineDispatcher f24303j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CoroutineDispatcher f24304k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final GlobalSettingsDataSource f24305l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final OpenThemeDataSource f24306m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f24307n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final LinkedHashMap f24308o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final MutableSharedFlow f24309p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final SharedFlow f24310q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final MutableSharedFlow f24311r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final SharedFlow f24312s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final MutableSharedFlow f24313t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final SharedFlow f24314u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final LauncherApps f24315v;
    public final mm.j w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public Job f24316x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public um.a f24317y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final mm.j f24318z;

    @Inject
    public i0(@ApplicationContext Context context, IconDB iconDB, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, GlobalSettingsDataSource globalSettingsDataSource, OpenThemeDataSource openThemeDataSource, BroadcastDispatcher broadcastDispatcher) {
        gi.k.m(context, "context");
        gi.k.m(iconDB, "iconDB");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(coroutineDispatcher, "ioDispatcher");
        gi.k.m(coroutineDispatcher2, "mainImmediateDispatcher");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(openThemeDataSource, "openThemeDataSource");
        gi.k.m(broadcastDispatcher, "broadcastDispatcher");
        this.f24300e = context;
        this.f24301h = iconDB;
        this.f24302i = coroutineScope;
        this.f24303j = coroutineDispatcher;
        this.f24304k = coroutineDispatcher2;
        this.f24305l = globalSettingsDataSource;
        this.f24306m = openThemeDataSource;
        this.f24307n = "IconCache";
        this.f24308o = new LinkedHashMap();
        MutableSharedFlow MutableSharedFlow = SharedFlowKt.MutableSharedFlow(0, 64, BufferOverflow.SUSPEND);
        this.f24309p = MutableSharedFlow;
        this.f24310q = FlowKt.asSharedFlow(MutableSharedFlow);
        BufferOverflow bufferOverflow = BufferOverflow.DROP_OLDEST;
        MutableSharedFlow MutableSharedFlow2 = SharedFlowKt.MutableSharedFlow(0, 1, bufferOverflow);
        this.f24311r = MutableSharedFlow2;
        this.f24312s = FlowKt.asSharedFlow(MutableSharedFlow2);
        MutableSharedFlow MutableSharedFlow3 = SharedFlowKt.MutableSharedFlow(0, 1, bufferOverflow);
        this.f24313t = MutableSharedFlow3;
        this.f24314u = FlowKt.asSharedFlow(MutableSharedFlow3);
        Object systemService = context.getSystemService((Class<Object>) LauncherApps.class);
        gi.k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
        this.f24315v = (LauncherApps) systemService;
        this.w = gi.k.G(q.a.F);
        this.f24318z = gi.k.G(new g1.y(24, this));
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        this.A = (String) globalSettingsDataSource.get(globalSettingKeys.getWALLPAPER_THEME_COLOR()).getValue();
        this.B = (Integer) globalSettingsDataSource.get(globalSettingKeys.getCOLOR_THEME_APP_ICON()).getValue();
        this.C = (Integer) globalSettingsDataSource.get(globalSettingKeys.getFONT_STYLE()).getValue();
        this.D = context.getResources().getConfiguration().densityDpi;
        Configuration configuration = context.getResources().getConfiguration();
        gi.k.l(configuration, "context.resources.configuration");
        this.E = SemWrapperKt.getSemDisplayDeviceType(configuration);
        this.F = IconBaseInfo.INSTANCE.getIconDensity();
        this.G = context.getResources().getConfiguration().mnc;
        this.H = context.getResources().getConfiguration().mcc;
        FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke("android.intent.action.LOCALE_CHANGED"), new j(this, null)), coroutineScope);
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(globalSettingKeys.getWALLPAPER_THEME_COLOR()), new k(this, null)), coroutineScope);
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(globalSettingKeys.getCOLOR_THEME_APP_ICON()), new l(this, null)), coroutineScope);
        FlowKt.launchIn(FlowKt.onEach(openThemeDataSource.getThemeUpdateEvent(), new m(this, null)), coroutineScope);
        FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke("android.intent.action.CONFIGURATION_CHANGED"), new n(this, null)), coroutineScope);
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(globalSettingKeys.getMINIMAL_BATTERY_USE()), new o(this, null)), coroutineScope);
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(globalSettingKeys.getFONT_STYLE()), new p(this, null)), coroutineScope);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    public static final Object a(i0 i0Var, ComponentKey componentKey, boolean z2, Continuation continuation) {
        q qVar;
        Object obj;
        Bitmap bitmapCopyWithConfig;
        i0Var.getClass();
        if (continuation instanceof q) {
            qVar = (q) continuation;
            int i6 = qVar.f24340j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                qVar.f24340j = i6 - Integer.MIN_VALUE;
            } else {
                qVar = new q(i0Var, continuation);
            }
        } else {
            qVar = new q(i0Var, continuation);
        }
        Object obj2 = qVar.f24338h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = qVar.f24340j;
        try {
            if (i10 == 0) {
                uh.a.l0(obj2);
                ThreadVerifier.Companion.assertNonMainThread();
                PackageInfo packageInfoT = i0Var.t(componentKey);
                if (packageInfoT == null) {
                    return mm.n.f17980a;
                }
                synchronized (i0Var.f24308o) {
                    obj = i0Var.f24308o.get(componentKey);
                }
                int iconDensity = IconBaseInfo.INSTANCE.getIconDensity();
                IconAndLabel iconAndLabel = (IconAndLabel) obj;
                LogTagBuildersKt.info(i0Var, "add icon DB: [" + componentKey + "] - " + obj + " | " + z2 + " | " + iconDensity + " | " + gi.k.d(iconAndLabel != null ? iconAndLabel.getIcon() : null, (Bitmap) i0Var.w.getValue()));
                if (iconAndLabel != null && !gi.k.d(iconAndLabel.getIcon(), (Bitmap) i0Var.w.getValue())) {
                    String strFlattenToShortString = componentKey.getComponentName().flattenToShortString();
                    gi.k.l(strFlattenToShortString, "componentKey.componentName.flattenToShortString()");
                    int userId = componentKey.getUserId();
                    long j10 = packageInfoT.lastUpdateTime;
                    long jB = p0.a.b(packageInfoT);
                    Bitmap icon = iconAndLabel.getIcon();
                    Bitmap icon2 = iconAndLabel.getIcon();
                    int iQ = (icon2 == null || (bitmapCopyWithConfig = BitmapExtensionKt.copyWithConfig(icon2, Bitmap.Config.ARGB_8888)) == null) ? 0 : q(bitmapCopyWithConfig);
                    String string = iconAndLabel.getLabel().toString();
                    String languageTags = i0Var.f24300e.getResources().getConfiguration().getLocales().toLanguageTags();
                    gi.k.l(languageTags, "context.resources.config….locales.toLanguageTags()");
                    um.c rVar = new r(i0Var, new IconData(strFlattenToShortString, userId, j10, jB, icon, iQ, string, languageTags, i0Var.v()), null);
                    qVar.f24337e = i0Var;
                    qVar.f24340j = 1;
                    if (i0Var.A("insert", rVar, qVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                i0 i0Var2 = qVar.f24337e;
                uh.a.l0(obj2);
                ((mm.h) obj2).getClass();
            }
        } catch (Exception e3) {
            LogTagBuildersKt.warn(i0Var, "insert fail : " + e3);
        }
        return mm.n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:24:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:19:0x0097 -> B:20:0x00ac). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x00cc -> B:50:0x01ef). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:34:0x0167 -> B:35:0x016d). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object b(v8.i0 r19, kotlin.coroutines.Continuation r20) {
        /*
            Method dump skipped, instruction units count: 533
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: v8.i0.b(v8.i0, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public static final boolean i(i0 i0Var, Configuration configuration) {
        i0Var.getClass();
        return (configuration.mcc == i0Var.H && configuration.mnc == i0Var.G) ? false : true;
    }

    public static final boolean j(i0 i0Var, Configuration configuration) {
        i0Var.getClass();
        return !Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() || i0Var.E == configuration.semDisplayDeviceType || i0Var.F < IconBaseInfo.INSTANCE.getIconDensity();
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00be A[LOOP:1: B:18:0x006c->B:34:0x00be, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:55:0x00ca A[EDGE_INSN: B:55:0x00ca->B:36:0x00ca BREAK  A[LOOP:1: B:18:0x006c->B:34:0x00be], SYNTHETIC] */
    public static int q(Bitmap bitmap) {
        int i6;
        int i10;
        int i11;
        char c3;
        double dSqrt = Math.sqrt(((double) (bitmap.getHeight() * bitmap.getWidth())) / 20.0d);
        int i12 = dSqrt < 1.0d ? 1 : (int) dSqrt;
        float[] fArr = new float[3];
        Arrays.fill(fArr, 0.0f);
        float[] fArr2 = new float[360];
        Arrays.fill(fArr2, 0.0f);
        char c7 = 20;
        int[] iArr = new int[20];
        int i13 = 0;
        Arrays.fill(iArr, 0);
        an.a aVarT0 = k9.c.T0(k9.c.X0(0, bitmap.getHeight()), i12);
        int i14 = -1;
        int i15 = aVarT0.f533e;
        int i16 = aVarT0.f534h;
        int i17 = aVarT0.f535i;
        if ((i17 <= 0 || i15 > i16) && (i17 >= 0 || i16 > i15)) {
            i6 = 0;
            i10 = 0;
        } else {
            int i18 = 0;
            float f10 = -1.0f;
            while (true) {
                an.a aVarT1 = k9.c.T0(k9.c.X0(i13, bitmap.getWidth()), i12);
                int i19 = aVarT1.f533e;
                int i20 = aVarT1.f534h;
                int i21 = aVarT1.f535i;
                if ((i21 > 0 && i19 <= i20) || (i21 < 0 && i20 <= i19)) {
                    while (true) {
                        int pixel = bitmap.getPixel(i19, i15);
                        if (Color.alpha(pixel) >= 128) {
                            i11 = i12;
                            int iArgb = Color.argb(ScoverState.TYPE_NFC_SMART_COVER, Color.red(pixel), Color.green(pixel), Color.blue(pixel));
                            Color.colorToHSV(iArgb, fArr);
                            int i22 = (int) fArr[0];
                            if (i22 >= 0 && i22 < 360) {
                                c3 = 20;
                                if (i18 < 20) {
                                    iArr[i18] = iArgb;
                                    i18++;
                                }
                                float f11 = fArr2[i22] + (fArr[1] * fArr[2]);
                                fArr2[i22] = f11;
                                if (f11 > f10) {
                                    f10 = f11;
                                    i14 = i22;
                                }
                            }
                            if (i19 != i20) {
                                break;
                            }
                            i19 += i21;
                            i12 = i11;
                        } else {
                            i11 = i12;
                        }
                        c3 = 20;
                        if (i19 != i20) {
                            break;
                            break;
                        }
                        i19 += i21;
                        i12 = i11;
                    }
                } else {
                    i11 = i12;
                    c3 = c7;
                }
                if (i15 == i16) {
                    break;
                }
                i15 += i17;
                c7 = c3;
                i12 = i11;
                i13 = 0;
            }
            i10 = i18;
            i6 = 0;
        }
        int iArgb2 = Color.argb(ScoverState.TYPE_NFC_SMART_COVER, i6, i6, i6);
        SparseArray sparseArray = new SparseArray();
        float f12 = -1.0f;
        for (int i23 = i6; i23 < i10; i23++) {
            int i24 = iArr[i23];
            Color.colorToHSV(i24, fArr);
            if (((int) fArr[i6]) == i14) {
                float f13 = fArr[1];
                float f14 = fArr[2];
                int i25 = ((int) (100 * f13)) + ((int) (10000 * f14));
                float fFloatValue = f13 * f14;
                Float f15 = (Float) sparseArray.get(i25);
                if (f15 != null) {
                    fFloatValue += f15.floatValue();
                }
                sparseArray.put(i25, Float.valueOf(fFloatValue));
                if (fFloatValue > f12) {
                    iArgb2 = i24;
                    f12 = fFloatValue;
                }
            }
        }
        return iArgb2;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object A(String str, um.c cVar, Continuation continuation) {
        e0 e0Var;
        Object objN;
        if (continuation instanceof e0) {
            e0Var = (e0) continuation;
            int i6 = e0Var.f24269k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                e0Var.f24269k = i6 - Integer.MIN_VALUE;
            } else {
                e0Var = new e0(this, continuation);
            }
        } else {
            e0Var = new e0(this, continuation);
        }
        Object obj = e0Var.f24267i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = e0Var.f24269k;
        try {
            if (i10 == 0) {
                uh.a.l0(obj);
                e0Var.f24265e = this;
                e0Var.f24266h = str;
                e0Var.f24269k = 1;
                if (cVar.invoke(e0Var) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                str = e0Var.f24266h;
                this = e0Var.f24265e;
                uh.a.l0(obj);
            }
            objN = mm.n.f17980a;
        } catch (Throwable th2) {
            objN = uh.a.n(th2);
        }
        Throwable thA = mm.h.a(objN);
        if (thA != null) {
            LogTagBuildersKt.warn(this, "Error occurred while " + str + ". - " + thA);
        }
        return objN;
    }

    public final IconAndLabel B(LauncherActivityInfo launcherActivityInfo, ComponentKey componentKey) {
        Bitmap bitmapCopy;
        IconAndLabel iconAndLabel;
        IconBaseInfo iconBaseInfo = IconBaseInfo.INSTANCE;
        Drawable drawableSemGetBadgedIconForIconTray = launcherActivityInfo.semGetBadgedIconForIconTray(iconBaseInfo.getIconDensity());
        if (drawableSemGetBadgedIconForIconTray == null) {
            drawableSemGetBadgedIconForIconTray = launcherActivityInfo.getBadgedIcon(iconBaseInfo.getIconDensity());
        }
        if (drawableSemGetBadgedIconForIconTray == null || (bitmapCopy = k9.a.v0(drawableSemGetBadgedIconForIconTray, iconBaseInfo.getRequiredIconSize(), iconBaseInfo.getRequiredIconSize(), 4).copy(Bitmap.Config.HARDWARE, false)) == null) {
            bitmapCopy = (Bitmap) this.w.getValue();
        }
        if (bitmapCopy == null) {
            return null;
        }
        synchronized (this.f24308o) {
            CharSequence label = launcherActivityInfo.getLabel();
            gi.k.l(label, "info.label");
            iconAndLabel = new IconAndLabel(bitmapCopy, label);
            this.f24308o.put(componentKey, iconAndLabel);
        }
        BuildersKt__Builders_commonKt.launch$default(this.f24302i, this.f24303j, null, new g0(this, componentKey, null), 2, null);
        return iconAndLabel;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0062  */
    /* JADX WARN: Code duplicated, block: B:28:0x008b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:30:? A[LOOP:0: B:20:0x005c->B:30:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object C(String str, UserHandle userHandle, List list, Continuation continuation) {
        h0 h0Var;
        i0 i0Var;
        Iterator it;
        ComponentKey componentKey;
        if (continuation instanceof h0) {
            h0Var = (h0) continuation;
            int i6 = h0Var.f24287k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                h0Var.f24287k = i6 - Integer.MIN_VALUE;
            } else {
                h0Var = new h0(this, continuation);
            }
        } else {
            h0Var = new h0(this, continuation);
        }
        Object obj = h0Var.f24285i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = h0Var.f24287k;
        if (i10 != 0) {
            if (i10 == 1) {
                list = (List) h0Var.f24284h;
                this = h0Var.f24283e;
                uh.a.l0(obj);
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                it = (Iterator) h0Var.f24284h;
                i0Var = h0Var.f24283e;
                uh.a.l0(obj);
            }
            while (it.hasNext()) {
                LauncherActivityInfo launcherActivityInfo = (LauncherActivityInfo) it.next();
                ComponentName componentName = launcherActivityInfo.getComponentName();
                gi.k.l(componentName, "it.componentName");
                UserHandle user = launcherActivityInfo.getUser();
                gi.k.l(user, "it.user");
                componentKey = new ComponentKey(componentName, user);
                h0Var.f24283e = i0Var;
                h0Var.f24284h = it;
                h0Var.f24287k = 2;
                if (i0Var.w(componentKey, h0Var) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        h0Var.f24283e = this;
        h0Var.f24284h = list;
        h0Var.f24287k = 1;
        if (z(str, userHandle, h0Var) == coroutine_suspended) {
            return coroutine_suspended;
        }
        i0Var = this;
        it = list.iterator();
        while (it.hasNext()) {
            LauncherActivityInfo launcherActivityInfo2 = (LauncherActivityInfo) it.next();
            ComponentName componentName2 = launcherActivityInfo2.getComponentName();
            gi.k.l(componentName2, "it.componentName");
            UserHandle user2 = launcherActivityInfo2.getUser();
            gi.k.l(user2, "it.user");
            componentKey = new ComponentKey(componentName2, user2);
            h0Var.f24283e = i0Var;
            h0Var.f24284h = it;
            h0Var.f24287k = 2;
            if (i0Var.w(componentKey, h0Var) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f24307n;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object p(String str, Continuation continuation) {
        t tVar;
        if (continuation instanceof t) {
            tVar = (t) continuation;
            int i6 = tVar.f24357j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                tVar.f24357j = i6 - Integer.MIN_VALUE;
            } else {
                tVar = new t(this, continuation);
            }
        } else {
            tVar = new t(this, continuation);
        }
        Object obj = tVar.f24355h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = tVar.f24357j;
        if (i10 != 0) {
            if (i10 == 1) {
                this = tVar.f24354e;
                uh.a.l0(obj);
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        LogTagBuildersKt.infoToFile$default(this, this.f24300e, this.f24302i, android.support.v4.media.e.q("clearIconCacheAndDB - reason: ", str), null, 8, null);
        CoroutineDispatcher coroutineDispatcher = this.f24303j;
        v vVar = new v(this, null);
        tVar.f24354e = this;
        tVar.f24357j = 1;
        if (BuildersKt.withContext(coroutineDispatcher, vVar, tVar) == coroutine_suspended) {
            return coroutine_suspended;
        }
        synchronized (this.f24308o) {
            this.f24308o.clear();
        }
        um.a aVar = this.f24317y;
        if (aVar != null) {
            aVar.mo181invoke();
        }
        MutableSharedFlow mutableSharedFlow = this.f24313t;
        mm.n nVar = mm.n.f17980a;
        tVar.f24354e = null;
        tVar.f24357j = 2;
        if (mutableSharedFlow.emit(nVar, tVar) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }

    public final boolean r() {
        Integer num = (Integer) this.f24305l.get(GlobalSettingKeys.INSTANCE.getDISPLAY_NIGHT_THEME()).getValue();
        return num == null || num.intValue() != 0;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0084  */
    public final Object s(ComponentKey componentKey, boolean z2, boolean z3, Continuation continuation) {
        ComponentKey componentKey2;
        synchronized (this.f24308o) {
            if (z2) {
                try {
                    Integer num = this.B;
                    if (num != null && num.intValue() == 0) {
                        LinkedHashMap linkedHashMap = this.f24308o;
                        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                        for (Map.Entry entry : linkedHashMap.entrySet()) {
                            if (((ComponentKey) entry.getKey()).equalsTo(componentKey.getPackageName(), componentKey.getUser())) {
                                linkedHashMap2.put(entry.getKey(), entry.getValue());
                            }
                        }
                        ArrayList arrayList = new ArrayList(linkedHashMap2.size());
                        Iterator it = linkedHashMap2.entrySet().iterator();
                        while (it.hasNext()) {
                            arrayList.add((ComponentKey) ((Map.Entry) it.next()).getKey());
                        }
                        if (arrayList.size() == 1) {
                            componentKey2 = (ComponentKey) arrayList.get(0);
                        } else {
                            componentKey2 = componentKey;
                        }
                    } else {
                        componentKey2 = componentKey;
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            } else {
                componentKey2 = componentKey;
            }
            if (this.f24308o.containsKey(componentKey2)) {
                IconAndLabel iconAndLabel = (IconAndLabel) this.f24308o.get(componentKey2);
                if (!gi.k.d(iconAndLabel != null ? iconAndLabel.getIcon() : null, (Bitmap) this.w.getValue())) {
                    return this.f24308o.get(componentKey2);
                }
            }
            return BuildersKt.withContext(z3 ? this.f24304k : this.f24303j, new w(z3, this, componentKey, z2, null), continuation);
        }
    }

    public final PackageInfo t(ComponentKey componentKey) {
        try {
            return this.f24300e.getPackageManager().semGetPackageInfoAsUser(componentKey.getPackageName(), AppTransitionParams.TransitionParams.FLAG_CROP, componentKey.getUserId());
        } catch (PackageManager.NameNotFoundException unused) {
            LogTagBuildersKt.errorInfo(this, "getPackageInfoAsUser - NameNotFoundException(" + componentKey.getPackageName() + ")");
            return null;
        }
    }

    public final SharedPreferences u() {
        return (SharedPreferences) this.f24318z.getValue();
    }

    public final String v() {
        Integer num = this.B;
        String str = (num != null && num.intValue() == 1) ? this.A : "";
        return this.f24306m.getIconPackage() + "|" + r() + "|" + str;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0015  */
    public final Object w(ComponentKey componentKey, Continuation continuation) {
        x xVar;
        Object next;
        IconAndLabel iconAndLabel;
        LauncherApps launcherApps = this.f24315v;
        if (continuation instanceof x) {
            xVar = (x) continuation;
            int i6 = xVar.f24371k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                xVar.f24371k = i6 - Integer.MIN_VALUE;
            } else {
                xVar = new x(this, continuation);
            }
        } else {
            xVar = new x(this, continuation);
        }
        Object objX = xVar.f24369i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = xVar.f24371k;
        try {
            if (i10 == 0) {
                uh.a.l0(objX);
                List<LauncherActivityInfo> activityList = launcherApps.getActivityList(componentKey.getPackageName(), componentKey.getUser());
                gi.k.l(activityList, "it");
                Iterator<T> it = activityList.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!gi.k.d(((LauncherActivityInfo) next).getComponentName(), componentKey.getComponentName()));
                LauncherActivityInfo launcherActivityInfoResolveActivity = (LauncherActivityInfo) next;
                if (launcherActivityInfoResolveActivity == null) {
                    Intent intent = new Intent("android.intent.action.MAIN");
                    intent.addCategory("android.intent.category.LAUNCHER");
                    intent.setComponent(componentKey.getComponentName());
                    launcherActivityInfoResolveActivity = launcherApps.resolveActivity(intent, componentKey.getUser());
                }
                if (launcherActivityInfoResolveActivity != null) {
                    xVar.f24367e = this;
                    xVar.f24368h = componentKey;
                    xVar.f24371k = 1;
                    objX = B(launcherActivityInfoResolveActivity, componentKey);
                    if (objX == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    iconAndLabel = (IconAndLabel) objX;
                } else {
                    xVar.f24367e = this;
                    xVar.f24368h = componentKey;
                    xVar.f24371k = 2;
                    objX = x(componentKey);
                    if (objX == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    iconAndLabel = (IconAndLabel) objX;
                }
            } else if (i10 == 1) {
                ComponentKey componentKey2 = xVar.f24368h;
                i0 i0Var = xVar.f24367e;
                uh.a.l0(objX);
                iconAndLabel = (IconAndLabel) objX;
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ComponentKey componentKey3 = xVar.f24368h;
                i0 i0Var2 = xVar.f24367e;
                uh.a.l0(objX);
                iconAndLabel = (IconAndLabel) objX;
            }
            return iconAndLabel;
        } catch (Exception e3) {
            if (e3 instanceof PackageManager.NameNotFoundException ? true : e3 instanceof NullPointerException ? true : e3 instanceof IllegalArgumentException) {
                LogTagBuildersKt.info(this, "loadingFromSystem - " + componentKey + ", " + e3);
                return null;
            }
            LogTagBuildersKt.warn(this, "loadingFromSystem - " + componentKey + ", " + e3);
            return null;
        }
    }

    public final IconAndLabel x(ComponentKey componentKey) {
        ApplicationInfo applicationInfo;
        IconAndLabel iconAndLabel;
        PackageInfo packageInfoT = t(componentKey);
        if (packageInfoT == null || (applicationInfo = packageInfoT.applicationInfo) == null) {
            return null;
        }
        Drawable drawableSemGetApplicationIconForIconTray = this.f24300e.getPackageManager().semGetApplicationIconForIconTray(applicationInfo, 1);
        gi.k.l(drawableSemGetApplicationIconForIconTray, "context.packageManager.s…UIRCLE_MODE\n            )");
        IconBaseInfo iconBaseInfo = IconBaseInfo.INSTANCE;
        Bitmap bitmapCopy = k9.a.v0(drawableSemGetApplicationIconForIconTray, iconBaseInfo.getRequiredIconSize(), iconBaseInfo.getRequiredIconSize(), 4).copy(Bitmap.Config.HARDWARE, false);
        synchronized (this.f24308o) {
            CharSequence charSequenceLoadLabel = applicationInfo.loadLabel(this.f24300e.getPackageManager());
            gi.k.l(charSequenceLoadLabel, "it.loadLabel(context.packageManager)");
            iconAndLabel = new IconAndLabel(bitmapCopy, charSequenceLoadLabel);
            this.f24308o.put(componentKey, iconAndLabel);
        }
        BuildersKt__Builders_commonKt.launch$default(this.f24302i, this.f24303j, null, new y(this, componentKey, null), 2, null);
        return iconAndLabel;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object y(UserHandle userHandle, Continuation continuation) {
        a0 a0Var;
        if (continuation instanceof a0) {
            a0Var = (a0) continuation;
            int i6 = a0Var.f24243i;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                a0Var.f24243i = i6 - Integer.MIN_VALUE;
            } else {
                a0Var = new a0(this, continuation);
            }
        } else {
            a0Var = new a0(this, continuation);
        }
        Object obj = a0Var.f24241e;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = a0Var.f24243i;
        if (i10 == 0) {
            uh.a.l0(obj);
            LogTagBuildersKt.info(this, "remove icon cache & DB by user : " + userHandle);
            synchronized (this.f24308o) {
                LinkedHashMap linkedHashMap = this.f24308o;
                LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                for (Map.Entry entry : linkedHashMap.entrySet()) {
                    if (gi.k.d(((ComponentKey) entry.getKey()).getUser(), userHandle)) {
                        linkedHashMap2.put(entry.getKey(), entry.getValue());
                    }
                }
                Iterator it = linkedHashMap2.keySet().iterator();
                while (it.hasNext()) {
                    this.f24308o.remove((ComponentKey) it.next());
                }
            }
            um.c b0Var = new b0(this, userHandle, null);
            a0Var.f24243i = 1;
            if (A("removeIconData", b0Var, a0Var) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            ((mm.h) obj).getClass();
        }
        return mm.n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object z(String str, UserHandle userHandle, Continuation continuation) {
        c0 c0Var;
        if (continuation instanceof c0) {
            c0Var = (c0) continuation;
            int i6 = c0Var.f24254i;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c0Var.f24254i = i6 - Integer.MIN_VALUE;
            } else {
                c0Var = new c0(this, continuation);
            }
        } else {
            c0Var = new c0(this, continuation);
        }
        Object obj = c0Var.f24252e;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c0Var.f24254i;
        if (i10 == 0) {
            uh.a.l0(obj);
            LogTagBuildersKt.info(this, "remove icon cache & DB : " + str + " " + userHandle);
            synchronized (this.f24308o) {
                LinkedHashMap linkedHashMap = this.f24308o;
                LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                for (Map.Entry entry : linkedHashMap.entrySet()) {
                    if (((ComponentKey) entry.getKey()).equalsTo(str, userHandle)) {
                        linkedHashMap2.put(entry.getKey(), entry.getValue());
                    }
                }
                Iterator it = linkedHashMap2.keySet().iterator();
                while (it.hasNext()) {
                    this.f24308o.remove((ComponentKey) it.next());
                }
            }
            um.c d0Var = new d0(this, str, userHandle, null);
            c0Var.f24254i = 1;
            if (A("removeIconDataByPackageName", d0Var, c0Var) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            ((mm.h) obj).getClass();
        }
        return mm.n.f17980a;
    }
}
