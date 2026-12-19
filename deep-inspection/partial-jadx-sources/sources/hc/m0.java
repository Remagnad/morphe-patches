package hc;

import android.content.ComponentName;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class m0 extends kotlin.jvm.internal.j implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13397e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m0(int i6, LogTag logTag) {
        super(0, logTag, HotseatCellLayout.class, "invalidate", "invalidate()V");
        this.f13397e = i6;
        if (i6 == 1) {
            super(0, logTag, HotseatViewModel.class, "insertHotseatCountLoggingForTaskbar", "insertHotseatCountLoggingForTaskbar()V");
        } else if (i6 != 2) {
        } else {
            super(0, logTag, HotseatViewModel.class, "insertHotseatItemStatus", "insertHotseatItemStatus()V");
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f13397e) {
            case 0:
                invoke();
                break;
            case 1:
                invoke();
                break;
            default:
                invoke();
                break;
        }
        return nVar;
    }

    public final void invoke() {
        String packageName;
        String str;
        switch (this.f13397e) {
            case 0:
                ((HotseatCellLayout) this.receiver).invalidate();
                break;
            case 1:
                HotseatViewModel hotseatViewModel = (HotseatViewModel) this.receiver;
                hotseatViewModel.getClass();
                if (Rune.Companion.getHOME_SUPPORT_TASKBAR()) {
                    Integer num = (Integer) hotseatViewModel.f7006r.get(GlobalSettingKeys.INSTANCE.getTASK_BAR_ENABLED()).getValue();
                    if ((num == null || num.intValue() != 0) && !hotseatViewModel.X) {
                        HotseatViewModel.O(hotseatViewModel, SALogging.Constants.Status.TASKBAR_ITEMS_COUNT, hotseatViewModel.P.size(), null, 4);
                        HotseatViewModel.O(hotseatViewModel, SALogging.Constants.Status.TASKBAR_APP_ICON_COUNT, hotseatViewModel.I(kotlin.jvm.internal.a0.a(fc.c.class)), null, 4);
                        HotseatViewModel.O(hotseatViewModel, SALogging.Constants.Status.TASKBAR_SHORTCUTS_COUNT, hotseatViewModel.I(kotlin.jvm.internal.a0.a(fc.h.class)), null, 4);
                        HotseatViewModel.O(hotseatViewModel, SALogging.Constants.Status.TASKBAR_DEEP_SHORTCUTS_COUNT, hotseatViewModel.I(kotlin.jvm.internal.a0.a(fc.e.class)), null, 4);
                        HotseatViewModel.O(hotseatViewModel, SALogging.Constants.Status.TASKBAR_PAIR_SHORTCUTS_COUNT, hotseatViewModel.I(kotlin.jvm.internal.a0.a(fc.g.class)), null, 4);
                        HotseatViewModel.O(hotseatViewModel, SALogging.Constants.Status.TASKBAR_FOLDER_COUNT, hotseatViewModel.I(kotlin.jvm.internal.a0.a(fc.f.class)), null, 4);
                        break;
                    }
                }
                break;
            default:
                HotseatViewModel hotseatViewModel2 = (HotseatViewModel) this.receiver;
                hotseatViewModel2.getClass();
                HotseatViewModel.O(hotseatViewModel2, SALogging.Constants.Status.HOTSEAT_FOLDERS_COUNT, hotseatViewModel2.I(kotlin.jvm.internal.a0.a(fc.f.class)), null, 4);
                for (fc.i iVar : nm.m.R0(hotseatViewModel2.P, new hb.a0(13))) {
                    String str2 = "";
                    if (iVar instanceof fc.c) {
                        packageName = ((fc.c) iVar).f10975j.getComponent().getPackageName();
                    } else if (iVar instanceof fc.f) {
                        packageName = "Folder";
                    } else if (iVar instanceof fc.e) {
                        ComponentName extraComponentName = ((fc.e) iVar).f10979j.getExtraComponentName();
                        packageName = com.honeyspace.ui.common.parser.a.j(extraComponentName != null ? extraComponentName.getPackageName() : null, "_DeepShortcut");
                    } else if (iVar instanceof fc.h) {
                        ComponentName extraComponentName2 = ((fc.h) iVar).f10985j.getExtraComponentName();
                        packageName = com.honeyspace.ui.common.parser.a.j(extraComponentName2 != null ? extraComponentName2.getPackageName() : null, "_Shortcut");
                    } else if (iVar instanceof fc.g) {
                        StringBuilder sb2 = new StringBuilder();
                        List<PairAppsItem.PairAppChildren> children = ((fc.g) iVar).f10983j.getChildren();
                        if (children.size() != 0) {
                            sb2.append(children.get(0).getComponentKey().getPackageName());
                            int size = children.size();
                            for (int i6 = 1; i6 < size; i6++) {
                                sb2.append("_");
                                sb2.append(children.get(i6).getComponentKey().getPackageName());
                            }
                            sb2.append("_PairedShortcut");
                            packageName = sb2.toString();
                            gi.k.l(packageName, "stringBuilder.toString()");
                        }
                    } else {
                        packageName = "";
                    }
                    if (!gi.k.d(packageName, "")) {
                        switch (iVar.c()) {
                            case 0:
                                str = SALogging.Constants.Status.FIRST_HOTSEAT_APP;
                                break;
                            case 1:
                                str = SALogging.Constants.Status.SECOND_HOTSEAT_APP;
                                break;
                            case 2:
                                str = SALogging.Constants.Status.THIRD_HOTSEAT_APP;
                                break;
                            case 3:
                                str = SALogging.Constants.Status.FOURTH_HOTSEAT_APP;
                                break;
                            case 4:
                                str = SALogging.Constants.Status.FIFTH_HOTSEAT_APP;
                                break;
                            case 5:
                                str = SALogging.Constants.Status.SIXTH_HOTSEAT_APP;
                                break;
                            case 6:
                                str = SALogging.Constants.Status.SEVENTH_HOTSEAT_APP;
                                break;
                            case 7:
                                str = SALogging.Constants.Status.EIGHTH_HOTSEAT_APP;
                                break;
                            case 8:
                                str = SALogging.Constants.Status.NINTH_HOTSEAT_APP;
                                break;
                            case 9:
                                str = SALogging.Constants.Status.TENTH_HOTSEAT_APP;
                                break;
                            case 10:
                                str = SALogging.Constants.Status.ELEVENTH_HOTSEAT_APP;
                                break;
                            case 11:
                                str = SALogging.Constants.Status.TWELFTH_HOTSEAT_APP;
                                break;
                            case 12:
                                str = SALogging.Constants.Status.THIRTEENTH_HOTSEAT_APP;
                                break;
                            case 13:
                                str = SALogging.Constants.Status.FOURTEENTH_HOTSEAT_APP;
                                break;
                            default:
                                HotseatViewModel.O(hotseatViewModel2, str2, 0, packageName, 2);
                                continue;
                        }
                        str2 = str;
                        HotseatViewModel.O(hotseatViewModel2, str2, 0, packageName, 2);
                        continue;
                    }
                }
                break;
        }
    }
}
