package xd;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarButtonsLayout;
import com.honeyspace.ui.honeypots.taskbar.presentation.TaskbarView;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import com.sec.android.app.launcher.R;
import java.lang.ref.WeakReference;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class o0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f25551e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f25552h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o0(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25552h = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        o0 o0Var = new o0(this.f25552h, continuation);
        o0Var.f25551e = ((Number) obj).intValue();
        return o0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o0) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:144:0x031d  */
    /* JADX WARN: Instruction removed from duplicated block: B:144:0x031d, please report this as an issue */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Job job;
        int i6;
        WeakReference<Activity> activity;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i10 = this.f25551e;
        String strL = android.support.v4.media.e.l("update layout state = ", i10);
        r0 r0Var = this.f25552h;
        LogTagBuildersKt.info(r0Var, strL);
        boolean z2 = i10 == 1;
        r0.s(r0Var, 0, false, 63);
        r0Var.r();
        r0Var.l().k();
        TaskbarViewModel taskbarViewModelL = r0Var.l();
        boolean z3 = ((Number) taskbarViewModelL.J.getValue()).intValue() == 1 && !((Boolean) taskbarViewModelL.Y.getValue()).booleanValue() && ((Number) taskbarViewModelL.f7247e0.getValue()).intValue() == 1 && taskbarViewModelL.f7250h0 && !((Boolean) taskbarViewModelL.f7259p.getValue()).booleanValue();
        mm.n nVar = mm.n.f17980a;
        if (z3 && !r0Var.k().isDockedTaskbar().getValue().booleanValue()) {
            LogTagBuildersKt.info(r0Var, "stash enable. don't update taskbar state");
            TaskbarView taskbarView = r0Var.C;
            if (taskbarView != null) {
                taskbarView.setVisibility(8);
                return nVar;
            }
            gi.k.Z("taskbarContainer");
            throw null;
        }
        if (z2) {
            NavigationBarButtonsLayout navigationBarButtonsLayout = r0Var.F;
            if (navigationBarButtonsLayout == null) {
                gi.k.Z("navigationBarButtonsLayout");
                throw null;
            }
            if (navigationBarButtonsLayout.getVisibility() == 0) {
                NavigationBarButtonsLayout navigationBarButtonsLayout2 = r0Var.F;
                if (navigationBarButtonsLayout2 == null) {
                    gi.k.Z("navigationBarButtonsLayout");
                    throw null;
                }
                if (navigationBarButtonsLayout2.getAlpha() > 0.0f) {
                    r0Var.i(false);
                }
            }
        }
        if (z2) {
            yd.c cVar = r0Var.L;
            if (cVar != null) {
                yd.b bVar = (yd.b) cVar;
                bVar.f26094j.getProperty(0).setValue(1.0f);
                boolean zD = bVar.d();
                yd.d dVar = bVar.f26096l;
                SharedPreferences sharedPreferences = bVar.f26084q;
                Context context = bVar.f26082o;
                CombinedDexInfo combinedDexInfo = bVar.f26080m;
                if (zD && !bVar.c() && !combinedDexInfo.isDockedTaskbar().getValue().booleanValue()) {
                    if (bVar.f26085r) {
                        LogTagBuildersKt.info(bVar, "Already Taskbar Tips is shown.");
                    } else {
                        HoneySystemController.HoneyActivityData activityData = ((gl.q) dVar).getHoneySystemController().getActivityData();
                        if (((activityData == null || (activity = activityData.getActivity()) == null) ? null : activity.get()) != null) {
                            if ((bVar.f26091e.getResources().getConfiguration().uiMode & 48) == 32) {
                                i6 = ModelFeature.Companion.isTabletModel() ? R.raw.task_bar_tip1_tablet_dark : R.raw.task_bar_tip1_fold_dark;
                            } else {
                                i6 = ModelFeature.Companion.isTabletModel() ? R.raw.task_bar_tip1_tablet : R.raw.task_bar_tip1_fold;
                            }
                            TaskbarTips animation = ((TaskbarTips) ((gl.q) dVar).O1.get()).initResources().setAnimation(i6);
                            String string = context.getString(R.string.taskbar_tips1_title);
                            gi.k.l(string, "context.getString(R.string.taskbar_tips1_title)");
                            TaskbarTips title = animation.setTitle(string);
                            String string2 = context.getString(R.string.taskbar_tips1_contents);
                            gi.k.l(string2, "context.getString(R.string.taskbar_tips1_contents)");
                            title.setContents(string2).show();
                            sharedPreferences.edit().putBoolean(TaskbarUtil.PREFS_IS_TASK_BAR_TIPS_SHOWN, true).apply();
                            bVar.f26085r = true;
                        } else {
                            LogTagBuildersKt.info(bVar, "Launcher was not created.");
                        }
                    }
                }
                if (((TaskbarUtil) ((gl.q) dVar).B1.get()).isNavigationGesture() && !bVar.f26087t && !bVar.f26086s && bVar.d() && !combinedDexInfo.isDockedTaskbar().getValue().booleanValue()) {
                    int i11 = bVar.f26088u;
                    if (i11 < 10) {
                        bVar.f26088u = i11 + 1;
                        sharedPreferences.edit().putInt(TaskbarUtil.PREFS_ENTER_APP_COUNT, bVar.f26088u).apply();
                    } else {
                        TaskbarTips animation2 = ((TaskbarTips) ((gl.q) dVar).O1.get()).initResources().setAnimation(ModelFeature.Companion.isTabletModel() ? R.raw.task_bar_tip2_tablet : R.raw.task_bar_tip2_fold);
                        String string3 = context.getString(R.string.taskbar_tips2_title);
                        gi.k.l(string3, "context.getString(R.string.taskbar_tips2_title)");
                        TaskbarTips title2 = animation2.setTitle(string3);
                        String string4 = context.getString(R.string.taskbar_tips2_contents);
                        gi.k.l(string4, "context.getString(R.string.taskbar_tips2_contents)");
                        title2.setContents(string4).show();
                        sharedPreferences.edit().putBoolean(TaskbarUtil.PREFS_IS_TASK_BAR_HIDE_TIPS_SHOWN, true).apply();
                        bVar.f26086s = true;
                    }
                }
            }
        } else {
            yd.c cVar2 = r0Var.L;
            if (cVar2 != null) {
                yd.b bVar2 = (yd.b) cVar2;
                ((TaskbarTips) ((gl.q) bVar2.f26096l).O1.get()).hide();
                bVar2.a().hide();
                ((TaskbarRecentTips) ((gl.q) bVar2.f26096l).P1.get()).hide();
            }
        }
        if (((Boolean) r0Var.l().Z.getValue()).booleanValue()) {
            int iA = r0.a(r0Var);
            TaskbarView taskbarView2 = r0Var.C;
            if (taskbarView2 == null) {
                gi.k.Z("taskbarContainer");
                throw null;
            }
            r0Var.f25567m.updateTaskbarState(iA, taskbarView2.f7230i);
        } else {
            TaskbarView taskbarView3 = r0Var.C;
            if (taskbarView3 == null) {
                gi.k.Z("taskbarContainer");
                throw null;
            }
            i0 i0Var = new i0(r0Var, z2);
            f1 f1Var = r0Var.f25569o;
            f1Var.getClass();
            if (!f1Var.f25493p || f1Var.f25485h.isDockedTaskbar().getValue().booleanValue()) {
                Job job2 = f1Var.f25491n;
                if (job2 != null && job2.isActive()) {
                    LogTagBuildersKt.info(f1Var, "animation start. task bar state " + f1Var.b());
                    job = f1Var.f25491n;
                    if (job != null && job.isActive()) {
                        Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                    }
                    f1Var.f25491n = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(taskbarView3), null, null, new e1(f1Var, i0Var, taskbarView3, null), 3, null);
                } else {
                    if (!(taskbarView3.getAlpha() == 0.0f) || f1Var.b()) {
                        if (!(taskbarView3.getAlpha() == 1.0f) || !f1Var.b()) {
                            LogTagBuildersKt.info(f1Var, "animation start. task bar state " + f1Var.b());
                            job = f1Var.f25491n;
                            if (job != null) {
                                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                            }
                            f1Var.f25491n = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(taskbarView3), null, null, new e1(f1Var, i0Var, taskbarView3, null), 3, null);
                        }
                    }
                    LogTagBuildersKt.info(f1Var, "already task bar state " + f1Var.b());
                    taskbarView3.setVisibility(f1Var.b() ? 0 : 8);
                }
            } else {
                LogTagBuildersKt.info(f1Var, "skip animation because of stash");
            }
        }
        return nVar;
    }
}
