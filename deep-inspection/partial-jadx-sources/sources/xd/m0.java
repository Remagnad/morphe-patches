package xd;

import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.ImageView;
import android.widget.RemoteViews;
import com.android.systemui.shared.navigationbar.NavBarEvents;
import com.android.systemui.shared.rotation.RotationButtonController;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.sdk.source.entity.TaskbarEvent;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarButtonsLayout;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarGesturesLayout;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarKeyButtonView;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.function.Consumer;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class m0 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ r0 f25545e;

    public m0(r0 r0Var) {
        this.f25545e = r0Var;
    }

    /* JADX WARN: Code duplicated, block: B:232:0x04f0  */
    /* JADX WARN: Code duplicated, block: B:234:0x04f3 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:236:0x04f6  */
    /* JADX WARN: Code duplicated, block: B:237:0x04fc  */
    /* JADX WARN: Multi-variable type inference failed */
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
    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        boolean z2;
        int i6;
        Integer num;
        NavigationBarKeyButtonView navigationBarKeyButtonView;
        NavigationBarKeyButtonView navigationBarKeyButtonView2;
        NavigationBarKeyButtonView navigationBarKeyButtonView3;
        int i10;
        int i11;
        int i12;
        TaskbarEvent taskbarEvent = (TaskbarEvent) obj;
        boolean z3 = false;
        if (taskbarEvent instanceof TaskbarEvent.SystemUiStateChanged) {
            yd.c cVar = this.f25545e.L;
            if (cVar != null) {
                yd.b bVar = (yd.b) cVar;
                if ((((TaskbarEvent.SystemUiStateChanged) taskbarEvent).getStateFlags() & 2052) != 0) {
                    if (bVar.a().isShowing()) {
                        LogTagBuildersKt.info(bVar, "hide taskbar stash tips by power off");
                        bVar.a().hide();
                        bVar.f26089v = true;
                    }
                } else if (bVar.f26089v) {
                    if (!bVar.c() && !bVar.f26093i.j()) {
                        LogTagBuildersKt.info(bVar, "show taskbar stash tips by power on");
                        bVar.a().show();
                    }
                    bVar.f26089v = false;
                }
            }
            NavigationBarButtonsLayout navigationBarButtonsLayout = this.f25545e.F;
            if (navigationBarButtonsLayout == null) {
                gi.k.Z("navigationBarButtonsLayout");
                throw null;
            }
            navigationBarButtonsLayout.c();
            NavigationBarGesturesLayout navigationBarGesturesLayout = this.f25545e.J;
            if (navigationBarGesturesLayout == null) {
                gi.k.Z("navigationBarGesturesLayout");
                throw null;
            }
            long j10 = zl.b.f26454h;
            navigationBarGesturesLayout.f7205s = (256 & j10) != 0;
            navigationBarGesturesLayout.f7204r = (128 & j10) != 0;
            navigationBarGesturesLayout.f7206t = (j10 & QuickStepContract.SYSUI_STATE_BACK_DISABLED) != 0;
            navigationBarGesturesLayout.n();
            d dVar = this.f25545e.G;
            if (dVar == null) {
                gi.k.Z("navigationBarContextualLayout");
                throw null;
            }
            dVar.g();
            this.f25545e.u();
            TaskbarEvent.SystemUiStateChanged systemUiStateChanged = (TaskbarEvent.SystemUiStateChanged) taskbarEvent;
            if ((systemUiStateChanged.getStateFlags() & 2) != 0) {
                BuildersKt__Builders_commonKt.launch$default(this.f25545e.getHoneyPotScope(), null, null, new l0(this.f25545e, null), 3, null);
            }
            r0 r0Var = this.f25545e;
            r0Var.f25567m.onIMEWindowStatusChanged(systemUiStateChanged.getStateFlags(), ((Number) r0Var.l().S.getValue()).intValue(), ((Number) r0Var.l().U.getValue()).intValue());
            if ((systemUiStateChanged.getStateFlags() & 4) != 0) {
                this.f25545e.p(0, true);
            }
            r0 r0Var2 = this.f25545e;
            long stateFlags = systemUiStateChanged.getStateFlags();
            Object[] objArr = (r0Var2.U & 268435456) != 0;
            if (((stateFlags & 268435456) != 0) && objArr == false) {
                r0Var2.A.c(r0Var2.getContext().getResources().getDisplayMetrics().density);
                r0.s(r0Var2, 0, false, 63);
            }
            r0Var2.U = stateFlags;
        } else if (taskbarEvent instanceof TaskbarEvent.NavButtonsDarkIntensityChanged) {
            yd.c cVar2 = this.f25545e.L;
            if (cVar2 != null) {
                float darkIntensity = ((TaskbarEvent.NavButtonsDarkIntensityChanged) taskbarEvent).getDarkIntensity();
                ud.a aVar = ((yd.b) cVar2).f26092h;
                aVar.f23790m.b(darkIntensity);
                Drawable drawable = aVar.f23785h.getDrawable();
                LayerDrawable layerDrawable = drawable instanceof LayerDrawable ? (LayerDrawable) drawable : null;
                if (layerDrawable != null) {
                    Drawable drawable2 = layerDrawable.getDrawable(0);
                    if (drawable2 != null) {
                        drawable2.setAlpha((int) (ExtensionFloat.INSTANCE.comp(darkIntensity) * 255.0f));
                    }
                    Drawable drawable3 = layerDrawable.getDrawable(1);
                    if (drawable3 != null) {
                        drawable3.setAlpha((int) (darkIntensity * 255.0f));
                    }
                    layerDrawable.invalidateSelf();
                }
            }
            d dVar2 = this.f25545e.G;
            if (dVar2 == null) {
                gi.k.Z("navigationBarContextualLayout");
                throw null;
            }
            TaskbarEvent.NavButtonsDarkIntensityChanged navButtonsDarkIntensityChanged = (TaskbarEvent.NavButtonsDarkIntensityChanged) taskbarEvent;
            dVar2.f(navButtonsDarkIntensityChanged.getDarkIntensity());
            x0 x0Var = this.f25545e.f25568n;
            x0Var.f25599c = navButtonsDarkIntensityChanged.getDarkIntensity();
            Iterator it = x0Var.f25601e.iterator();
            while (it.hasNext()) {
                x0Var.a(((td.f) it.next()).f23047d);
            }
            Iterator it2 = x0Var.f25602f.iterator();
            while (it2.hasNext()) {
                x0Var.a(((td.f) it2.next()).f23047d);
            }
            ImageView imageView = this.f25545e.E;
            if (imageView == null) {
                gi.k.Z("allAppsButton");
                throw null;
            }
            Drawable drawable4 = imageView.getDrawable();
            LayerDrawable layerDrawable2 = drawable4 instanceof LayerDrawable ? (LayerDrawable) drawable4 : null;
            if (layerDrawable2 != null) {
                Drawable drawable5 = layerDrawable2.getDrawable(0);
                if (drawable5 != null) {
                    drawable5.setAlpha((int) ((1 - navButtonsDarkIntensityChanged.getDarkIntensity()) * 255.0f));
                }
                Drawable drawable6 = layerDrawable2.getDrawable(1);
                if (drawable6 != null) {
                    drawable6.setAlpha((int) (navButtonsDarkIntensityChanged.getDarkIntensity() * 255.0f));
                }
                layerDrawable2.invalidateSelf();
            }
        } else if (taskbarEvent instanceof TaskbarEvent.HandleNavigationBarEvent) {
            r0 r0Var3 = this.f25545e;
            NavBarEvents eventData = ((TaskbarEvent.HandleNavigationBarEvent) taskbarEvent).getEventData();
            r0Var3.getClass();
            LogTagBuildersKt.info(r0Var3, "HandleNavigationBarEvent: " + eventData.getEventType());
            NavBarEvents.EventType eventType = eventData.getEventType();
            int i13 = 102;
            switch (eventType == null ? -1 : o.f25550a[eventType.ordinal()]) {
                case 1:
                    if (!r0Var3.l().f7252i0) {
                        int appearance = eventData.getAppearance();
                        LogTagBuildersKt.info(r0Var3, "updateAppearance appearance:" + appearance);
                        MutableStateFlow state = HoneySharedDataKt.getState(r0Var3.f25562h, "RecentShowing");
                        boolean z9 = state != null && ((Boolean) state.getValue()).booleanValue();
                        if ((appearance & 64) == 0) {
                            if ((appearance & 128) == 0) {
                                if ((appearance & 2) != 0) {
                                    r0Var3.q();
                                } else if ((appearance & 256) == 0 || z9) {
                                    i13 = 0;
                                    z2 = true;
                                    i6 = i13;
                                    r0Var3.p(i6, z2);
                                } else {
                                    Integer num2 = (Integer) r0Var3.f25571q.get(GlobalSettingKeys.INSTANCE.getNAVIGATIONBAR_USE_THEME_DEFAULT()).getValue();
                                    if (!(num2 != null && num2.intValue() == 1)) {
                                        r0Var3.q();
                                    }
                                }
                            }
                            i6 = 51;
                            z2 = false;
                            r0Var3.p(i6, z2);
                        } else {
                            z2 = true;
                            i6 = i13;
                            r0Var3.p(i6, z2);
                        }
                        int appearance2 = eventData.getAppearance();
                        boolean z10 = ((appearance2 & 64) == 0 && (appearance2 & 128) == 0) ? false : true;
                        if (((Number) r0Var3.l().K.getValue()).intValue() == 1) {
                            td.f fVar = (td.f) r0Var3.f25568n.f25601e.peek();
                            if (fVar != null ? gi.k.d("com.samsung.android.game.gametools", fVar.f23045b) : false) {
                                GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
                                SettingsKey<Integer> enabled_game_double_swipe = globalSettingKeys.getENABLED_GAME_DOUBLE_SWIPE();
                                GlobalSettingsDataSource globalSettingsDataSource = r0Var3.f25571q;
                                Integer num3 = (Integer) globalSettingsDataSource.get(enabled_game_double_swipe).getValue();
                                if ((num3 == null || num3.intValue() != 0) && (num = (Integer) globalSettingsDataSource.get(globalSettingKeys.getSHOW_GAME_FLOATING_ICON()).getValue()) != null && num.intValue() == 0 && z10) {
                                    globalSettingsDataSource.put(globalSettingKeys.getSHOW_GAME_FLOATING_ICON(), 1);
                                }
                            }
                        }
                    }
                    break;
                case 2:
                    LogTagBuildersKt.info(r0Var3, "rotationLocked: " + eventData.getRotationLocked());
                    td.c cVar3 = td.c.f23038i;
                    if (cVar3 == null) {
                        cVar3 = new td.c();
                        td.c.f23038i = cVar3;
                    }
                    td.c cVar4 = cVar3;
                    boolean rotationLocked = eventData.getRotationLocked();
                    try {
                        cVar4.f23039e = rotationLocked;
                        Iterator it3 = cVar4.f23040h.iterator();
                        while (it3.hasNext()) {
                            ((Consumer) it3.next()).accept(Boolean.valueOf(rotationLocked));
                        }
                    } catch (Exception e3) {
                        LogTagBuildersKt.errorInfo(cVar4, "Failed to run onRotationLockedChanged() rotationLocked : " + rotationLocked);
                        e3.printStackTrace();
                    }
                    break;
                case 3:
                    Bundle iconBitmapBundle = eventData.getIconBitmapBundle();
                    gi.k.j(iconBitmapBundle);
                    td.b bVar2 = r0Var3.f25566l;
                    bVar2.getClass();
                    iconBitmapBundle.getBoolean("defaultIcon");
                    for (String str : bVar2.f23032c) {
                        bVar2.b(iconBitmapBundle, str);
                    }
                    bVar2.d();
                    NavigationBarButtonsLayout navigationBarButtonsLayout2 = r0Var3.F;
                    if (navigationBarButtonsLayout2 == null) {
                        gi.k.Z("navigationBarButtonsLayout");
                        throw null;
                    }
                    td.b bVar3 = navigationBarButtonsLayout2.f7179l;
                    if (bVar3 == null) {
                        gi.k.Z("taskbarIconResourceMapper");
                        throw null;
                    }
                    int length = bVar3.f23034e.length;
                    int i14 = 0;
                    while (true) {
                        LinkedHashMap linkedHashMap = navigationBarButtonsLayout2.f7180m;
                        if (i14 >= length) {
                            Integer[] numArr = bVar3.f23035f;
                            int length2 = numArr.length;
                            for (int i15 = 0; i15 < length2; i15++) {
                                int iIntValue = numArr[i15].intValue();
                                Drawable drawableA = bVar3.a(bVar3.f23033d[i15]);
                                if (drawableA != null && (navigationBarKeyButtonView2 = (NavigationBarKeyButtonView) linkedHashMap.get(Integer.valueOf(iIntValue))) != null) {
                                    navigationBarKeyButtonView2.setImageDrawable(drawableA);
                                }
                            }
                            navigationBarButtonsLayout2.f();
                            navigationBarButtonsLayout2.b(navigationBarButtonsLayout2.f7192z);
                            d dVar3 = r0Var3.G;
                            if (dVar3 == null) {
                                gi.k.Z("navigationBarContextualLayout");
                                throw null;
                            }
                            td.b bVar4 = dVar3.f25460s;
                            if (bVar4 == null) {
                                gi.k.Z("taskbarIconResourceMapper");
                                throw null;
                            }
                            int length3 = bVar4.f23037h.length;
                            for (int i16 = 0; i16 < length3; i16++) {
                                int iIntValue2 = bVar4.f23037h[i16].intValue();
                                Drawable drawableA2 = bVar4.a(bVar4.f23036g[i16]);
                                if (drawableA2 != null && (navigationBarKeyButtonView = (NavigationBarKeyButtonView) dVar3.f25464x.get(Integer.valueOf(iIntValue2))) != null) {
                                    navigationBarKeyButtonView.setImageDrawable(drawableA2);
                                }
                            }
                            dVar3.k();
                            dVar3.f(dVar3.f25465y);
                            NavigationBarGesturesLayout navigationBarGesturesLayout2 = r0Var3.J;
                            if (navigationBarGesturesLayout2 == null) {
                                gi.k.Z("navigationBarGesturesLayout");
                                throw null;
                            }
                            navigationBarGesturesLayout2.g();
                        } else {
                            int iIntValue3 = bVar3.f23034e[i14].intValue();
                            Drawable drawableA3 = bVar3.a(bVar3.f23032c[i14]);
                            if (drawableA3 != null && (navigationBarKeyButtonView3 = (NavigationBarKeyButtonView) linkedHashMap.get(Integer.valueOf(iIntValue3))) != null) {
                                navigationBarKeyButtonView3.setImageDrawable(drawableA3);
                            }
                            i14++;
                        }
                        break;
                    }
                    break;
                case 4:
                    Bundle remoteViewBundle = eventData.getRemoteViewBundle();
                    if (remoteViewBundle != null) {
                        String string = remoteViewBundle.getString("requestClass", "");
                        gi.k.l(string, "bundle.getString(\"requestClass\", \"\")");
                        RemoteViews remoteViews = (RemoteViews) remoteViewBundle.getParcelable("remoteViews");
                        int i17 = remoteViewBundle.getInt(SALoggingUtils.SA_POSITION);
                        int i18 = remoteViewBundle.getInt("priority");
                        LogTagBuildersKt.info(r0Var3, "    requestClass: " + string + ", null: " + (remoteViews == null) + ", position: " + i17 + ", priority: " + i18);
                        x0 x0Var2 = r0Var3.f25568n;
                        if (remoteViews != null) {
                            td.f fVar2 = new td.f(x0Var2.f25597a, string, remoteViews, i18);
                            String str2 = fVar2.f23045b;
                            x0Var2.e(i17, str2);
                            if (str2 != null) {
                                i11 = 0;
                                i10 = 1;
                                if (dn.n.h0(str2, "honeyboard", false)) {
                                    i12 = 1;
                                }
                                if (i10 != 0) {
                                    i17 = i11;
                                }
                                if (i17 != 0) {
                                    x0Var2.f25601e.add(fVar2);
                                } else if (i17 == i12) {
                                    x0Var2.f25602f.add(fVar2);
                                }
                                x0Var2.a(fVar2.f23047d);
                            } else {
                                i10 = 1;
                                i11 = 0;
                            }
                            i12 = i10;
                            i10 = i11;
                            if (i10 != 0) {
                                i17 = i11;
                            }
                            if (i17 != 0) {
                                x0Var2.f25601e.add(fVar2);
                            } else if (i17 == i12) {
                                x0Var2.f25602f.add(fVar2);
                            }
                            x0Var2.a(fVar2.f23047d);
                        } else {
                            x0Var2.e(i17, string);
                        }
                        r0Var3.u();
                    }
                    break;
                case 5:
                    Bundle pluginBundle = eventData.getPluginBundle();
                    if (pluginBundle != null) {
                        NavigationBarButtonsLayout navigationBarButtonsLayout3 = r0Var3.F;
                        if (navigationBarButtonsLayout3 == null) {
                            gi.k.Z("navigationBarButtonsLayout");
                            throw null;
                        }
                        td.b bVar5 = navigationBarButtonsLayout3.f7179l;
                        if (bVar5 == null) {
                            gi.k.Z("taskbarIconResourceMapper");
                            throw null;
                        }
                        if (pluginBundle.getBoolean("pin", false)) {
                            bVar5.b(pluginBundle, "pin");
                        }
                        int i19 = 1;
                        while (true) {
                            String str3 = "extra";
                            if (i19 >= 6) {
                                Iterator it4 = navigationBarButtonsLayout3.f7185r.iterator();
                                while (it4.hasNext()) {
                                    navigationBarButtonsLayout3.f7180m.remove(Integer.valueOf(((Number) it4.next()).intValue()));
                                }
                                String str4 = "order";
                                ArrayList<String> stringArrayList = pluginBundle.getStringArrayList("order");
                                if (stringArrayList == null) {
                                    stringArrayList = new ArrayList<>();
                                }
                                navigationBarButtonsLayout3.f7190x = new boolean[6];
                                navigationBarButtonsLayout3.f7191y = 0;
                                Iterator<String> it5 = stringArrayList.iterator();
                                int i20 = 128;
                                int i21 = 1;
                                int i22 = 0;
                                while (it5.hasNext()) {
                                    String next = it5.next();
                                    boolean[] zArr = navigationBarButtonsLayout3.f7190x;
                                    gi.k.l(next, str4);
                                    td.c cVar5 = td.c.f23038i;
                                    if (cVar5 == null) {
                                        cVar5 = new td.c();
                                        td.c.f23038i = cVar5;
                                    }
                                    zArr[i22] = (!cVar5.isTablet() || dn.n.h0("recenthomeback", next, z3)) ? z3 : true;
                                    if (navigationBarButtonsLayout3.f7190x[i22]) {
                                        LinkedHashMap linkedHashMap2 = navigationBarButtonsLayout3.f7180m;
                                        Integer numValueOf = Integer.valueOf(i20);
                                        View viewInflate = LayoutInflater.from(navigationBarButtonsLayout3.getContext()).inflate(R.layout.layout_taskbar_nav_button, navigationBarButtonsLayout3, z3);
                                        gi.k.k(viewInflate, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarKeyButtonView");
                                        linkedHashMap2.put(numValueOf, (NavigationBarKeyButtonView) viewInflate);
                                        NavigationBarKeyButtonView navigationBarKeyButtonView4 = (NavigationBarKeyButtonView) navigationBarButtonsLayout3.f7180m.get(Integer.valueOf(i20));
                                        if (navigationBarKeyButtonView4 != null) {
                                            td.b bVar6 = navigationBarButtonsLayout3.f7179l;
                                            if (bVar6 == null) {
                                                gi.k.Z("taskbarIconResourceMapper");
                                                throw null;
                                            }
                                            Drawable drawableA4 = bVar6.a(str3 + i21);
                                            int i23 = Integer.parseInt(next);
                                            TaskbarTips taskbarTips = navigationBarButtonsLayout3.f7175h;
                                            if (taskbarTips == null) {
                                                gi.k.Z("taskbarTips");
                                                throw null;
                                            }
                                            TaskbarRecentTips taskbarRecentTips = navigationBarButtonsLayout3.f7176i;
                                            if (taskbarRecentTips == null) {
                                                gi.k.Z("taskbarRecentTips");
                                                throw null;
                                            }
                                            VibratorUtil vibratorUtil = navigationBarButtonsLayout3.f7177j;
                                            if (vibratorUtil == null) {
                                                gi.k.Z("vibratorUtil");
                                                throw null;
                                            }
                                            m mVar = navigationBarButtonsLayout3.f7178k;
                                            if (mVar == null) {
                                                gi.k.Z("taskbarNavButtonController");
                                                throw null;
                                            }
                                            navigationBarKeyButtonView4.b(i20, drawableA4, i23, 0, taskbarTips, taskbarRecentTips, vibratorUtil, mVar);
                                            navigationBarKeyButtonView4.setRipple(false);
                                        }
                                        i20 *= 2;
                                        i21++;
                                        navigationBarButtonsLayout3.f7191y++;
                                    } else {
                                        it5 = it5;
                                        str3 = str3;
                                        next = next;
                                    }
                                    i22++;
                                    if (next.hashCode() == 3015911 && next.equals("back")) {
                                        navigationBarButtonsLayout3.f7190x[i22] = false;
                                        i22++;
                                    }
                                    z3 = false;
                                    str4 = str4;
                                    it5 = it5;
                                    str3 = str3;
                                }
                                navigationBarButtonsLayout3.f();
                                d dVar4 = r0Var3.G;
                                if (dVar4 == null) {
                                    gi.k.Z("navigationBarContextualLayout");
                                    throw null;
                                }
                                try {
                                    NavigationBarKeyButtonView navigationBarKeyButtonView5 = (NavigationBarKeyButtonView) dVar4.f25464x.get(Integer.valueOf(AppTransitionParams.TransitionParams.FLAG_SCALE));
                                    if (navigationBarKeyButtonView5 != null) {
                                        dVar4.f25452k.removeView(navigationBarKeyButtonView5);
                                    }
                                    boolean z11 = pluginBundle.getBoolean("pin", false);
                                    dVar4.A = z11;
                                    if (z11 && !dVar4.B) {
                                        dVar4.a();
                                    }
                                    break;
                                } catch (Exception unused) {
                                }
                                dVar4.f(dVar4.f25465y);
                            } else {
                                String strL = android.support.v4.media.e.l("extra", i19);
                                bVar5.f23031b.remove(strL);
                                if (pluginBundle.getParcelable(strL + "_LIGHT") != null) {
                                    bVar5.b(pluginBundle, strL);
                                }
                                i19++;
                            }
                        }
                    }
                    break;
                case 7:
                    boolean transientShowing = eventData.getTransientShowing();
                    LogTagBuildersKt.info(r0Var3, "updateTaskbarTransient transientShowing:" + transientShowing);
                    r0Var3.l().f7252i0 = transientShowing;
                    r0Var3.p(transientShowing ? 102 : 0, true);
                    break;
                case 8:
                    Bundle insetsBundle = eventData.getInsetsBundle();
                    int i24 = insetsBundle != null ? insetsBundle.getInt("leftWidth") : 78;
                    Bundle insetsBundle2 = eventData.getInsetsBundle();
                    r0Var3.f25574t.onTaskbarSideBackGestureInsetsChanged(i24, insetsBundle2 != null ? insetsBundle2.getInt("rightWidth") : 78);
                    break;
            }
        } else if (taskbarEvent instanceof TaskbarEvent.OnRotationProposal) {
            d dVar5 = this.f25545e.G;
            if (dVar5 == null) {
                gi.k.Z("navigationBarContextualLayout");
                throw null;
            }
            TaskbarEvent.OnRotationProposal onRotationProposal = (TaskbarEvent.OnRotationProposal) taskbarEvent;
            int rotation = onRotationProposal.getRotation();
            boolean zIsValid = onRotationProposal.isValid();
            LogTagBuildersKt.info(dVar5, "onRotationProposal() rotation: " + rotation + ", isValid: " + zIsValid);
            RotationButtonController rotationButtonController = dVar5.f25462u;
            rotationButtonController.onRotationProposal(rotation, zIsValid);
            rotationButtonController.setDarkIntensity(dVar5.f25465y);
        } else if (taskbarEvent instanceof TaskbarEvent.NotifyPayInfo) {
            NavigationBarGesturesLayout navigationBarGesturesLayout3 = this.f25545e.J;
            if (navigationBarGesturesLayout3 == null) {
                gi.k.Z("navigationBarGesturesLayout");
                throw null;
            }
            navigationBarGesturesLayout3.f7203q = ((TaskbarEvent.NotifyPayInfo) taskbarEvent).isShowing();
            navigationBarGesturesLayout3.n();
        } else if (taskbarEvent instanceof TaskbarEvent.Disable) {
            d dVar6 = this.f25545e.G;
            if (dVar6 == null) {
                gi.k.Z("navigationBarContextualLayout");
                throw null;
            }
            dVar6.f25462u.onDisable2FlagChanged(((TaskbarEvent.Disable) taskbarEvent).getDisable2());
        } else if (taskbarEvent instanceof TaskbarEvent.OnSystemBarAttributesChanged) {
            d dVar7 = this.f25545e.G;
            if (dVar7 == null) {
                gi.k.Z("navigationBarContextualLayout");
                throw null;
            }
            TaskbarEvent.OnSystemBarAttributesChanged onSystemBarAttributesChanged = (TaskbarEvent.OnSystemBarAttributesChanged) taskbarEvent;
            dVar7.f25462u.onBehaviorChanged(onSystemBarAttributesChanged.getDisplayId(), onSystemBarAttributesChanged.getBehavior());
        }
        return mm.n.f17980a;
    }
}
