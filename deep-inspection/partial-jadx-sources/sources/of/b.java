package of;

import android.content.ComponentName;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.source.entity.SpannableItem;
import com.honeyspace.ui.common.widget.WidgetLoggingHelper;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.Set;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f18945e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f18946h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(WorkspaceViewModel workspaceViewModel, int i6) {
        super(0);
        this.f18945e = i6;
        this.f18946h = workspaceViewModel;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0218  */
    /* JADX WARN: Code duplicated, block: B:101:0x021a  */
    /* JADX WARN: Code duplicated, block: B:105:0x022f  */
    /* JADX WARN: Code duplicated, block: B:110:0x0240  */
    /* JADX WARN: Code duplicated, block: B:112:0x024a  */
    /* JADX WARN: Code duplicated, block: B:118:0x0263  */
    /* JADX WARN: Code duplicated, block: B:121:0x026f  */
    /* JADX WARN: Code duplicated, block: B:123:0x027b  */
    /* JADX WARN: Code duplicated, block: B:134:0x0292  */
    /* JADX WARN: Code duplicated, block: B:137:0x029d  */
    /* JADX WARN: Code duplicated, block: B:139:0x02a7  */
    /* JADX WARN: Code duplicated, block: B:142:0x02b1  */
    /* JADX WARN: Code duplicated, block: B:150:0x02bf  */
    /* JADX WARN: Code duplicated, block: B:152:0x02c3  */
    /* JADX WARN: Code duplicated, block: B:154:0x02c8  */
    /* JADX WARN: Code duplicated, block: B:156:0x02cc  */
    /* JADX WARN: Code duplicated, block: B:157:0x02cf  */
    /* JADX WARN: Code duplicated, block: B:159:0x02d3  */
    /* JADX WARN: Code duplicated, block: B:163:0x030e A[LOOP:10: B:161:0x0308->B:163:0x030e, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:167:0x033c A[LOOP:11: B:165:0x0336->B:167:0x033c, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:170:0x0360  */
    /* JADX WARN: Code duplicated, block: B:171:0x0362  */
    /* JADX WARN: Code duplicated, block: B:174:0x036e  */
    /* JADX WARN: Code duplicated, block: B:179:0x0380  */
    /* JADX WARN: Code duplicated, block: B:180:0x0387  */
    /* JADX WARN: Code duplicated, block: B:207:0x023c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:209:0x0239 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:215:0x02b4 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:217:0x0297 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:220:0x0284 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:225:0x037a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:227:0x0368 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:57:0x016f  */
    /* JADX WARN: Code duplicated, block: B:63:0x0178  */
    /* JADX WARN: Code duplicated, block: B:66:0x01da  */
    /* JADX WARN: Code duplicated, block: B:67:0x01dc  */
    /* JADX WARN: Code duplicated, block: B:70:0x01e2  */
    /* JADX WARN: Code duplicated, block: B:73:0x01e6  */
    /* JADX WARN: Code duplicated, block: B:77:0x01ee  */
    /* JADX WARN: Code duplicated, block: B:79:0x01f1  */
    /* JADX WARN: Code duplicated, block: B:80:0x01f3  */
    /* JADX WARN: Code duplicated, block: B:84:0x01fb  */
    /* JADX WARN: Code duplicated, block: B:86:0x01fe  */
    /* JADX WARN: Code duplicated, block: B:87:0x0200  */
    /* JADX WARN: Code duplicated, block: B:91:0x0208  */
    /* JADX WARN: Code duplicated, block: B:93:0x020b  */
    /* JADX WARN: Code duplicated, block: B:94:0x020d  */
    /* JADX WARN: Code duplicated, block: B:98:0x0215  */
    /* JADX WARN: Instruction removed from duplicated block: B:63:0x0178, please report this as an issue */
    public final void invoke() {
        Object next;
        lf.i0 i0Var;
        int size;
        boolean z2;
        boolean z3;
        boolean z9;
        boolean z10;
        boolean z11;
        int i6;
        int i10;
        int i11;
        int i12;
        int i13;
        ArrayList arrayList;
        Iterator<T> it;
        ArrayList arrayList2;
        Iterator it2;
        Iterator it3;
        Comparable comparable;
        Comparable comparable2;
        Integer num;
        int iIntValue;
        lf.d0 d0Var;
        Set<IconItem> setKeySet;
        boolean z12;
        Iterator<T> it4;
        int i14;
        int i15;
        boolean z13;
        boolean z14;
        String className;
        int i16 = this.f18945e;
        WorkspaceViewModel workspaceViewModel = this.f18946h;
        switch (i16) {
            case 0:
                pf.k.e(workspaceViewModel.e0(), SALogging.Constants.Screen.HOME_PAGE_EDIT, SALogging.Constants.Event.EDIT_CANCEL_DELETE_PAGE, 0L, null, null, 28);
                return;
            case 3:
                workspaceViewModel.y0();
                return;
            default:
                workspaceViewModel.getClass();
                ArrayList arrayList3 = new ArrayList();
                ArrayList arrayList4 = new ArrayList();
                ArrayList arrayList5 = new ArrayList();
                ObservableArrayList<lf.i0> observableArrayList = workspaceViewModel.f0;
                ArrayList arrayList6 = new ArrayList();
                for (Object obj : observableArrayList) {
                    if (((lf.i0) obj) instanceof SpannableItem) {
                        arrayList6.add(obj);
                    }
                }
                Iterator it5 = arrayList6.iterator();
                while (it5.hasNext()) {
                    workspaceViewModel.x((lf.i0) it5.next(), arrayList3);
                }
                ArrayList arrayList7 = new ArrayList();
                Iterator it6 = arrayList6.iterator();
                while (true) {
                    int i17 = 0;
                    if (!it6.hasNext()) {
                        Iterator it7 = arrayList7.iterator();
                        while (it7.hasNext()) {
                            workspaceViewModel.x((lf.i0) it7.next(), arrayList4);
                        }
                        ArrayList arrayList8 = new ArrayList();
                        for (Object obj2 : arrayList6) {
                            if (obj2 instanceof lf.g0) {
                                arrayList8.add(obj2);
                            }
                        }
                        int size2 = arrayList8.size();
                        Iterator it8 = arrayList8.iterator();
                        while (it8.hasNext()) {
                            workspaceViewModel.x((lf.g0) it8.next(), arrayList5);
                        }
                        int i18 = 2;
                        pf.k.f(workspaceViewModel.e0(), SALogging.Constants.Status.HOME_WIDGET_LIST, 0, pf.k.a(arrayList3), 2);
                        pf.k.f(workspaceViewModel.e0(), SALogging.Constants.Status.HOME_WIDGET_COUNT, arrayList3.size(), null, 4);
                        pf.k.f(workspaceViewModel.e0(), SALogging.Constants.Status.DEFAULT_WIDGET_LIST, 0, pf.k.a(arrayList4), 2);
                        pf.k.f(workspaceViewModel.e0(), SALogging.Constants.Status.DEFAULT_WIDGET_COUNT, arrayList4.size(), null, 4);
                        pf.k.f(workspaceViewModel.e0(), SALogging.Constants.Status.STACKED_WIDGETS_ON_HOME_SCREEN, 0, pf.k.a(arrayList5), 2);
                        pf.k.f(workspaceViewModel.e0(), SALogging.Constants.Status.NUMBER_OF_STACKED_WIDGETS_ON_HOME, size2, null, 4);
                        pf.k.f(workspaceViewModel.e0(), SALogging.Constants.Status.NUMBER_OF_WIDGETS_IN_STACKED_WIDGETS, arrayList5.size(), null, 4);
                        Iterator<T> it9 = observableArrayList.iterator();
                        do {
                            if (it9.hasNext()) {
                                next = it9.next();
                                lf.i0 i0Var2 = (lf.i0) next;
                                if (i0Var2 instanceof lf.h0) {
                                    ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(((lf.h0) i0Var2).f16952o);
                                    if ((componentNameUnflattenFromString == null || (className = componentNameUnflattenFromString.getClassName()) == null || !dn.n.j0(className, ComponentConstants.INSTANCE.getComponent(ComponentConstants.GOOGLE_SEARCH_WIDGET_CLASS_NAME), true)) ? false : true) {
                                        z14 = true;
                                    } else {
                                        z14 = false;
                                    }
                                } else {
                                    z14 = false;
                                }
                            } else {
                                next = null;
                            }
                            i0Var = (lf.i0) next;
                            if (i0Var != null) {
                                pf.k kVarE0 = workspaceViewModel.e0();
                                int spanX = i0Var.getSpanX();
                                int iZ = workspaceViewModel.Z(i0Var.c());
                                int iD = i0Var.d();
                                int iE = i0Var.e();
                                pf.k.f(kVarE0, SALogging.Constants.Status.ENTER_COUNT_OF_GSW, new WidgetLoggingHelper(ContextExtensionKt.getHomeAppContext(kVarE0.f20136e)).getClickCount(), null, 4);
                                pf.k.f(kVarE0, SALogging.Constants.Status.SIZE_OF_GSW, spanX, null, 4);
                                pf.k.f(kVarE0, SALogging.Constants.Status.PAGE_OF_GSW, iZ, null, 4);
                                pf.k.f(kVarE0, SALogging.Constants.Status.LOCATION_OF_GSW, 0, "[" + iD + ", " + iE + "]", 2);
                            }
                            pf.k kVarE1 = workspaceViewModel.e0();
                            size = observableArrayList.size();
                            if (size == 0) {
                                i18 = 1;
                            } else {
                                if (1 <= size || size >= 11) {
                                    z2 = false;
                                } else {
                                    z2 = true;
                                }
                                if (!z2) {
                                    if (11 <= size || size >= 21) {
                                        z3 = false;
                                    } else {
                                        z3 = true;
                                    }
                                    if (z3) {
                                        i18 = 3;
                                    } else {
                                        if (21 <= size || size >= 31) {
                                            z9 = false;
                                        } else {
                                            z9 = true;
                                        }
                                        if (z9) {
                                            i18 = 4;
                                        } else {
                                            if (31 <= size || size >= 41) {
                                                z10 = false;
                                            } else {
                                                z10 = true;
                                            }
                                            if (z10) {
                                                i18 = 5;
                                            } else {
                                                if (41 <= size || size >= 51) {
                                                    z11 = false;
                                                } else {
                                                    z11 = true;
                                                }
                                                if (z11) {
                                                    i18 = 6;
                                                } else {
                                                    i18 = 7;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            pf.k.f(kVarE1, SALogging.Constants.Status.NUMBER_OF_HOME_COMPONENTS, i18, null, 4);
                            i6 = 0;
                            i10 = 0;
                            i11 = 0;
                            i12 = 0;
                            i13 = 0;
                            for (lf.i0 i0Var3 : observableArrayList) {
                                if (i0Var3 instanceof lf.b0) {
                                    i6++;
                                } else {
                                    if (i0Var3 instanceof lf.d0) {
                                        d0Var = (lf.d0) i0Var3;
                                        if (d0Var.f16911m.getUseCustomColor()) {
                                            i10++;
                                        }
                                        setKeySet = d0Var.f16911m.getChildren().keySet();
                                        z12 = setKeySet instanceof Collection;
                                        if (z12 || !setKeySet.isEmpty()) {
                                            it4 = setKeySet.iterator();
                                            i14 = i17;
                                            while (it4.hasNext()) {
                                                if (!(((IconItem) it4.next()) instanceof PairAppsItem) && (i14 = i14 + 1) < 0) {
                                                    uh.a.j0();
                                                    throw null;
                                                }
                                            }
                                        } else {
                                            i14 = i17;
                                        }
                                        i13 += i14;
                                        if (z12 || !setKeySet.isEmpty()) {
                                            i15 = 0;
                                            for (IconItem iconItem : setKeySet) {
                                                if ((iconItem instanceof ShortcutItem) || !((ShortcutItem) iconItem).isDeepShortcut()) {
                                                    z13 = false;
                                                } else {
                                                    z13 = true;
                                                }
                                                if (!z13 && (i15 = i15 + 1) < 0) {
                                                    uh.a.j0();
                                                    throw null;
                                                }
                                            }
                                        } else {
                                            i15 = 0;
                                        }
                                        i12 += i15;
                                    } else if (i0Var3 instanceof lf.c0) {
                                        i12++;
                                    } else if (i0Var3 instanceof lf.f0) {
                                        i11++;
                                    } else if (i0Var3 instanceof lf.e0) {
                                        i13++;
                                    }
                                    i17 = 0;
                                }
                            }
                            pf.k kVarE2 = workspaceViewModel.e0();
                            pf.k.f(kVarE2, SALogging.Constants.Status.HOME_APP_ICON_COUNT, i6, null, 4);
                            pf.k.f(kVarE2, SALogging.Constants.Status.HOME_FOLDER_NOT_DEFAULT_COLOR_COUNT, i10, null, 4);
                            pf.k.f(kVarE2, SALogging.Constants.Status.HOME_1X1_SHORTCUT_COUNT, i11, null, 4);
                            pf.k.f(kVarE2, SALogging.Constants.Status.HOME_PINNED_SHORTCUT_COUNT, i12, null, 4);
                            pf.k.f(kVarE2, SALogging.Constants.Status.HOME_PAIR_SHORTCUT_COUNT, i13, null, 4);
                            arrayList = new ArrayList();
                            int size3 = ((jf.q) workspaceViewModel.f7588j).n().size();
                            it = observableArrayList.iterator();
                            while (it.hasNext()) {
                                arrayList.add(Integer.valueOf(((lf.i0) it.next()).c()));
                            }
                            arrayList2 = new ArrayList();
                            it2 = nm.m.R0(nm.m.E0(arrayList), new e0.g(11, workspaceViewModel)).iterator();
                            while (it2.hasNext()) {
                                arrayList2.add(Integer.valueOf(workspaceViewModel.Z(((Number) it2.next()).intValue())));
                            }
                            pf.k kVarE3 = workspaceViewModel.e0();
                            it3 = arrayList2.iterator();
                            if (it3.hasNext()) {
                                comparable = (Comparable) it3.next();
                                while (it3.hasNext()) {
                                    comparable2 = (Comparable) it3.next();
                                    if (comparable.compareTo(comparable2) < 0) {
                                        comparable = comparable2;
                                    }
                                }
                            } else {
                                comparable = null;
                            }
                            num = (Integer) comparable;
                            if (num != null) {
                                iIntValue = num.intValue() + 1;
                            } else {
                                iIntValue = 0;
                            }
                            int size4 = arrayList2.size();
                            pf.k.f(kVarE3, SALogging.Constants.Status.NUMBER_OF_EMPTY_CELLS_BEFORE_LAST_ITEM, iIntValue - size4, null, 4);
                            pf.k.f(kVarE3, SALogging.Constants.Status.NUMBER_OF_EMPTY_CELLS_AFTER_LAST_ITEM, size3 - iIntValue, null, 4);
                            pf.k.f(kVarE3, SALogging.Constants.Status.HOME_EMPTY_PAGE_COUNT, size3 - size4, null, 4);
                            return;
                        } while (!z14);
                        i0Var = (lf.i0) next;
                        if (i0Var != null) {
                            pf.k kVarE4 = workspaceViewModel.e0();
                            int spanX2 = i0Var.getSpanX();
                            int iZ2 = workspaceViewModel.Z(i0Var.c());
                            int iD2 = i0Var.d();
                            int iE2 = i0Var.e();
                            pf.k.f(kVarE4, SALogging.Constants.Status.ENTER_COUNT_OF_GSW, new WidgetLoggingHelper(ContextExtensionKt.getHomeAppContext(kVarE4.f20136e)).getClickCount(), null, 4);
                            pf.k.f(kVarE4, SALogging.Constants.Status.SIZE_OF_GSW, spanX2, null, 4);
                            pf.k.f(kVarE4, SALogging.Constants.Status.PAGE_OF_GSW, iZ2, null, 4);
                            pf.k.f(kVarE4, SALogging.Constants.Status.LOCATION_OF_GSW, 0, "[" + iD2 + ", " + iE2 + "]", 2);
                        }
                        pf.k kVarE5 = workspaceViewModel.e0();
                        size = observableArrayList.size();
                        if (size == 0) {
                            i18 = 1;
                        } else {
                            if (1 <= size) {
                                z2 = false;
                            } else {
                                z2 = false;
                            }
                            if (!z2) {
                                if (11 <= size) {
                                    z3 = false;
                                } else {
                                    z3 = false;
                                }
                                if (z3) {
                                    i18 = 3;
                                } else {
                                    if (21 <= size) {
                                        z9 = false;
                                    } else {
                                        z9 = false;
                                    }
                                    if (z9) {
                                        i18 = 4;
                                    } else {
                                        if (31 <= size) {
                                            z10 = false;
                                        } else {
                                            z10 = false;
                                        }
                                        if (z10) {
                                            i18 = 5;
                                        } else {
                                            if (41 <= size) {
                                                z11 = false;
                                            } else {
                                                z11 = false;
                                            }
                                            if (z11) {
                                                i18 = 6;
                                            } else {
                                                i18 = 7;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        pf.k.f(kVarE5, SALogging.Constants.Status.NUMBER_OF_HOME_COMPONENTS, i18, null, 4);
                        i6 = 0;
                        i10 = 0;
                        i11 = 0;
                        i12 = 0;
                        i13 = 0;
                        while (r1.hasNext()) {
                            if (i0Var3 instanceof lf.b0) {
                                i6++;
                            } else {
                                if (i0Var3 instanceof lf.d0) {
                                    d0Var = (lf.d0) i0Var3;
                                    if (d0Var.f16911m.getUseCustomColor()) {
                                        i10++;
                                    }
                                    setKeySet = d0Var.f16911m.getChildren().keySet();
                                    z12 = setKeySet instanceof Collection;
                                    if (z12) {
                                        it4 = setKeySet.iterator();
                                        i14 = i17;
                                        while (it4.hasNext()) {
                                            if (!(((IconItem) it4.next()) instanceof PairAppsItem)) {
                                            }
                                        }
                                    } else {
                                        it4 = setKeySet.iterator();
                                        i14 = i17;
                                        while (it4.hasNext()) {
                                            if (!(((IconItem) it4.next()) instanceof PairAppsItem)) {
                                            }
                                        }
                                    }
                                    i13 += i14;
                                    if (z12) {
                                        i15 = 0;
                                        while (r10.hasNext()) {
                                            if (iconItem instanceof ShortcutItem) {
                                                z13 = false;
                                            } else {
                                                z13 = false;
                                            }
                                            if (!z13) {
                                            }
                                        }
                                    } else {
                                        i15 = 0;
                                        while (r10.hasNext()) {
                                            if (iconItem instanceof ShortcutItem) {
                                                z13 = false;
                                            } else {
                                                z13 = false;
                                            }
                                            if (!z13) {
                                            }
                                        }
                                    }
                                    i12 += i15;
                                } else if (i0Var3 instanceof lf.c0) {
                                    i12++;
                                } else if (i0Var3 instanceof lf.f0) {
                                    i11++;
                                } else if (i0Var3 instanceof lf.e0) {
                                    i13++;
                                }
                                i17 = 0;
                            }
                        }
                        pf.k kVarE6 = workspaceViewModel.e0();
                        pf.k.f(kVarE6, SALogging.Constants.Status.HOME_APP_ICON_COUNT, i6, null, 4);
                        pf.k.f(kVarE6, SALogging.Constants.Status.HOME_FOLDER_NOT_DEFAULT_COLOR_COUNT, i10, null, 4);
                        pf.k.f(kVarE6, SALogging.Constants.Status.HOME_1X1_SHORTCUT_COUNT, i11, null, 4);
                        pf.k.f(kVarE6, SALogging.Constants.Status.HOME_PINNED_SHORTCUT_COUNT, i12, null, 4);
                        pf.k.f(kVarE6, SALogging.Constants.Status.HOME_PAIR_SHORTCUT_COUNT, i13, null, 4);
                        arrayList = new ArrayList();
                        int size5 = ((jf.q) workspaceViewModel.f7588j).n().size();
                        it = observableArrayList.iterator();
                        while (it.hasNext()) {
                            arrayList.add(Integer.valueOf(((lf.i0) it.next()).c()));
                        }
                        arrayList2 = new ArrayList();
                        it2 = nm.m.R0(nm.m.E0(arrayList), new e0.g(11, workspaceViewModel)).iterator();
                        while (it2.hasNext()) {
                            arrayList2.add(Integer.valueOf(workspaceViewModel.Z(((Number) it2.next()).intValue())));
                        }
                        pf.k kVarE7 = workspaceViewModel.e0();
                        it3 = arrayList2.iterator();
                        if (it3.hasNext()) {
                            comparable = null;
                        } else {
                            comparable = (Comparable) it3.next();
                            while (it3.hasNext()) {
                                comparable2 = (Comparable) it3.next();
                                if (comparable.compareTo(comparable2) < 0) {
                                    comparable = comparable2;
                                }
                            }
                        }
                        num = (Integer) comparable;
                        if (num != null) {
                            iIntValue = num.intValue() + 1;
                        } else {
                            iIntValue = 0;
                        }
                        int size6 = arrayList2.size();
                        pf.k.f(kVarE7, SALogging.Constants.Status.NUMBER_OF_EMPTY_CELLS_BEFORE_LAST_ITEM, iIntValue - size6, null, 4);
                        pf.k.f(kVarE7, SALogging.Constants.Status.NUMBER_OF_EMPTY_CELLS_AFTER_LAST_ITEM, size5 - iIntValue, null, 4);
                        pf.k.f(kVarE7, SALogging.Constants.Status.HOME_EMPTY_PAGE_COUNT, size5 - size6, null, 4);
                        return;
                    }
                    Object next2 = it6.next();
                    if (workspaceViewModel.Z(((lf.i0) next2).c()) == workspaceViewModel.P()) {
                        arrayList7.add(next2);
                    }
                }
                break;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f18945e;
        WorkspaceViewModel workspaceViewModel = this.f18946h;
        switch (i6) {
            case 0:
                invoke();
                return nVar;
            case 1:
                lf.s sVar = workspaceViewModel.X;
                return StateFlowKt.MutableStateFlow(sVar != null ? sVar.f17049m : null);
            case 2:
                return FlowKt.asStateFlow((MutableStateFlow) workspaceViewModel.V.getValue());
            case 3:
                invoke();
                return nVar;
            default:
                invoke();
                return nVar;
        }
    }
}
