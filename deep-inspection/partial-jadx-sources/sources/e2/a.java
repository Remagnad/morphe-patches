package e2;

import android.animation.AnimatorSet;
import android.content.Context;
import android.text.Editable;
import android.text.method.PasswordTransformationMethod;
import android.view.ContextThemeWrapper;
import android.view.View;
import android.view.ViewParent;
import android.widget.EditText;
import android.widget.RadioButton;
import android.widget.Switch;
import androidx.appcompat.widget.f2;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.picker.features.composable.ActionableComposableViewHolder;
import androidx.recyclerview.widget.RecyclerView;
import com.android.homescreen.easyWidget.EasyModeWidgetSettingsActivity;
import com.android.homescreen.easyWidget.EasyModeWidgetSettingsView;
import com.android.homescreen.settings.RelativeViewPreference;
import com.android.systemui.shared.rotation.RotationButtonController;
import com.google.android.material.chip.SeslExpandableContainer;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.search.plugin.honeyboard.GalleryPluginHoneyBoard;
import com.honeyspace.ui.common.pageindicator.PageIndicatorView;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.tips.TaskbarStashTips;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.honeypots.appspicker.presentation.AppsPickerVoiceSearch;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.widgetlist.presentation.VoiceSearchIcon;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneEditContent;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.cocktailsettings.EdgePanels;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.sec.android.app.launcher.R;
import gi.k;
import hc.k3;
import ie.i1;
import ie.k0;
import ie.q1;
import ie.u0;
import java.util.ArrayList;
import jc.p1;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import m6.r;
import q4.p0;
import r3.o;
import t9.m;
import u9.s;
import xd.r0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9182e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f9183h;

    public /* synthetic */ a(int i6, Object obj) {
        this.f9182e = i6;
        this.f9183h = obj;
    }

    /* JADX WARN: Type inference failed for: r0v44, types: [kotlin.jvm.internal.k, um.f] */
    /* JADX WARN: Type inference failed for: r0v48, types: [kotlin.jvm.internal.k, um.f] */
    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        ?? r10;
        AppsEdgeItem appsEdgeItem;
        ?? r11;
        int i6 = this.f9182e;
        int i10 = 0;
        Object obj = this.f9183h;
        switch (i6) {
            case 0:
                ActionableComposableViewHolder.m11onBind$lambda0((ActionableComposableViewHolder) obj, view);
                return;
            case 1:
                EasyModeWidgetSettingsActivity easyModeWidgetSettingsActivity = (EasyModeWidgetSettingsActivity) obj;
                int i11 = EasyModeWidgetSettingsActivity.f4741j;
                k.m(easyModeWidgetSettingsActivity, "this$0");
                easyModeWidgetSettingsActivity.onBackInvoked();
                return;
            case 2:
                EasyModeWidgetSettingsView easyModeWidgetSettingsView = (EasyModeWidgetSettingsView) obj;
                int i12 = EasyModeWidgetSettingsView.f4745p;
                k.m(easyModeWidgetSettingsView, "this$0");
                Switch r12 = easyModeWidgetSettingsView.f4751l;
                if (r12 == null) {
                    k.Z("darkSwitch");
                    throw null;
                }
                r12.toggle();
                Switch r13 = easyModeWidgetSettingsView.f4751l;
                if (r13 != null) {
                    easyModeWidgetSettingsView.b(r13.isChecked());
                    return;
                } else {
                    k.Z("darkSwitch");
                    throw null;
                }
            case 3:
                RelativeViewPreference relativeViewPreference = (RelativeViewPreference) obj;
                k.m(relativeViewPreference, "this$0");
                relativeViewPreference.f2972e.startActivity(relativeViewPreference.f4810e0);
                return;
            case 4:
                ((RotationButtonController) obj).onRotateSuggestionClick(view);
                return;
            case 5:
                SeslExpandableContainer seslExpandableContainer = (SeslExpandableContainer) obj;
                seslExpandableContainer.f5113k = !seslExpandableContainer.f5113k;
                seslExpandableContainer.a();
                seslExpandableContainer.post(new r(seslExpandableContainer, 1));
                return;
            case 6:
                a7.d dVar = (a7.d) obj;
                EditText editText = dVar.f164e;
                if (editText == null) {
                    return;
                }
                Editable text = editText.getText();
                if (text != null) {
                    text.clear();
                }
                dVar.q();
                return;
            case 7:
                ((a7.i) obj).u();
                return;
            case 8:
                a7.r rVar = (a7.r) obj;
                EditText editText2 = rVar.f246f;
                if (editText2 == null) {
                    return;
                }
                int selectionEnd = editText2.getSelectionEnd();
                EditText editText3 = rVar.f246f;
                if (editText3 != null && (editText3.getTransformationMethod() instanceof PasswordTransformationMethod)) {
                    i10 = 1;
                }
                if (i10 != 0) {
                    rVar.f246f.setTransformationMethod(null);
                } else {
                    rVar.f246f.setTransformationMethod(PasswordTransformationMethod.getInstance());
                }
                if (selectionEnd >= 0) {
                    rVar.f246f.setSelection(selectionEnd);
                }
                rVar.q();
                return;
            case 9:
                GalleryPluginHoneyBoard.makeBoardView$lambda$6$lambda$5$lambda$4((GalleryPluginHoneyBoard) obj, view);
                return;
            case 10:
                t9.a aVar = (t9.a) obj;
                int i13 = m.f22934i;
                k.m(aVar, "$card");
                um.c cVar = aVar.f22886j;
                if (cVar != null) {
                    k.l(view, "v");
                    cVar.invoke(view);
                    return;
                }
                return;
            case 11:
                s sVar = (s) obj;
                int i14 = u9.a.f23704l;
                k.m(sVar, "$quickAction");
                um.c cVar2 = sVar.f23775c;
                if (cVar2 != null) {
                    k.l(view, "v");
                    cVar2.invoke(view);
                    return;
                }
                return;
            case 12:
                aa.g gVar = (aa.g) obj;
                k.m(gVar, "this$0");
                k.l(view, "it");
                Context context = view.getContext();
                ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(context, 2132018057);
                f2 f2Var = new f2(contextThemeWrapper, view, 8388613);
                new j.k(contextThemeWrapper).inflate(R.menu.search_option_menu, f2Var.f1027a);
                f2Var.c(context.getResources().getDimensionPixelSize(R.dimen.popup_menu_x_offset), context.getResources().getDimensionPixelSize(R.dimen.popup_menu_y_offset));
                f2Var.f1030d = new p0(f2Var, gVar, 2, context);
                f2Var.d();
                i9.c.f14208e.d("0");
                return;
            case 13:
                PageIndicatorView.generateMarker$lambda$0((PageIndicatorView) obj, view);
                return;
            case 14:
                TaskbarRecentTips.settingsTextView$lambda$6$lambda$5((TaskbarRecentTips) obj, view);
                return;
            case 15:
                TaskbarStashTips._init_$lambda$1((TaskbarStashTips) obj, view);
                return;
            case 16:
                TaskbarTips._init_$lambda$0((TaskbarTips) obj, view);
                return;
            case 17:
                AppsPickerVoiceSearch.a((AppsPickerVoiceSearch) obj);
                return;
            case 18:
                wb.c cVar3 = (wb.c) obj;
                int i15 = wb.c.f24997i;
                k.m(cVar3, "this$0");
                k.l(view, "v");
                cVar3.onClick(view);
                wb.d manager = cVar3.getManager();
                String clickEventId = cVar3.getClickEventId();
                manager.getClass();
                k.m(clickEventId, "eventId");
                SALogging.insertEventLog$default(manager.f25001b, manager.f25000a, SALogging.Constants.Screen.HOME_PAGE_EDIT, clickEventId, 0L, null, null, 56, null);
                return;
            case 19:
                k3 k3Var = (k3) obj;
                k.m(k3Var, "this$0");
                RunningTaskViewModel runningTaskViewModelD = k3Var.d();
                k.l(view, "it");
                runningTaskViewModelD.getClass();
                SALogging.insertEventLogDeX$default(runningTaskViewModelD.f7032p, runningTaskViewModelD.f7023e, "900", SALogging.Constants.Event.NEW_DEX_TAP_MORE_RUNNING, 0L, null, null, 56, null);
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(runningTaskViewModelD), null, null, new p1(runningTaskViewModelD, view, k3Var, null), 3, null);
                runningTaskViewModelD.f7033q.b(null, PanelState.CLOSE);
                if (QuickOptionUtil.Companion.isShowQuickOption()) {
                    runningTaskViewModelD.f7034r.close();
                    return;
                }
                return;
            case 20:
                r0 r0Var = (r0) obj;
                k.m(r0Var, "this$0");
                r0Var.j();
                return;
            case 21:
                q1 q1Var = (q1) obj;
                SettingsKey settingsKey = q1.F;
                k.m(q1Var, "this$0");
                LogTagBuildersKt.info(q1Var, "dismissAllTask()");
                u0 u0VarF = q1Var.f();
                i1 i1Var = new i1(q1Var, i10);
                u0VarF.getClass();
                AnimatorSet animatorSet = u0VarF.E;
                if (!(animatorSet != null && animatorSet.isRunning())) {
                    AnimatorSet animatorSet2 = new AnimatorSet();
                    u0VarF.E = animatorSet2;
                    RecyclerView recyclerView = u0VarF.f14495p;
                    if (recyclerView == null) {
                        k.Z("recentsView");
                        throw null;
                    }
                    int childCount = recyclerView.getChildCount();
                    int i16 = 0;
                    for (int i17 = 0; i17 < childCount; i17++) {
                        RecyclerView recyclerView2 = u0VarF.f14495p;
                        if (recyclerView2 == null) {
                            k.Z("recentsView");
                            throw null;
                        }
                        View childAt = recyclerView2.getChildAt(i17);
                        if (childAt != null) {
                            RecyclerView recyclerView3 = u0VarF.f14495p;
                            if (recyclerView3 == null) {
                                k.Z("recentsView");
                                throw null;
                            }
                            int childAdapterPosition = recyclerView3.getChildAdapterPosition(childAt);
                            ArrayList arrayList = u0VarF.f14494o;
                            if (arrayList.size() <= childAdapterPosition || childAdapterPosition == -1 || !k.d(((MutableLiveData) ((ee.b) arrayList.get(childAdapterPosition)).f9707c.f24860a).getValue(), Boolean.TRUE)) {
                                RecyclerView recyclerView4 = u0VarF.f14495p;
                                if (recyclerView4 == null) {
                                    k.Z("recentsView");
                                    throw null;
                                }
                                animatorSet2.play(k9.a.r(recyclerView4, childAt));
                            } else {
                                i16++;
                            }
                        }
                    }
                    animatorSet2.addListener(new o(u0VarF, i1Var, 4));
                    RecyclerView recyclerView5 = u0VarF.f14495p;
                    if (recyclerView5 == null) {
                        k.Z("recentsView");
                        throw null;
                    }
                    Context context2 = recyclerView5.getContext();
                    k.l(context2, "recentsView.context");
                    Object[] objArr = {Integer.valueOf(childCount - i16)};
                    tf.d dVar2 = new tf.d(context2);
                    tf.a aVar2 = new tf.a();
                    aVar2.f23049a = "Close all";
                    aVar2.f23050b = objArr;
                    tf.d.a(dVar2, aVar2);
                    animatorSet2.start();
                }
                re.g gVar2 = q1Var.vibrator;
                if (gVar2 != null) {
                    gVar2.e(re.g.f21666l);
                    return;
                } else {
                    k.Z("vibrator");
                    throw null;
                }
            case 22:
                TaskView taskView = (TaskView) obj;
                int i18 = TaskView.f7292v;
                LogTagBuildersKt.info(taskView, "onClick, tasks = " + taskView.getTasks());
                ViewParent parent = taskView.getParent();
                k.k(parent, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.ScrollListener");
                if (((ie.f) ((k0) parent)).f14352n) {
                    LogTagBuildersKt.warn(taskView, "onClick, touch blocked");
                    return;
                }
                ie.f recentsView = taskView.getRecentsView();
                if (recentsView != null) {
                    recentsView.p(taskView);
                    return;
                }
                return;
            case 23:
                VoiceSearchIcon.a((VoiceSearchIcon) obj);
                return;
            case 24:
                MinusOneEditContent minusOneEditContent = (MinusOneEditContent) obj;
                int i19 = MinusOneEditContent.f7456x;
                k.m(minusOneEditContent, "this$0");
                minusOneEditContent.h();
                return;
            case 25:
                WorkspaceCellLayout.d((WorkspaceCellLayout) obj);
                return;
            case 26:
                ni.d dVar3 = (ni.d) obj;
                k.m(dVar3, "this$0");
                ni.a aVar3 = dVar3.f18227m;
                if (aVar3 == null || (r10 = ((hj.h) aVar3).f13734a) == 0) {
                    return;
                }
                Object tag = view.getTag();
                appsEdgeItem = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
                if (appsEdgeItem != null) {
                    r10.invoke(view, appsEdgeItem, Boolean.FALSE);
                    return;
                }
                return;
            case 27:
                hj.r0 r0Var2 = (hj.r0) obj;
                k.m(r0Var2, "this$0");
                ni.a aVar4 = r0Var2.f13803n;
                if (aVar4 == null || (r11 = ((hj.h) aVar4).f13734a) == 0) {
                    return;
                }
                Object tag2 = view.getTag();
                appsEdgeItem = tag2 instanceof AppsEdgeItem ? (AppsEdgeItem) tag2 : null;
                if (appsEdgeItem != null) {
                    r11.invoke(view, appsEdgeItem, Boolean.FALSE);
                    return;
                }
                return;
            case 28:
                oj.b bVar = (oj.b) obj;
                int i20 = oj.b.f19416t;
                k.m(bVar, "this$0");
                k.m(view, "v");
                int id2 = view.getId();
                GlobalSettingsDataSource globalSettingsDataSource = bVar.f19418h;
                if (id2 == R.id.touch_and_hold_layout) {
                    RadioButton radioButton = bVar.f19423m;
                    if (radioButton != null) {
                        radioButton.setChecked(true);
                    }
                    RadioButton radioButton2 = bVar.f19424n;
                    if (radioButton2 != null) {
                        radioButton2.setChecked(false);
                    }
                    globalSettingsDataSource.put(ki.a.f16546g, 0);
                    return;
                }
                if (id2 == R.id.tap_layout) {
                    RadioButton radioButton3 = bVar.f19424n;
                    if (radioButton3 != null) {
                        radioButton3.setChecked(true);
                    }
                    RadioButton radioButton4 = bVar.f19423m;
                    if (radioButton4 != null) {
                        radioButton4.setChecked(false);
                    }
                    globalSettingsDataSource.put(ki.a.f16546g, 1);
                    return;
                }
                return;
            default:
                EdgePanels edgePanels = (EdgePanels) obj;
                boolean z2 = EdgePanels.A;
                hi.a.x0(edgePanels.getApplicationContext());
                k.O(edgePanels.getBaseContext(), SALoggingId.EdgePanelsSettings.SCREEN_ID, SALoggingId.EdgePanelsSettings.OPTIONS_GALAXY_APPS);
                return;
        }
    }
}
